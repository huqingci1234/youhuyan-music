-- 尤湖沿音乐资源云：在 Supabase SQL Editor 中执行
create extension if not exists pgcrypto;
create table if not exists public.resources (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  platform text not null default '其他',
  version text not null default '',
  description text not null default '',
  website_url text not null default '',
  download_url text not null default '',
  created_at timestamptz not null default now()
);
alter table public.resources enable row level security;
drop policy if exists "公开读取资源" on public.resources;
create policy "公开读取资源" on public.resources for select using (true);
-- 把下面的管理员 UUID 替换为 Supabase Auth 中管理员用户的真实 UUID。
drop policy if exists "管理员新增资源" on public.resources;
create policy "管理员新增资源" on public.resources for insert to authenticated
with check (auth.uid() = '替换成管理员UUID'::uuid);
drop policy if exists "管理员修改资源" on public.resources;
create policy "管理员修改资源" on public.resources for update to authenticated
using (auth.uid() = '替换成管理员UUID'::uuid)
with check (auth.uid() = '替换成管理员UUID'::uuid);
drop policy if exists "管理员删除资源" on public.resources;
create policy "管理员删除资源" on public.resources for delete to authenticated
using (auth.uid() = '替换成管理员UUID'::uuid);
-- 开启 Realtime，修改后其他访问者页面自动刷新
alter publication supabase_realtime add table public.resources;
