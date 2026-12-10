-- Dolce+ chatbot: shop tags + offer end dates + exact offer prices (Dec 2026)
-- Source: shop_offers_tags_reviewed.csv (approved by Kawa, 10 Dec 2026).
-- Run once in Supabase → SQL Editor. Safe to run again.
-- Nothing is deleted. Prices are NOT changed.
begin;

-- 1) Services: "Show until" date. After this day the service is hidden from the
--    client app, search and chatbot (it stays in Admin).
alter table public.services add column if not exists available_until date;

-- 2) Products: chatbot tags. No primary concern = "browse only"
--    (never recommended; listed only when a client asks by name or category).
alter table public.products add column if not exists primary_concerns text[] not null default '{}';
alter table public.products add column if not exists secondary_concerns text[] not null default '{}';
alter table public.products add column if not exists area text;
alter table public.products add column if not exists bot_category text;

-- 3) The 6 December offers: tags + end date 31 Dec 2026

update public.services set primary_concerns=array['skin_laxity','skin_hydration']::text[], secondary_concerns=array['dull_skin','fine_lines']::text[], area='face', bot_handling='recommend', available_until='2026-12-31' where id='svc_dolce_dec26_01';
update public.services set primary_concerns=array['dull_skin','skin_laxity']::text[], secondary_concerns=array['skin_hydration','pores','skin_texture']::text[], area='face', bot_handling='recommend', available_until='2026-12-31' where id='svc_dolce_dec26_02';
update public.services set primary_concerns=array['tanning','skin_laxity']::text[], secondary_concerns=array['dull_skin']::text[], area='face + body', bot_handling='recommend', available_until='2026-12-31' where id='svc_dolce_dec26_03';
update public.services set primary_concerns=array['lip_enhancement']::text[], secondary_concerns='{}'::text[], area='lips', bot_handling='recommend', available_until='2026-12-31' where id='svc_dolce_dec26_04';
update public.services set primary_concerns=array['hair_loss','hair_care']::text[], secondary_concerns='{}'::text[], area='hair / scalp', bot_handling='recommend', available_until='2026-12-31' where id='svc_dolce_dec26_05';
update public.services set primary_concerns=array['body_contouring','facial_contouring']::text[], secondary_concerns=array['skin_laxity']::text[], area='chin', bot_handling='recommend', available_until='2026-12-31' where id='svc_dolce_dec26_06';

-- 4) Products (from the reviewed CSV)
update public.products set primary_concerns=array['flexibility_mobility']::text[], secondary_concerns=array['fitness_strength']::text[], area='whole body', bot_category='wellness' where id='p3';
update public.products set primary_concerns=array['pores']::text[], secondary_concerns=array['oily_skin','pigmentation']::text[], area='face', bot_category='skincare' where id='pmub8pi3w93b8c344';
update public.products set primary_concerns=array['body_hydration']::text[], secondary_concerns='{}'::text[], area='whole body', bot_category='wellness' where id='pmucv7dlx7b8b4224';
update public.products set primary_concerns=array['flexibility_mobility']::text[], secondary_concerns=array['fitness_strength']::text[], area='whole body', bot_category='wellness' where id='pmucvb0gpc322fc92';
update public.products set primary_concerns='{}'::text[], secondary_concerns='{}'::text[], area='whole body', bot_category='activewear' where id='pmucvmhmk63c6c6e4';
update public.products set primary_concerns='{}'::text[], secondary_concerns='{}'::text[], area='whole body', bot_category='activewear' where id='pmucvoa11cef25f4b';
update public.products set primary_concerns='{}'::text[], secondary_concerns='{}'::text[], area='whole body', bot_category='activewear' where id='pmucvq5n2d9933d60';
update public.products set primary_concerns='{}'::text[], secondary_concerns='{}'::text[], area='whole body', bot_category='activewear' where id='pmucvsx9o536454cb';
update public.products set primary_concerns='{}'::text[], secondary_concerns='{}'::text[], area='whole body', bot_category='activewear' where id='pmucvu1awe59f14aa';
update public.products set primary_concerns='{}'::text[], secondary_concerns='{}'::text[], area='whole body', bot_category='activewear' where id='pmucvz5ka96b835e7';
update public.products set primary_concerns='{}'::text[], secondary_concerns='{}'::text[], area='whole body', bot_category='activewear' where id='pmucw276gdc583abb';
update public.products set primary_concerns='{}'::text[], secondary_concerns='{}'::text[], area='whole body', bot_category='activewear' where id='pmucw4bn6d8eaccdb';
update public.products set primary_concerns='{}'::text[], secondary_concerns='{}'::text[], area='whole body', bot_category='activewear' where id='pmucw4wrg7c212d7c';
update public.products set primary_concerns='{}'::text[], secondary_concerns='{}'::text[], area='whole body', bot_category='activewear' where id='pmucw6zpt2b9e3240';
update public.products set primary_concerns='{}'::text[], secondary_concerns='{}'::text[], area='whole body', bot_category='activewear' where id='pmucw9x1u81170d6b';
update public.products set primary_concerns=array['excess_sweating']::text[], secondary_concerns='{}'::text[], area='underarms', bot_category='body care' where id='pmucwgntgf57cc8e1';
update public.products set primary_concerns='{}'::text[], secondary_concerns='{}'::text[], area='whole body', bot_category='wellness device' where id='pmucwjclta1cc70ae';
update public.products set primary_concerns='{}'::text[], secondary_concerns='{}'::text[], area='whole body', bot_category='activewear' where id='pmue1obrx6d645886';
update public.products set primary_concerns='{}'::text[], secondary_concerns='{}'::text[], area='whole body', bot_category='activewear' where id='pmue1pzfhf3f6313f';
update public.products set primary_concerns='{}'::text[], secondary_concerns='{}'::text[], area='whole body', bot_category='activewear' where id='pmue1r7mzfc7513d7';
update public.products set primary_concerns='{}'::text[], secondary_concerns='{}'::text[], area='whole body', bot_category='activewear' where id='pmue1rnmjfb454720';
update public.products set primary_concerns='{}'::text[], secondary_concerns='{}'::text[], area='whole body', bot_category='activewear' where id='pmue1wgap97866a5f';
update public.products set primary_concerns='{}'::text[], secondary_concerns='{}'::text[], area='whole body', bot_category='activewear' where id='pmue1xi3j75c4087c';
update public.products set primary_concerns='{}'::text[], secondary_concerns='{}'::text[], area='whole body', bot_category='activewear' where id='pmue24lyy5c3ba2e0';
update public.products set primary_concerns='{}'::text[], secondary_concerns='{}'::text[], area='whole body', bot_category='activewear' where id='pmue26bkm52c9d6fe';
update public.products set primary_concerns='{}'::text[], secondary_concerns='{}'::text[], area='whole body', bot_category='activewear' where id='pmue28gxk7918fb51';
update public.products set primary_concerns='{}'::text[], secondary_concerns='{}'::text[], area='whole body', bot_category='activewear' where id='pmue29occ0344de14';
update public.products set primary_concerns=array['dull_skin']::text[], secondary_concerns=array['sun_damage','fine_lines','pigmentation']::text[], area='face', bot_category='skincare' where id='pmue8f2mq9756e1f2';
update public.products set primary_concerns=array['wrinkles']::text[], secondary_concerns=array['skin_laxity']::text[], area='face', bot_category='skincare' where id='pmue8iq0pd28fa410';
update public.products set primary_concerns=array['wrinkles']::text[], secondary_concerns=array['skin_laxity']::text[], area='face', bot_category='skincare' where id='pmue8oqt9edd24c43';
update public.products set primary_concerns=array['pores']::text[], secondary_concerns=array['active_acne','oily_skin']::text[], area='face', bot_category='skincare' where id='pmue8qu3xd195740e';
update public.products set primary_concerns=array['dull_skin']::text[], secondary_concerns=array['skin_texture']::text[], area='face', bot_category='skincare' where id='pmue8tltha3059b29';
update public.products set primary_concerns=array['sun_damage']::text[], secondary_concerns='{}'::text[], area='face', bot_category='skincare' where id='pmue98le35aec7807';
update public.products set primary_concerns='{}'::text[], secondary_concerns='{}'::text[], area='face', bot_category='skincare' where id='pmue9bejz97a6290b';
update public.products set primary_concerns=array['dull_skin']::text[], secondary_concerns=array['pigmentation']::text[], area='face', bot_category='skincare' where id='pmue9jknc4f40198a';
update public.products set primary_concerns=array['pores']::text[], secondary_concerns=array['oily_skin','pigmentation']::text[], area='face', bot_category='skincare' where id='pmue9l61m08a6714b';
update public.products set primary_concerns=array['fine_lines']::text[], secondary_concerns=array['wrinkles','skin_texture']::text[], area='face', bot_category='skincare' where id='pmue9phzm9b945941';
update public.products set primary_concerns=array['fine_lines']::text[], secondary_concerns=array['skin_texture']::text[], area='face', bot_category='skincare' where id='pmue9zn68709b3822';
update public.products set primary_concerns=array['oily_skin']::text[], secondary_concerns=array['skin_texture']::text[], area='face', bot_category='skincare' where id='pmuea7t4xde31069b';
update public.products set primary_concerns='{}'::text[], secondary_concerns='{}'::text[], area='face', bot_category='skincare' where id='pmuea9pjhfcc34e90';
update public.products set primary_concerns=array['hair_styling']::text[], secondary_concerns='{}'::text[], area='hair / scalp', bot_category='hair care' where id='pmv9kjw843670ab1e';
update public.products set primary_concerns=array['hair_care']::text[], secondary_concerns='{}'::text[], area='hair / scalp', bot_category='hair care' where id='pmv9knsfic1ec86ee';
update public.products set primary_concerns='{}'::text[], secondary_concerns='{}'::text[], area='hair / scalp', bot_category='hair fragrance' where id='pmv9kor2ib051bbca';
update public.products set primary_concerns=array['tanning']::text[], secondary_concerns=array['makeup']::text[], area='body', bot_category='body care' where id='pmv9ktqe4242071ed';
update public.products set primary_concerns=array['hair_care']::text[], secondary_concerns='{}'::text[], area='hair / scalp', bot_category='hair care' where id='pmv9kw39b49197edd';
update public.products set primary_concerns=array['hair_care']::text[], secondary_concerns='{}'::text[], area='hair / scalp', bot_category='hair care' where id='pmv9kx4jde16981f0';
update public.products set primary_concerns=array['hair_care']::text[], secondary_concerns='{}'::text[], area='hair / scalp', bot_category='hair care' where id='pmv9l0daa484e6af2';
update public.products set primary_concerns=array['hair_care']::text[], secondary_concerns='{}'::text[], area='hair / scalp', bot_category='hair care' where id='pmv9m7i161da72f67';
update public.products set primary_concerns=array['hair_styling']::text[], secondary_concerns='{}'::text[], area='hair / scalp', bot_category='hair care' where id='pmv9m99zl78e5675d';
update public.products set primary_concerns=array['skin_hydration']::text[], secondary_concerns='{}'::text[], area='body', bot_category='wellness' where id='pmv9mat5355e189ba';
update public.products set primary_concerns=array['makeup']::text[], secondary_concerns='{}'::text[], area='face', bot_category='makeup' where id='pmv9mcz8p3f3eb313';
update public.products set primary_concerns=array['makeup']::text[], secondary_concerns='{}'::text[], area='face', bot_category='makeup' where id='pmv9mf9rdb745c78e';
update public.products set primary_concerns=array['makeup']::text[], secondary_concerns='{}'::text[], area='face', bot_category='makeup' where id='pmv9mhcr0d49150bb';
update public.products set primary_concerns=array['hair_care']::text[], secondary_concerns=array['hair_styling']::text[], area='hair / scalp', bot_category='hair care' where id='pmvgwh9h9bb875030';
update public.products set primary_concerns=array['makeup']::text[], secondary_concerns='{}'::text[], area='face', bot_category='makeup' where id='pmvhu7yep775f68f7';
update public.products set primary_concerns=array['lashes_brows']::text[], secondary_concerns='{}'::text[], area='lashes_brows', bot_category='body care' where id='pmvhvkqi3567310d0';
update public.products set primary_concerns=array['wrinkles']::text[], secondary_concerns=array['fine_lines','skin_texture']::text[], area='face', bot_category='skincare' where id='pmvz7l3yz68d1fa93';
update public.products set primary_concerns=array['sun_damage']::text[], secondary_concerns=array['pigmentation']::text[], area='face', bot_category='skincare' where id='pmvz7rw1jbe02e87a';
update public.products set primary_concerns=array['sun_damage']::text[], secondary_concerns=array['pigmentation']::text[], area='face', bot_category='skincare' where id='pmvz7vz20e309b5d5';
update public.products set primary_concerns='{}'::text[], secondary_concerns='{}'::text[], area='body', bot_category='studio accessory' where id='pmwku238sf9ade9a9';
update public.products set primary_concerns=array['oily_skin']::text[], secondary_concerns=array['pores','skin_texture']::text[], area='face', bot_category='skincare' where id='pmwrztz5pb1f91383';
update public.products set primary_concerns=array['skin_hydration']::text[], secondary_concerns=array['redness_sensitivity']::text[], area='face', bot_category='skincare' where id='pmwtdo5gsdaa3c362';
update public.products set primary_concerns=array['pores']::text[], secondary_concerns=array['skin_hydration']::text[], area='face', bot_category='skincare' where id='pmwtifbnn6ef8de70';
update public.products set primary_concerns=array['pigmentation']::text[], secondary_concerns=array['fine_lines','sun_damage']::text[], area='face', bot_category='skincare' where id='pmwuw5vny1d842aa4';
update public.products set primary_concerns=array['pigmentation']::text[], secondary_concerns=array['dull_skin','skin_texture']::text[], area='face', bot_category='skincare' where id='pmwuwt65s04f39072';
update public.products set primary_concerns=array['skin_hydration']::text[], secondary_concerns=array['fine_lines','skin_laxity']::text[], area='face', bot_category='skincare' where id='pmwuxb0qq795f5278';
update public.products set primary_concerns=array['body_hydration']::text[], secondary_concerns=array['fitness_strength']::text[], area='whole body', bot_category='wellness' where id='pmx5zvs4g7d7b9ccf';

-- 5) Exact offer prices ("$300 instead of $450").
--    A % can't always give the exact price ($450 − 33% = $301), so an item can now
--    have a fixed offer price. It wins over the %. The % stays as the nearest whole
--    number for older app versions.
alter table public.services add column if not exists sale_price_usd numeric;
alter table public.products add column if not exists sale_price_usd numeric;
do $$ begin
  if not exists (select 1 from pg_constraint where conname = 'services_sale_price_ck') then
    alter table public.services add constraint services_sale_price_ck check (sale_price_usd is null or sale_price_usd > 0);
  end if;
  if not exists (select 1 from pg_constraint where conname = 'products_sale_price_ck') then
    alter table public.products add constraint products_sale_price_ck check (sale_price_usd is null or sale_price_usd > 0);
  end if;
end $$;

-- The server price checks (what a booking / shop order is actually saved at) use the same rule.
create or replace function public.service_price_now(p_brand text, p_service_id text)
returns numeric language sql stable security definer set search_path = public, pg_temp as $$
  select case
           when s.sale_price_usd is not null and s.sale_price_usd < s.price_usd
                and (s.discount_starts_on is null or s.discount_starts_on <= public.erbil_today())
                and (s.discount_ends_on   is null or s.discount_ends_on   >= public.erbil_today())
             then s.sale_price_usd
           when public.discount_on_now(s.discount_percent, s.discount_starts_on, s.discount_ends_on)
             then round(s.price_usd * (1 - s.discount_percent / 100.0))
           else s.price_usd end
    from public.services s
   where s.id = p_service_id and s.brand = p_brand
   limit 1;
$$;

create or replace function public.product_unit_price(p public.products)
returns numeric language sql stable as $$
  select case
           when p.sale_price_usd is not null and p.sale_price_usd < p.price_usd
                and (p.discount_starts_on is null or p.discount_starts_on <= public.erbil_today())
                and (p.discount_ends_on   is null or p.discount_ends_on   >= public.erbil_today())
             then p.sale_price_usd
           when public.discount_on_now(p.discount_percent, p.discount_starts_on, p.discount_ends_on)
             then round(p.price_usd * (100 - p.discount_percent) / 100.0)
           else p.price_usd end;
$$;

-- The offers whose description gives an exact price (dates 1–31 Dec like the others).
update public.services set sale_price_usd = 585, discount_percent = 24,
       discount_starts_on = '2026-12-01', discount_ends_on = '2026-12-31'
 where id = 'svc_dolce_dec26_02';   -- The Ultimate Glow: $585 (regular $775)
update public.services set sale_price_usd = 300, discount_percent = 33,
       discount_starts_on = '2026-12-01', discount_ends_on = '2026-12-31'
 where id = 'svc_dolce_dec26_06';   -- Double Chin Melt: $300 (regular $450)
update public.services set sale_price_usd = 425
 where id = 'svc_dolce_dec26_01';   -- The Lift & Hydrate: $425 instead of $525

commit;

-- Check: offer prices as clients will see them (Ultimate Glow 585, Double Chin 300, Lift & Hydrate 425)
select name, price_usd, discount_percent, sale_price_usd,
       public.service_price_now('dolce', id) as price_charged
  from public.services where id like 'svc_dolce_dec26_%' order by id;

-- Check: 6 offers with an end date, 67 products with a category
select count(*) filter (where available_until is not null) as offers_with_end_date from public.services where id like 'svc_dolce_dec26_%';
select count(*) filter (where bot_category is not null) as products_with_category,
       count(*) filter (where cardinality(primary_concerns)=0) as browse_only
from public.products;
