-- Dolce+ (16 Dec 2026): every employee can see ALL clients who signed up to Dolce+,
-- at all three businesses — not only the clients who booked at their own business.
-- (Owner decision. Before this, an employee saw a client only after that client
--  had a booking / points / shop order at the employee's business.)
--
-- Still the same:
--   • Only staff accounts that have the Clients, Bookings, Loyalty or Products section
--     can see the client list (an employee without any of these sees no clients).
--   • Bookings stay per business: an employee sees only the bookings of their own business(es).
--   • Using points for a reward stays limited to the employee's own business(es).
--   • Only the owner can delete a client.
-- Run once in Supabase → SQL Editor. Safe to run again.

create or replace function public.staff_can_see_client(cid text)
returns boolean language plpgsql stable security definer set search_path = public, pg_temp as $$
begin
  if public.is_owner() then return true; end if;
  if not public.is_staff() then return false; end if;
  return public.has_tab('clients') or public.has_tab('bookings')
      or public.has_tab('loyalty') or public.has_tab('products');
end; $$;
revoke all on function public.staff_can_see_client(text) from public;
grant execute on function public.staff_can_see_client(text) to authenticated;

notify pgrst, 'reload schema';

-- Check: the total number of client records (an employee will now see this many).
select count(*) as clients_total from public.clients;
