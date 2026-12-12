-- Dolce+ fix (12 Dec 2026): one shop product has a broken name.
-- Its name shows as "Medik8 Advanced Day Total Protect Face Cream$t$, description = $t$"
-- because of a typo in an earlier clean-up script. This puts the name back.
-- Run once in Supabase → SQL Editor. Safe to run again. Nothing is deleted, no price changes.
update public.products
   set name = 'Medik8 Advanced Day Total Protect Face Cream'
 where id = 'pmue98le35aec7807';

-- Check: one row with the clean name (its description is still the placeholder "blabla" —
-- please write a real description for it in Admin → Products).
select id, name, description from public.products where id = 'pmue98le35aec7807';
