-- 南京跨年三连演 · 共享记账和「大家想去的店」建表脚本
-- 用法：Supabase 后台 → SQL Editor → 新建查询 → 把本文件全部粘贴进去 → Run
--
-- 安全说明（重要）：
-- 下面的 policy 允许任何拿到链接的人读写这两张表，不需要登录。
-- 这是给朋友小圈子用的省事方案，前提是网站链接不要公开乱传。
-- 表里不要放身份证号、银行卡、密码等敏感信息。

create table if not exists public.expenses (
  id uuid primary key default gen_random_uuid(),
  category text not null check (category in ('车费','住宿','吃饭','喝酒','其他')),
  amount numeric(10,2) not null check (amount > 0),
  paid_by text default '',
  note text default '',
  created_at timestamptz not null default now()
);

create table if not exists public.places (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  url text default '',
  photo_url text default '',
  added_by text default '',
  note text default '',
  created_at timestamptz not null default now()
);

alter table public.expenses enable row level security;
alter table public.places enable row level security;

-- 公开读写 policy（朋友小圈子用，链接不要公开乱传）
drop policy if exists "expenses public read"   on public.expenses;
drop policy if exists "expenses public insert" on public.expenses;
drop policy if exists "expenses public delete" on public.expenses;
create policy "expenses public read"   on public.expenses for select using (true);
create policy "expenses public insert" on public.expenses for insert with check (true);
create policy "expenses public delete" on public.expenses for delete using (true);

drop policy if exists "places public read"   on public.places;
drop policy if exists "places public insert" on public.places;
drop policy if exists "places public delete" on public.places;
create policy "places public read"   on public.places for select using (true);
create policy "places public insert" on public.places for insert with check (true);
create policy "places public delete" on public.places for delete using (true);
