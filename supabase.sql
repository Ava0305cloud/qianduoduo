-- 钱多多 V0.1：每个用户保存一份资产数据 JSON 快照集合
-- 在 Supabase Dashboard > SQL Editor 中以项目管理员身份执行。
create table if not exists public.qdd_snapshots (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{"cats":[],"records":[]}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.qdd_snapshots enable row level security;

drop policy if exists "Users can read their own asset data" on public.qdd_snapshots;
create policy "Users can read their own asset data"
  on public.qdd_snapshots for select
  to authenticated
  using (auth.uid() = user_id);

drop policy if exists "Users can insert their own asset data" on public.qdd_snapshots;
create policy "Users can insert their own asset data"
  on public.qdd_snapshots for insert
  to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "Users can update their own asset data" on public.qdd_snapshots;
create policy "Users can update their own asset data"
  on public.qdd_snapshots for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

grant select, insert, update on public.qdd_snapshots to authenticated;
