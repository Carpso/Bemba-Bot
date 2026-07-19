create table if not exists dictionary_entries (
  id uuid default gen_random_uuid() primary key,
  english text not null,
  bemba text not null,
  phonetic text,
  part_of_speech text,
  category text not null default 'general',
  example_english text,
  example_bemba text,
  grammatical_notes text,
  related_terms text[],
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

create index if not exists idx_dictionary_english on dictionary_entries using gin(to_tsvector('simple', english));
create index if not exists idx_dictionary_bemba on dictionary_entries using gin(to_tsvector('simple', bemba));
create index if not exists idx_dictionary_category on dictionary_entries(category);

alter table dictionary_entries enable row level security;

do $$ begin
  if not exists (select 1 from pg_policies where policyname = 'Anyone can read dictionary') then
    create policy "Anyone can read dictionary" on dictionary_entries for select using (true);
  end if;
end $$;

create or replace function search_dictionary(p_query text)
returns setof dictionary_entries
language sql
stable
set search_path = public
as $$
  select *
  from dictionary_entries
  where
    english ilike '%' || p_query || '%'
    or bemba ilike '%' || p_query || '%'
    or p_query = any(related_terms)
  order by
    case when english ilike p_query || '%' then 1
         when english ilike '%' || p_query || '%' then 2
         when bemba ilike p_query || '%' then 3
         else 4
    end,
    english asc
  limit 50;
$$;
