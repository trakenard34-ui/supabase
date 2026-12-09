-- Shadow Blade: sauvegardes de progression par compte Supabase Auth
create table public.shadow_blade_saves (
  user_id uuid primary key references auth.users(id) on delete cascade,
  save_data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.shadow_blade_saves enable row level security;
grant select, insert, update on public.shadow_blade_saves to authenticated;

create policy "Players can read their own Shadow Blade save"
on public.shadow_blade_saves for select to authenticated
using ((select auth.uid()) = user_id);

create policy "Players can create their own Shadow Blade save"
on public.shadow_blade_saves for insert to authenticated
with check ((select auth.uid()) = user_id);

create policy "Players can update their own Shadow Blade save"
on public.shadow_blade_saves for update to authenticated
using ((select auth.uid()) = user_id)
with check ((select auth.uid()) = user_id);