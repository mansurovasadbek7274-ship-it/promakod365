# Promakod365.uz — promokodlar katalogi

Fayllar:
- `index.html` — asosiy promokodlar katalogi (Supabase'dan `promos` va `banners` ma'lumotlarini oladi)
- `shop.html` — do‘kon sahifasi (`shop_products` jadvalidan mahsulotlarni ko‘rsatadi)
- `admin.html` — admin panel (Supabase Auth bilan kirish; promokod, banner, do‘kon mahsulotlari va statistika boshqaruvi)
- `config.js` — Supabase URL va publishable/anon kalit
- `logo.jpg` — sayt logotipi va favicon
- `sql/schema.sql` — jadvallar (`promos`, `banners`, `shop_products`, `analytics_events`), RLS xavfsizlik qoidalari va boshlang‘ich ma'lumotlar
- `robots.txt` va `sitemap.xml` — qidiruv tizimlari (SEO) sozlamalari

## 1. Supabase sozlash
1. supabase.com da loyiha oching.
2. SQL Editor da `sql/schema.sql` ni ishga tushiring (Run).
3. Authentication -> Users -> Add user: admin uchun email va parol yarating.
4. Project Settings -> API dan Project URL va `anon public` / `publishable` kalitni nusxalab, `config.js` ga qo‘ying.

## 2. VS Code da sinash
1. Papkani VS Code da oching (File -> Open Folder).
2. Tavsiya etilgan "Live Server" kengaytmasini o‘rnating.
3. `index.html` ustiga o‘ng tugma -> "Open with Live Server".
4. Admin: `admin.html` ga o‘ting yoki tizimga kirilganidan so‘ng menyudagi "Admin panel" havolasini bosing.

Eslatma: Live Server (`http://127.0.0.1:5500`) manzilini Supabase'da ruxsat etilgan URL sifatida qo‘shish kerak bo‘lishi mumkin: Authentication -> URL Configuration -> Site URL / Redirect URLs.

## 3. Joylash
Netlify Drop (app.netlify.com/drop) ga papkani tashlang yoki GitHub Pages ishlating. Domen: `promakod365.uz`.
