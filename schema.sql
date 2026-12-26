-- Promakod365: jadval, xavfsizlik qoidalari va boshlang'ich ma'lumotlar.
-- Supabase: SQL Editor -> New query -> shu kodni joylab Run bosing.

create table if not exists promos (
  id bigint generated always as identity primary key,
  brand text not null,
  title text,
  region text default 'Butun O‘zbekiston',
  category text not null default 'Marketpleys',
  discount text,
  code text,
  url text,
  expires text default 'Cheklanmagan',
  status text not null default 'Faol',
  is_new boolean not null default false,
  created_at timestamptz not null default now()
);

-- Agar jadval avval yaratilgan bo'lsa, url va logo_url ustunlarini qo'shish va code ni ixtiyoriy qilish:
alter table promos add column if not exists url text;
alter table promos add column if not exists logo_url text;
alter table promos add column if not exists copies_count integer not null default 0;
alter table promos alter column code drop not null;

-- Foydalanuvchi nusxa olganda copies_count ni xavfsiz +1 qilish funksiyasi
create or replace function increment_promo_copy(promo_id bigint)
returns void
language sql
security definer
set search_path = public
as $$
  update promos set copies_count = coalesce(copies_count, 0) + 1 where id = promo_id;
$$;
grant execute on function increment_promo_copy(bigint) to anon, authenticated;

alter table promos enable row level security;

-- Hamma ko'ra oladi (katalog sahifasi uchun)
drop policy if exists "public read promos" on promos;
create policy "public read promos" on promos
  for select using (true);

-- Faqat sizning admin emailingiz (mansurovasadbek7274@gmail.com) yozishi/o'zgartirishi mumkin
drop policy if exists "admin insert promos" on promos;
create policy "admin insert promos" on promos
  for insert to authenticated
  with check ((auth.jwt() ->> 'email') = 'mansurovasadbek7274@gmail.com');

drop policy if exists "admin update promos" on promos;
create policy "admin update promos" on promos
  for update to authenticated
  using ((auth.jwt() ->> 'email') = 'mansurovasadbek7274@gmail.com')
  with check ((auth.jwt() ->> 'email') = 'mansurovasadbek7274@gmail.com');

drop policy if exists "admin delete promos" on promos;
create policy "admin delete promos" on promos
  for delete to authenticated
  using ((auth.jwt() ->> 'email') = 'mansurovasadbek7274@gmail.com');

-- Telegram bot bazasidagi barcha promokodlar va aksiyalar (faqat jadval bo'sh bo'lganda qo'shiladi)
do $$
begin
  if not exists (select 1 from promos) then
    insert into promos (brand, title, region, category, discount, code, url, expires, status, is_new) values
     ('Bellissimo Pizza', '70 000 so‘mdan yuqori ilk buyurtmaga -30 000 so‘m chegirma (faqat ilovada)', 'Butun O‘zbekiston', 'Taom', '-30 000 so‘m', 'ASADBEK30', 'https://bp.uz/app', '31.12.2026', 'Faol', true),
     ('Yandex Eats', '120 000 so‘mdan yuqori birinchi buyurtmaga –45 000 so‘m (Do‘konlar: UZR4BN –35 000 so‘m)', 'Toshkent, Samarqand', 'Taom', '-45 000 so‘m', 'UKNI73', null, '31.12.2026', 'Faol', true),
     ('WB Taxi', 'Birinchi safaringizga 20 000 so‘mgacha chegirma (20 000 tarvuz = 20 000 so‘m)', 'Butun O‘zbekiston', 'Transport', '-20 000 so‘m', '51E7cNLC5YVKA', null, '31.12.2026', 'Faol', true),
     ('Yandex Lavka', 'Birinchi buyurtmangizga 55% chegirma (70 000 so‘mgacha, bank kartasi orqali)', 'Toshkent', 'Taom', '-55%', 'NUR36729', 'https://lavkauz.prfl.me/Promokodchi_uz/1rcht2', '31.12.2026', 'Faol', true),
     ('Yandex Plus', '30 kunlik bepul obuna: Music, Kinopoisk, Books va Yandex Go keshbek', 'Butun O‘zbekiston', 'Raqamli, Transport', '30 kun bepul', '59YSJSFJ68', 'https://ypls-eats.prfl.me/Uzum_Eats_Promokodlar/74o14u', '31.12.2026', 'Faol', true),
     ('JET', 'JET samokatlarida birinchi sayohatingizga 50% chegirma', 'Toshkent', 'Transport', '-50%', 'EUGHWF', 'https://jetshr.onelink.me/s6Xh/jetinvite', '31.12.2026', 'Faol', true),
     ('Dodo Pizza', 'Birinchi buyurtmangizga -30% chegirma (faqat ilova orqali)', 'Butun O‘zbekiston', 'Taom', '-30%', 'DODO30', null, '31.12.2026', 'Faol', false),
     ('TBC Bank', 'Salom Card buyurtma qilib 300 000 so‘m xarid qiling va 50 000 so‘m bonus oling', 'Butun O‘zbekiston', 'Bank', '50 000 so‘m', 'VSD878B919', 'https://app.tbcbank.uz/SfqR/1zkhgk19', '31.12.2026', 'Faol', true),
     ('SQB Bank', 'SQB Mobile ilovasini yuklab olib promokod kiriting va qulayliklardan foydalaning', 'Butun O‘zbekiston', 'Bank', 'Bonus', '6IQTTMF', 'https://mobile.sqb.uz/api/page/referral?id=6I1QTTMF', '31.12.2026', 'Faol', false),
     ('Payme Plus', '30 kun bepul: 5 mln so‘mgacha 0% komissiya, 1% keshbek, Yandex Go’da 10% gacha', 'Butun O‘zbekiston', 'Bank', '30 kun bepul', null, 'https://paymeuz.onelink.me/raWU/r/?invite=R8R5X7Z', '31.12.2026', 'Faol', true),
     ('Uzum Bank', 'Korzinkaʼdan Uzum karta bilan to‘lab har bir xariddan 7% keshbek oling', 'Butun O‘zbekiston', 'Bank', '7% keshbek', null, 'https://b.2u.uz/ref?c=50&a=paVA84yvAa', '31.12.2026', 'Faol', false),
     ('Uzum Market', 'Bepul Uzum karta orqali Uzum Marketda 30% gacha chegirma va 10% gacha keshbek', 'Butun O‘zbekiston', 'Marketpleys', '30% gacha', null, 'https://b.2u.uz/ref?c=50&a=paVA84yvAa', '31.12.2026', 'Faol', false),
     ('Uzum Tezkor', '60 000 so‘mdan yuqori xaridga bepul yetkazish va Uzum karta bilan 5% chegirma', 'Butun O‘zbekiston', 'Taom', 'Bepul yetkazish', 'BEPUL', 'https://b.2u.uz/ref?c=50&a=paVA84yvAa', '31.12.2026', 'Faol', false),
     ('Listee', 'Dastlabki 3 ta yetkazib berish 1 so‘mdan, birinchi e’longa 90% chegirma', 'Butun O‘zbekiston', 'Marketpleys', '-90%', 'AFF4AKQ5', 'https://listee.prfl.me/Promokodchi_uz/jeyffy', '31.12.2026', 'Faol', true),
     ('Yodla', 'YHQ testlariga tayyorlanish uchun Yodla Pro’ga 10% chegirma', 'Butun O‘zbekiston', 'Raqamli', '-10%', 'ASADBEK10', 'https://yodla-app.uz/app/buy-pro?promo=ASADBEK10', '31.12.2026', 'Faol', false),
     ('Rizo Go', 'Ilovani yuklab olib 30 kun ichida birinchi safaringizni qiling — 10 000 ball bonus', 'Butun O‘zbekiston', 'Transport', '10 000 ball', null, 'https://go.rizo.uz/r/w69jkvzc', '31.12.2026', 'Faol', false),
     ('Beeline Internet Paketlari', '7 kunlik va 30 kunlik hamyonbop internet paketlari (Telegram guruh)', 'Butun O‘zbekiston', 'Raqamli', 'Maxsus narx', null, 'https://t.me/beeline_internet_paketlar', 'Cheklanmagan', 'Faol', false),
     ('Pul ishlash (Uzum)', 'Do‘stlaringizga bepul Uzum karta tavsiya qilib 40 000 so‘mgacha bonus oling', 'Butun O‘zbekiston', 'Bank', '40 000 so‘m', null, 'https://telegram.me/UzumBankRbot?start=paVA84yvAa', 'Cheklanmagan', 'Faol', false),
     ('Coca-Cola Aksiya', 'Tillarang qopqoq ostidagi kodlarni ro‘yxatdan o‘tkazib 10 ta Jetour yutib oling', 'Butun O‘zbekiston', 'Marketpleys', 'Jetour yutug‘i', null, 'https://t.me/uzcocacolabot?start=ref_899582825', '31.12.2026', 'Faol', true),
     ('CS2 Skinlar', 'Telegram ilovasida topshiriqlarni bajaring va har kuni bepul CS2 skinlarini oling', 'Butun O‘zbekiston', 'Raqamli', 'Bepul skin', null, 'https://t.me/cs_shot_bot/app?startapp=ref_82d1e381-4b34-4034-8e87-8a2144a06d5b', 'Cheklanmagan', 'Faol', false);
  end if;
end $$;

-- Aylanuvchi bannerlar jadvali
create table if not exists banners (
  id bigint generated always as identity primary key,
  badge text default 'TOP AKSIYA',
  brand text not null,
  title text not null,
  description text,
  code text,
  url text,
  image_url text,
  bg_theme text default 'red',
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

alter table banners enable row level security;

drop policy if exists "public read banners" on banners;
create policy "public read banners" on banners
  for select using (true);

drop policy if exists "admin insert banners" on banners;
create policy "admin insert banners" on banners
  for insert to authenticated
  with check ((auth.jwt() ->> 'email') = 'mansurovasadbek7274@gmail.com');

drop policy if exists "admin update banners" on banners;
create policy "admin update banners" on banners
  for update to authenticated
  using ((auth.jwt() ->> 'email') = 'mansurovasadbek7274@gmail.com')
  with check ((auth.jwt() ->> 'email') = 'mansurovasadbek7274@gmail.com');

drop policy if exists "admin delete banners" on banners;
create policy "admin delete banners" on banners
  for delete to authenticated
  using ((auth.jwt() ->> 'email') = 'mansurovasadbek7274@gmail.com');

notify pgrst, 'reload schema';

-- Statistika jadvali (tashriflar, nusxalashlar, qidiruvlar)
create table if not exists analytics_events (
  id bigint generated always as identity primary key,
  event_type text not null,
  label text,
  created_at timestamptz not null default now()
);

alter table analytics_events enable row level security;

drop policy if exists "public insert analytics" on analytics_events;

-- Do'kon (Shop) mahsulotlari jadvali
create table if not exists shop_products (
  id bigint generated always as identity primary key,
  title text not null,
  description text,
  price text not null,
  quantity text default 'Mavjud',
  image_url text,
  url text not null,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

alter table shop_products enable row level security;

drop policy if exists "public read shop_products" on shop_products;
create policy "public read shop_products" on shop_products
  for select using (true);

drop policy if exists "admin insert shop_products" on shop_products;
create policy "admin insert shop_products" on shop_products
  for insert to authenticated
  with check ((auth.jwt() ->> 'email') = 'mansurovasadbek7274@gmail.com');

drop policy if exists "admin update shop_products" on shop_products;
create policy "admin update shop_products" on shop_products
  for update to authenticated
  using ((auth.jwt() ->> 'email') = 'mansurovasadbek7274@gmail.com')
  with check ((auth.jwt() ->> 'email') = 'mansurovasadbek7274@gmail.com');

drop policy if exists "admin delete shop_products" on shop_products;
create policy "admin delete shop_products" on shop_products
  for delete to authenticated
  using ((auth.jwt() ->> 'email') = 'mansurovasadbek7274@gmail.com');

notify pgrst, 'reload schema';
create policy "public insert analytics" on analytics_events
  for insert to anon, authenticated
  with check (event_type in ('visit', 'copy', 'search', 'shop_click'));

drop policy if exists "admin read analytics" on analytics_events;
create policy "admin read analytics" on analytics_events
  for select to authenticated
  using ((auth.jwt() ->> 'email') = 'mansurovasadbek7274@gmail.com');

notify pgrst, 'reload schema';
