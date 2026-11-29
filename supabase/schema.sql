create table if not exists public.flowcue_households (
  user_id uuid primary key references auth.users (id) on delete cascade,
  household_state jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.flowcue_households enable row level security;
revoke all on public.flowcue_households from anon, authenticated;
grant select, insert, update on public.flowcue_households to authenticated;

drop policy if exists "Users can read their own FlowCue data" on public.flowcue_households;
create policy "Users can read their own FlowCue data"
  on public.flowcue_households
  for select
  to authenticated
  using ((select auth.uid()) = user_id);

drop policy if exists "Users can create their own FlowCue data" on public.flowcue_households;
create policy "Users can create their own FlowCue data"
  on public.flowcue_households
  for insert
  to authenticated
  with check ((select auth.uid()) = user_id);

drop policy if exists "Users can update their own FlowCue data" on public.flowcue_households;
create policy "Users can update their own FlowCue data"
  on public.flowcue_households
  for update
  to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

