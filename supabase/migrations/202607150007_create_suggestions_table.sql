create table if not exists dictionary_suggestions (
  id uuid default gen_random_uuid() primary key,
  user_id uuid references auth.users not null,
  english text not null,
  bemba text,
  context text,
  source text not null default 'chat',                    -- 'chat' (auto-captured) or 'user' (explicit submission)
  status text not null default 'pending'
    check (status in ('pending', 'approved', 'rejected')),
  votes int not null default 0,
  created_at timestamptz default now()
);

create index if not exists idx_suggestions_status on dictionary_suggestions(status);
create index if not exists idx_suggestions_user on dictionary_suggestions(user_id);
create index if not exists idx_suggestions_created on dictionary_suggestions(created_at desc);

alter table dictionary_suggestions enable row level security;

do $$ begin
  if not exists (select 1 from pg_policies where policyname = 'Anyone can read pending suggestions') then
    create policy "Anyone can read pending suggestions"
      on dictionary_suggestions for select
      using (status = 'pending');
  end if;
  if not exists (select 1 from pg_policies where policyname = 'Users can insert suggestions') then
    create policy "Users can insert suggestions"
      on dictionary_suggestions for insert
      with check (auth.uid() = user_id);
  end if;
  if not exists (select 1 from pg_policies where policyname = 'Users can read own suggestions') then
    create policy "Users can read own suggestions"
      on dictionary_suggestions for select
      using (auth.uid() = user_id);
  end if;
end $$;

create or replace function submit_suggestion(
  p_english text,
  p_bemba text default null,
  p_context text default null
)
returns uuid
language plpgsql
security definer
set search_path = public
as $$
declare
  v_id uuid;
begin
  insert into dictionary_suggestions (user_id, english, bemba, context, source)
  values (auth.uid(), p_english, p_bemba, p_context, 'user')
  returning id into v_id;
  return v_id;
end;
$$;

create or replace function get_suggestion_count()
returns int
language plpgsql
security definer
set search_path = public
as $$
begin
  return (select count(*) from dictionary_suggestions where status = 'pending');
end;
$$;
