-- Dolce+ (21 Dec 2026): names may contain letters only — no numbers, no emoji.
-- Updates set_my_name (used by the "Add your last name" message in the app).
-- The app already blocks numbers and emoji while typing; this is the same rule
-- on the server. Existing names are not changed.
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
  -- No digits (Western, Arabic or Persian/Kurdish) and no emoji / symbols.
  if n ~ '[0-9\u0660-\u0669\u06F0-\u06F9]'
     or n ~ '[\U0001F000-\U0001FAFF\u2600-\u27BF\uFE0F\u200D\u20E3]' then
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
select case when exists (select 1 from pg_proc where proname = 'set_my_name') then 'ok' else 'not updated' end as client_name_letters;
