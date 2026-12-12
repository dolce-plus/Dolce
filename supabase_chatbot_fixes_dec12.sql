-- Dolce+ chatbot fixes (12 Dec 2026). Run once in Supabase → SQL Editor. Safe to run again.
-- Nothing is deleted, no prices change.
begin;

-- 1) Feel Pro Collagen – Watermelon is not in the approved list yet:
--    remove its chatbot tags so the chatbot never shows it until it is approved.
--    (It stays in the Shop as normal.)
update public.products
   set primary_concerns = '{}', secondary_concerns = '{}', area = null, bot_category = null
 where id = 'pmxhpdnqyd1f41488';

-- 2) Anti-Hair Loss Drip for 2 People: hair loss first, hair care second
--    (so it no longer shows for "frizzy hair").
update public.services
   set primary_concerns = array['hair_loss'], secondary_concerns = array['hair_care']
 where id = 'svc_dolce_dec26_05';

commit;

-- Check: two rows
select 'collagen' as item, coalesce(bot_category,'(none)') as category, primary_concerns from public.products where id = 'pmxhpdnqyd1f41488'
union all
select 'anti-hair loss drip', secondary_concerns::text, primary_concerns from public.services where id = 'svc_dolce_dec26_05';
