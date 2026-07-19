create table if not exists chatbot_intents (
  id uuid default gen_random_uuid() primary key,
  intent text not null unique,
  bemba_response text not null,
  english_example text,
  keywords text[] not null,
  category text not null default 'general',
  priority int not null default 0,
  created_at timestamptz default now()
);

create table if not exists chatbot_logs (
  id uuid default gen_random_uuid() primary key,
  user_id uuid references auth.users,
  session_id uuid,
  user_message text not null,
  bot_response text not null,
  method text check (method in ('rule', 'translation')),
  latency_ms int,
  user_rating int check (user_rating between 1 and 5),
  created_at timestamptz default now()
);

create table if not exists user_profiles (
  user_id uuid primary key references auth.users,
  display_name text,
  subscription_tier text not null default 'free',
  trial_start timestamptz,
  trial_end timestamptz,
  messages_used int not null default 0,
  daily_message_limit int not null default 20,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

create table if not exists subscriptions (
  id uuid default gen_random_uuid() primary key,
  user_id uuid references auth.users not null,
  product_id text not null,
  platform text not null default 'android',
  purchase_token text unique,
  purchase_time timestamptz,
  expiry timestamptz,
  auto_renew bool default true,
  active bool default true,
  created_at timestamptz default now()
);

create index if not exists idx_chatbot_intents_keywords on chatbot_intents using gin(keywords);
create index if not exists idx_chatbot_logs_user on chatbot_logs(user_id);
create index if not exists idx_chatbot_logs_created on chatbot_logs(created_at desc);
create index if not exists idx_subscriptions_user on subscriptions(user_id);
create index if not exists idx_subscriptions_active on subscriptions(active) where active = true;

alter table chatbot_intents enable row level security;
alter table chatbot_logs enable row level security;
alter table user_profiles enable row level security;
alter table subscriptions enable row level security;

do $$ begin
  if not exists (select 1 from pg_policies where policyname = 'Anyone can read intents') then
    create policy "Anyone can read intents" on chatbot_intents for select using (true);
  end if;
  if not exists (select 1 from pg_policies where policyname = 'Users can read own logs') then
    create policy "Users can read own logs" on chatbot_logs for select using (auth.uid() = user_id);
  end if;
  if not exists (select 1 from pg_policies where policyname = 'Users can insert own logs') then
    create policy "Users can insert own logs" on chatbot_logs for insert with check (auth.uid() = user_id);
  end if;
  if not exists (select 1 from pg_policies where policyname = 'Users can read own profile') then
    create policy "Users can read own profile" on user_profiles for select using (auth.uid() = user_id);
  end if;
  if not exists (select 1 from pg_policies where policyname = 'Users can update own profile') then
    create policy "Users can update own profile" on user_profiles for update using (auth.uid() = user_id);
  end if;
  if not exists (select 1 from pg_policies where policyname = 'Users can read own subscriptions') then
    create policy "Users can read own subscriptions" on subscriptions for select using (auth.uid() = user_id);
  end if;
end $$;

create or replace function get_daily_message_count(p_user_id uuid)
returns int
language plpgsql
security definer
set search_path = public
as $$
begin
  return (
    select count(*)
    from chatbot_logs
    where user_id = p_user_id
      and created_at >= current_date
  )::int;
end;
$$;

create or replace function check_subscription_active(p_user_id uuid)
returns boolean
language plpgsql
security definer
set search_path = public
as $$
begin
  return exists (
    select 1
    from subscriptions
    where user_id = p_user_id
      and active = true
      and (expiry is null or expiry > now())
  );
end;
$$;
