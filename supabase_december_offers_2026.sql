-- Dolce — December Offers 2026 (1–31 December)
-- Adds a "December Offers" category to Dolce's menu with the 6 offers from the poster.
-- (settings.value is jsonb on the live database.)
-- Run once in Supabase → SQL Editor. Safe to run again (it updates the same 6 rows).
-- To remove in January: run the "REMOVE" block at the bottom.

begin;

-- 1) Put "December Offers" first in Dolce's category list.
--    The app saves this list as JSON text inside a jsonb value, so read it either way
--    and write it back the same way the app does.
insert into public.settings (key, value)
values ('categories:dolce', to_jsonb('["December Offers","Wellness","Fillers","Skin boosters","Facials","Botox","Dermatology","Laser hair removal","Spa","Testing","Hair loss treatments","Aesthetic gynecology"]'::text))
on conflict (key) do update
set value = to_jsonb((
      jsonb_build_array('December Offers') || coalesce((
        select jsonb_agg(t.c order by t.n)
        from jsonb_array_elements_text(
               case jsonb_typeof(public.settings.value)
                 when 'array'  then public.settings.value
                 when 'string' then (public.settings.value #>> '{}')::jsonb
                 else '[]'::jsonb end
             ) with ordinality as t(c, n)
        where t.c <> 'December Offers'
      ), '[]'::jsonb)
    )::text);

-- 2) The 6 offers
insert into public.services
  (id, brand, name, category, duration, price_usd, discount_percent,
   discount_starts_on, discount_ends_on, description, image,
   home_ok, staff_count, sort_order)
values
('svc_dolce_dec26_01','dolce','The Lift & Hydrate — HIFU + Intense Hydration Facial','December Offers','120',
 525, 19, '2026-12-01','2026-12-31',
 E'# THE LIFT & HYDRATE\n\n**December offer: $425 instead of $525**\n\n1 session of Ultraformer III HIFU + Intense Hydration Facial.\n\nAvailable 1–31 December 2026.',
 'https://rljfpxxgtuujcdxvcuow.supabase.co/storage/v1/object/public/media/service/2026-11/mmw6eakspd33b16e4.jpg',
 false, 1, -6),

('svc_dolce_dec26_02','dolce','The Ultimate Glow — Hydrafacial + HIFU + Skinbooster','December Offers','150',
 585, 0, null, null,
 E'# THE ULTIMATE GLOW\n\n**December offer: $585 (regular price $775)**\n\nExpress Hydrafacial + Ultraformer III HIFU + Skinbooster.\n\nAvailable 1–31 December 2026.',
 'https://rljfpxxgtuujcdxvcuow.supabase.co/storage/v1/object/public/media/service/2026-11/mmwnop6o657a61e20.jpg',
 false, 1, -5),

('svc_dolce_dec26_03','dolce','Festive Glow — Spray Tan + REYU Glow Facial','December Offers','90',
 160, 25, '2026-12-01','2026-12-31',
 E'# FESTIVE GLOW\n\n**December offer: 25% off**\n\nSpray Tan (The Glow) + REYU Glow Facial.\n\nAvailable 1–31 December 2026.',
 'https://rljfpxxgtuujcdxvcuow.supabase.co/storage/v1/object/public/media/service/2026-11/mmwqhzjjocda8babe.jpg',
 false, 1, -4),

('svc_dolce_dec26_04','dolce','The Perfect Touch — Lip Filler + Botox','December Offers','45',
 300, 15, '2026-12-01','2026-12-31',
 E'# THE PERFECT TOUCH\n\n**December offer: 15% off**\n\nLip Filler (Revanesse® Kiss+) + Baby Lips / Lip Flip Botox.\n\nAvailable 1–31 December 2026.',
 'https://rljfpxxgtuujcdxvcuow.supabase.co/storage/v1/object/public/media/service/2026-11/mmwnl4zy41485cbd4.jpg',
 false, 1, -3),

('svc_dolce_dec26_05','dolce','Anti-Hair Loss Drip for 2 People','December Offers','45',
 600, 30, '2026-12-01','2026-12-31',
 E'# ANTI-HAIR LOSS DRIP — FOR 2 PEOPLE\n\n**December offer: 30% off when you book for 2 people**\n\nTwo Hair Boost IV drips (one per person). The price shown is for both people.\n\nAvailable 1–31 December 2026.',
 'https://rljfpxxgtuujcdxvcuow.supabase.co/storage/v1/object/public/media/service/2026-09/mmujxeq3y8605b3df.jpg',
 false, 1, -2),

('svc_dolce_dec26_06','dolce','Double Chin Melt — HIFU (Chin + Jaw) + Lemon Bottle','December Offers','60',
 300, 0, null, null,
 E'# DOUBLE CHIN MELT\n\n**December offer: $300 (regular price $450)**\n\nUltraformer III HIFU (chin + jaw) + Lemon Bottle Fat Dissolver (double chin), 1 session.\n\nAvailable 1–31 December 2026.',
 'https://rljfpxxgtuujcdxvcuow.supabase.co/storage/v1/object/public/media/service/2026-11/mmwqcqqu014c0709e.jpg',
 false, 1, -1)

on conflict (id) do update set
  name = excluded.name, category = excluded.category, duration = excluded.duration,
  price_usd = excluded.price_usd, discount_percent = excluded.discount_percent,
  discount_starts_on = excluded.discount_starts_on, discount_ends_on = excluded.discount_ends_on,
  description = excluded.description, image = excluded.image,
  home_ok = excluded.home_ok, staff_count = excluded.staff_count,
  sort_order = excluded.sort_order;

commit;

-- Check: should list 6 rows
select name, price_usd, discount_percent from public.services
where id like 'svc_dolce_dec26_%' order by sort_order;

-- ───────── REMOVE (run in January, NOT now) ─────────
-- delete from public.services where id like 'svc_dolce_dec26_%';
-- update public.settings
--   set value = to_jsonb(coalesce((select jsonb_agg(t.c order by t.n) from jsonb_array_elements_text(case jsonb_typeof(value) when 'array' then value when 'string' then (value #>> '{}')::jsonb else '[]'::jsonb end) with ordinality t(c, n) where t.c <> 'December Offers'), '[]'::jsonb)::text)
--   where key = 'categories:dolce';
