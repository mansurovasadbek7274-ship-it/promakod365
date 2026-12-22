# Promakod365.uz — promokodlar katalogi

Fayllar:
- `index.html` — asosiy katalog sahifasi (Stitch dizayni, Supabase'dan ma'lumot oladi)
- `admin.html` — admin panel (Supabase Auth bilan kirish, promokod qo'shish/tahrirlash/o'chirish)
- `js/config.js` — Supabase URL va anon kalit
- `sql/schema.sql` — jadval, xavfsizlik qoidalari va boshlang'ich ma'lumotlar

## 1. Supabase sozlash
1. supabase.com da loyiha oching.
2. SQL Editor da `sql/schema.sql` ni ishga tushiring (Run).
3. Authentication -> Users -> Add user: admin uchun email va parol yarating.
4. Project Settings -> API dan Project URL va `anon public` kalitni nusxalab, `js/config.js` ga qo'ying.

## 2. VS Code da sinash
1. Papkani VS Code da oching (File -> Open Folder).
2. Tavsiya etilgan "Live Server" kengaytmasini o'rnating.
3. `index.html` ustiga o'ng tugma -> "Open with Live Server".
4. Admin: `admin.html` ga o'ting yoki katalogdagi "Admin panel" havolasini bosing.

Eslatma: Live Server (http://127.0.0.1:5500) manzilini Supabase'da ruxsat etilgan URL sifatida qo'shish kerak bo'lishi mumkin: Authentication -> URL Configuration -> Site URL / Redirect URLs.

## 3. Joylash
Netlify Drop (app.netlify.com/drop) ga papkani tashlang yoki GitHub Pages ishlating. Domen: Promakod365.uz.

## Keyingi ishlar
- Bannerlar hozircha statik (HTML ichida). Keyin Supabase `banners` jadvaliga ko'chirish mumkin.
- Blog, Daromad, AI Yordamchi bo'limlari hali tayyor emas.
- Ijtimoiy tarmoq havolalarini o'zingiznikiga almashtiring.
