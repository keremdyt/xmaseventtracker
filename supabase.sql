-- Christmas Event Planner: run once in Supabase > SQL Editor.
-- Each player is a random 12-character code; nobody can list or read other codes.

create table if not exists public.plans (
  code       text primary key check (code ~ '^[2-9A-HJKMNP-Z]{12}$'),
  data       jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.plans enable row level security;          -- no policies: the table itself is closed
revoke all on table public.plans from anon, authenticated;

create or replace function public.get_plan(p_code text)
returns jsonb language sql stable security definer set search_path = public as $$
  select data from public.plans where code = p_code
$$;

create or replace function public.save_plan(p_code text, p_data jsonb)
returns void language plpgsql security definer set search_path = public as $$
begin
  if p_code !~ '^[2-9A-HJKMNP-Z]{12}$' then raise exception 'bad code'; end if;
  if pg_column_size(p_data) > 64000 then raise exception 'too large'; end if;
  insert into public.plans (code, data, updated_at) values (p_code, p_data, now())
  on conflict (code) do update set data = excluded.data, updated_at = now();
end $$;

revoke all on function public.get_plan(text), public.save_plan(text, jsonb) from public;
grant execute on function public.get_plan(text), public.save_plan(text, jsonb) to anon, authenticated;
