-- Dolce+ loyalty rewards — new list (December 2026)
-- Keeps the 150 and 250 point rewards as they are.
-- Turns OFF the old rewards from 350 points up (not deleted, so past redemptions stay in history)
-- and adds the new ones. Run once in Supabase → SQL Editor. Safe to run again.

begin;

-- 1) Turn off the old rewards from 350 points upward
update public.rewards
set active = false
where id in ('rw_pol15','rw_poladd','rw_dol30','rw_coreclass','rw_dolprem','rw_dol75','rw_all100');

-- 2) The new rewards
insert into public.rewards (id, name, name_ar, name_ku, brand, points, active, starts_on, ends_on, sort_order)
values
('rw_massage20', '20-minute shoulder & neck massage',
 'مساج الكتفين والرقبة لمدة 20 دقيقة',
 'مەساجی شان و مل بۆ ٢٠ خولەک',
 'dolce', 350, true, null, null, 30),

('rw_coreclass_free', 'Free Core class',
 'حصة مجانية في Core',
 'وانەیەکی بێبەرامبەر لە Core',
 'core', 400, true, null, null, 40),

('rw_washblow', 'Free wash & blow dry at Polished',
 'غسيل وتسريح شعر مجاني في Polished',
 'شوشتن و سێشوارکردنی قژ بە بێبەرامبەر لە Polished',
 'polished', 500, true, null, null, 50),

('rw_dol50', '$50 Dolce credit',
 'رصيد 50$ في Dolce',
 '50$ باڵانس لە Dolce',
 'dolce', 600, true, null, null, 60),

('rw_manipedi_lymph', 'Luxury manicure + pedicure, or lymphatic drainage massage',
 'مانيكير وباديكير فاخر، أو مساج التصريف اللمفاوي',
 'مانیکیور و پێدیکیوری لوکس، یان مەساجی دەرکردنی لیمفاوی',
 'all', 1000, true, null, null, 70),

('rw_all200', '$200 to use across all brands',
 '200$ للاستخدام في جميع العلامات (Dolce وPolished وCore)',
 '200$ بۆ بەکارهێنان لە هەموو براندەکان (Dolce و Polished و Core)',
 'all', 2000, true, null, null, 80)

on conflict (id) do update set
  name = excluded.name, name_ar = excluded.name_ar, name_ku = excluded.name_ku,
  brand = excluded.brand, points = excluded.points, active = excluded.active,
  starts_on = excluded.starts_on, ends_on = excluded.ends_on, sort_order = excluded.sort_order;

commit;

-- Check: the active rewards, in order
select points, name, brand from public.rewards where active order by points;

-- ───────── UNDO (only if you want the old list back) ─────────
-- update public.rewards set active = false where id in ('rw_massage20','rw_coreclass_free','rw_washblow','rw_dol50','rw_manipedi_lymph','rw_all200');
-- update public.rewards set active = true  where id in ('rw_pol15','rw_poladd','rw_dol30','rw_coreclass','rw_dolprem','rw_dol75','rw_all100');
