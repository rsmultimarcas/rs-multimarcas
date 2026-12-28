-- Contador global de visitas da RS Multimarcas
create table if not exists public.site_stats (
  id boolean primary key default true check (id = true),
  visits bigint not null default 0
);

insert into public.site_stats (id, visits)
values (true, 0)
on conflict (id) do nothing;

alter table public.site_stats enable row level security;

create or replace function public.increment_site_visits()
returns bigint
language sql
security definer
set search_path = public
as $$
  insert into public.site_stats (id, visits)
  values (true, 1)
  on conflict (id)
  do update set visits = public.site_stats.visits + 1
  returning visits;
$$;

revoke all on function public.increment_site_visits() from public;
grant execute on function public.increment_site_visits() to anon, authenticated;
