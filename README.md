# FS EVENT GENERATOR
**Tagline: "Dari ide event sampai laporan ROAS — satu aplikasi."**

Stack: HTML/JS statis (tanpa build) + Supabase (Auth + Postgres cloud) + GitHub Pages. Gratis.

## Langkah deploy

### 1. Supabase (database online)
1. Daftar di https://supabase.com → **New project** (catat password DB, pilih region Singapore).
2. **SQL Editor → New query** → tempel isi `supabase/schema.sql` → **Run**.
3. **Project Settings → API**: salin **Project URL** dan **anon public key**.
4. (Disarankan) **Authentication → Providers → Email**: matikan "Confirm email" jika ingin user langsung bisa masuk.

### 2. Isi konfigurasi
Edit `config.js`, ganti `SB_URL` dan `SB_KEY` dengan nilai dari langkah 1.3.

### 3. GitHub
1. Buat repo baru di github.com (mis. `fs-event-generator`, Public).
2. Upload semua isi folder ini (drag & drop di halaman repo → Commit), atau:
   ```
   git init && git add . && git commit -m "init"
   git branch -M main
   git remote add origin https://github.com/USERNAME/fs-event-generator.git
   git push -u origin main
   ```
3. **Settings → Pages → Source: Deploy from a branch → main / (root) → Save**.
4. Tunggu ±1 menit; alamat: `https://USERNAME.github.io/fs-event-generator/`.

### 4. Supabase: izinkan domain
**Authentication → URL Configuration → Site URL** = alamat GitHub Pages di atas.

### 5. Jadikan diri Anda Admin
Buka aplikasi → **Daftar** → lalu di SQL Editor jalankan:
```
update profiles set role='admin' where id=(select id from auth.users where email='EMAIL_ANDA');
```
Muat ulang aplikasi: tab Profil kini menampilkan panel Admin (pengguna, store, ringkasan).

### 6. Pasang di HP (aplikasi)
- Android Chrome: menu ⋮ → **Install app / Add to Home screen**.
- iPhone Safari: Share → **Add to Home Screen**.
Ikon logo (kalender + bintang) dan nama "FS Event" otomatis muncul.

## Cara pakai singkat
Event baru → di kartu event tekan **Proposal** (wizard bertahap: Lanjut/Kembali) → **Memo** (terisi otomatis dari proposal) → setelah event jalan isi **Actual** untuk lihat ROAS/CR target vs aktual → **PDF** untuk cetak/simpan.
