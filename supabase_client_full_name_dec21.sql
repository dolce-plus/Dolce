-- Dolce+ (21 Dec 2026): clients can add their last name from the app.
-- New sign-ups already give first + last name. Clients who signed up with one
-- name see a short "Add your last name" message in the app; this function saves it.
-- It only changes the NAME of the client's own record(s) — nothing else.
-- (Staff complete names in Admin → Clients → Edit name; that already works.)
-- Run once in Supabase → SQL Editor. Safe to run again.

create or replace function public.set_my_name(p_name text)
returns text
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare n text;
begin
  if auth.uid() is null then
    raise exception 'NOT_SIGNED_IN' using errcode = '42501';
  end if;
  n := btrim(regexp_replace(coalesce(p_name, ''), '\s+', ' ', 'g'));
  if length(n) < 3 or length(n) > 80 or position(' ' in n) = 0 then
    raise exception 'BAD_NAME' using errcode = '22023';
  end if;
  update public.clients set name = n
   where id::text = any(public.my_client_ids());
  return n;
end;
$$;
revoke all on function public.set_my_name(text) from public;
grant execute on function public.set_my_name(text) to authenticated;

notify pgrst, 'reload schema';

-- Check (should say: ok)
select case when exists (select 1 from pg_proc where proname = 'set_my_name') then 'ok' else 'not updated' end as client_full_name;
