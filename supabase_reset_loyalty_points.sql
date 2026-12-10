-- Dolce+ — reset ALL loyalty points before the official start (test period over).
-- Sets every client's points to 0 and clears the points history (earn / redeem / bonus…),
-- so levels (Gold / Black) start fresh too.
-- SAFE: everything is first copied into two backup tables, so it can be restored.
-- Clients, bookings, orders and rewards are NOT touched.
-- Run in Supabase → SQL Editor.

-- ── STEP 1 (look first, changes nothing) ─────────────────────────────
select count(*) filter (where coalesce(points,0) <> 0) as clients_with_points,
       coalesce(sum(points),0)                         as total_points
from public.clients;
select kind, count(*) as lines, sum(points) as points
from public.point_transactions group by kind order by kind;

-- ── STEP 2 (the reset) ───────────────────────────────────────────────
begin;

-- Backups (kept until you delete them yourself)
create table if not exists public.backup_point_transactions_20261210 as
  select * from public.point_transactions;
create table if not exists public.backup_client_points_20261210 as
  select id, points from public.clients where coalesce(points,0) <> 0;
-- Backups are private: nobody can read them from the app.
alter table public.backup_point_transactions_20261210 enable row level security;
alter table public.backup_client_points_20261210 enable row level security;
revoke all on public.backup_point_transactions_20261210 from anon, authenticated;
revoke all on public.backup_client_points_20261210 from anon, authenticated;

delete from public.point_transactions;
update public.clients set points = 0 where coalesce(points,0) <> 0;

commit;

-- ── STEP 3 (check: both should be 0) ─────────────────────────────────
select (select coalesce(sum(points),0) from public.clients) as total_points_now,
       (select count(*) from public.point_transactions)     as history_lines_now;
