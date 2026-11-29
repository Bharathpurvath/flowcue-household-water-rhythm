-- Shared per-user state for HueCraft, FreshPlate, ApplyFlow and FileBuddy.
-- Run this in the Supabase SQL Editor after the FlowCue schema.sql.

create table if not exists public.user_app_state (
  user_id uuid not null references auth.users (id) on delete cascade,
  app_id text not null check (char_length(app_id) between 1 and 60),
  app_state jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  primary key (user_id, app_id)
);

alter table public.user_app_state enable row level security;
revoke all on public.user_app_state from anon, authenticated;
grant select, insert, update on public.user_app_state to authenticated;

drop policy if exists "Users can read their own app state" on public.user_app_state;
create policy "Users can read their own app state"
  on public.user_app_state
  for select
  to authenticated
  using ((select auth.uid()) = user_id);

drop policy if exists "Users can create their own app state" on public.user_app_state;
create policy "Users can create their own app state"
  on public.user_app_state
  for insert
  to authenticated
  with check ((select auth.uid()) = user_id);

drop policy if exists "Users can update their own app state" on public.user_app_state;
create policy "Users can update their own app state"
  on public.user_app_state
  for update
  to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

-- FileBuddy stores file contents in a private bucket; JSON state holds only metadata.
insert into storage.buckets (id, name, public, file_size_limit)
values ('filebuddy-private', 'filebuddy-private', false, 52428800)
on conflict (id) do update
set public = false, file_size_limit = 52428800;

alter table storage.objects enable row level security;
grant select, insert, update, delete on storage.objects to authenticated;

drop policy if exists "FileBuddy users can read their own files" on storage.objects;
create policy "FileBuddy users can read their own files"
  on storage.objects
  for select
  to authenticated
  using (
    bucket_id = 'filebuddy-private'
    and (storage.foldername(name))[1] = (select auth.uid()::text)
  );

drop policy if exists "FileBuddy users can upload their own files" on storage.objects;
create policy "FileBuddy users can upload their own files"
  on storage.objects
  for insert
  to authenticated
  with check (
    bucket_id = 'filebuddy-private'
    and (storage.foldername(name))[1] = (select auth.uid()::text)
  );

drop policy if exists "FileBuddy users can update their own files" on storage.objects;
create policy "FileBuddy users can update their own files"
  on storage.objects
  for update
  to authenticated
  using (
    bucket_id = 'filebuddy-private'
    and (storage.foldername(name))[1] = (select auth.uid()::text)
  )
  with check (
    bucket_id = 'filebuddy-private'
    and (storage.foldername(name))[1] = (select auth.uid()::text)
  );

drop policy if exists "FileBuddy users can delete their own files" on storage.objects;
create policy "FileBuddy users can delete their own files"
  on storage.objects
  for delete
  to authenticated
  using (
    bucket_id = 'filebuddy-private'
    and (storage.foldername(name))[1] = (select auth.uid()::text)
  );

