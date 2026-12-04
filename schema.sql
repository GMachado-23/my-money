-- My Money — Supabase database setup
-- Paste this whole file into Supabase → SQL Editor → New query → Run.

-- One table holds everything (accounts, fixed expenses, entries).
-- Each row belongs to the signed-in user; nobody else can read or change it.
create table if not exists public.docs (
  user_id    uuid        not null default auth.uid() references auth.users(id) on delete cascade,
  col        text        not null,                 -- 'accounts' | 'fixed' | 'tx'
  id         text        not null,
  data       jsonb       not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  primary key (user_id, col, id)
);

alter table public.docs enable row level security;

-- Signed-in users may use the table (the policies below still limit them to their own rows).
-- Signed-out visitors get nothing.
grant select, insert, update, delete on public.docs to authenticated;
revoke all on public.docs from anon;

drop policy if exists "own rows: read"   on public.docs;
drop policy if exists "own rows: insert" on public.docs;
drop policy if exists "own rows: update" on public.docs;
drop policy if exists "own rows: delete" on public.docs;

create policy "own rows: read"   on public.docs for select using (auth.uid() = user_id);
create policy "own rows: insert" on public.docs for insert with check (auth.uid() = user_id);
create policy "own rows: update" on public.docs for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "own rows: delete" on public.docs for delete using (auth.uid() = user_id);

-- Live sync between your devices (phone + computer).
-- If this line errors with "already member of publication", that's fine — ignore it.
alter publication supabase_realtime add table public.docs;
