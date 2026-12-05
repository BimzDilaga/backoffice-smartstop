# SmartStop — Backoffice MK3

SmartStop adalah aplikasi pengelolaan layanan bus koridor Purwokerto–Purbalingga–Bukateja. Aplikasi menyediakan website penumpang, panel admin, dan dashboard supir untuk mengelola akun, halte, rute, jadwal, tiket, pembayaran, perjalanan, serta laporan pengguna.

Repository kelompok: **[BimzDilaga/backoffice-smartstop](https://github.com/BimzDilaga/backoffice-smartstop)**.

## Anggota kelompok dan pembagian peran

| No. absen | Nama lengkap | Peran |
| --- | --- | --- |
| 08 | Bima Arya Dilaga | Frontend & Referensi Desain UI/UX |
| 21 | Ogi Revianto | Hustler |
| 24 | Prawira Ichsan Bagus Badrika | UI/UX |
| 28 | Razzan Yafi Muhammad | Backend |
| 31 | Syauqi Aqshal Hibrizi | Fullstack / Project Manager |

Frontend menangani tampilan dan interaksi pengguna; UI/UX merancang alur dan desain; backend menangani API, database, autentikasi, dan transaksi; fullstack/project manager mengoordinasikan pengembangan dan integrasi; hustler menangani kebutuhan produk dan materi presentasi.

Selain mengerjakan frontend, Bima Arya Dilaga menyediakan referensi halaman dan desain sebagai acuan bagi tim UI/UX.

## Teknologi

- Laravel 12, PHP 8.2+, dan Blade.
- MySQL sebagai database operasional.
- CSS dan JavaScript native; Vite untuk membangun aset.
- SMTP untuk email OTP; Midtrans untuk pembayaran online.

Website dijalankan melalui server Laravel. Port Vite hanya melayani aset pengembangan.

## Fitur dan alur penggunaan

- **Penumpang umum:** daftar → verifikasi email OTP → masuk → pilih rute, halte asal/tujuan, tanggal dan jadwal → pesan tiket → pembayaran → struk dan riwayat tiket.
- **Pelajar/mahasiswa:** unggah kartu pendidikan, verifikasi email, dan menunggu persetujuan manual admin sebelum mendapat akses sebagai akun pendidikan.
- **Admin:** kelola akun, verifikasi email manual dengan alasan, tinjau dokumen pendidikan, serta kelola halte, rute, kendaraan, jadwal, tarif, informasi, masukan dan riwayat pembelian.
- **Supir:** melihat penugasan bus/rute, memeriksa tiket, mengonfirmasi naik/pembayaran tunai, dan melaporkan posisi halte. Laporan tiba menyelesaikan tiket sesuai tujuan dan memperbarui jumlah penumpang.
- **Pembatalan:** admin dapat membatalkan tiket yang belum digunakan sambil menyimpan riwayat transaksi. Pembatalan tiket lunas tidak otomatis mengembalikan uang; pengembalian memerlukan tindak lanjut operator.

## Instalasi dan menjalankan aplikasi

### 1. Persyaratan

PHP 8.2+, Composer 2, MySQL, serta Node.js 20.19+ atau 22.12+ sesuai kebutuhan Vite pada lockfile. Aktifkan ekstensi PHP Laravel, termasuk `pdo_mysql`, `pdo_sqlite` (untuk pengujian), `mbstring`, `openssl`, `fileinfo`, dan `zip`.

### 2. Clone dan persiapan proyek

```bash
git clone https://github.com/BimzDilaga/backoffice-smartstop.git
cd backoffice-smartstop
php scripts/setup-laravel.php
composer install
npm ci
npm run build
```

Script setup membuat direktori runtime dan `.env` dari `.env.example` jika belum ada, lalu melengkapi `APP_KEY` dan `OTP_SECRET` yang kosong. Konfigurasi yang sudah terisi dipertahankan. Script tidak menjalankan migrasi, seed, atau koneksi database.

### 3. Konfigurasi database

Untuk memakai struktur dan data operasional dari snapshot terbaru, ikuti [panduan impor database](database/README.md) dan gunakan file [`database/db_smartstop_recovery.sql`](database/db_smartstop_recovery.sql). Snapshot publik memakai identitas contoh dan tidak menyertakan transaksi maupun dokumen pribadi. Pilih salah satu cara: impor snapshot ke database kosong, atau buat struktur baru melalui migrasi seperti langkah berikut.

Buat database kosong melalui MySQL/phpMyAdmin:

```sql
CREATE DATABASE IF NOT EXISTS db_smartstop
CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

Sesuaikan `.env` lokal dengan instalasi masing-masing:

```dotenv
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=db_smartstop
DB_USERNAME=root
DB_PASSWORD=
SMARTSTOP_DATA_MODE=live
```

Gunakan kredensial MySQL milik instalasi sendiri. Pada database baru, buat tabel dengan:

```bash
php artisan config:clear
php artisan migrate
```

Jika menggunakan database lama, cadangkan dan periksa status migrasi terlebih dahulu. Jangan menjalankan `migrate:fresh` pada database yang datanya ingin dipertahankan. Migrasi membuat struktur tabel; data operasional perlu diisi agar pilihan pemesanan tersedia.

### 4. Akun admin dan data operasional

Isi `ADMIN_NAME`, `ADMIN_EMAIL`, dan `ADMIN_PASSWORD` pada `.env` lokal. Password admin minimal 12 karakter. Jalankan:

```bash
php artisan smartstop:create-admin
```

Masuk melalui `/admin/masuk`, kemudian siapkan tarif, halte, rute beserta urutannya, kendaraan, akun supir, dan jadwal aktif melalui panel admin. Tidak ada password admin pribadi yang dibagikan di repository.

### 5. Email OTP dan pembayaran

- **Email:** isi `MAIL_USERNAME`, `MAIL_PASSWORD`, dan `MAIL_FROM_ADDRESS` menggunakan akun pengirim yang valid. Untuk Gmail gunakan `MAIL_HOST=smtp.gmail.com`, `MAIL_PORT=587`, `MAIL_SCHEME=smtp`, dan App Password pada `MAIL_PASSWORD`. Tetapkan `OTP_MODE=email`.
- **OTP:** kode berlaku 5 menit; permintaan ulang tersedia setelah jeda 60 detik. Jika `OTP_SECRET` kosong, aplikasi menggunakan kunci khusus yang diturunkan dari `APP_KEY`. Pertahankan kunci aplikasi yang sudah digunakan untuk dokumen terenkripsi.
- **Midtrans:** isi `MIDTRANS_SERVER_KEY` dan `MIDTRANS_CLIENT_KEY` dari akun sandbox, dengan `MIDTRANS_IS_PRODUCTION=false` untuk pengujian. Konfigurasi endpoint notifikasi dan integrasi mengikuti [panduan API](docs/FRONTEND_API.md). Status lunas diverifikasi oleh server.
- Setiap anggota memakai `.env` lokal sendiri. Kredensial database, SMTP, dan Midtrans tidak ikut didapat melalui Git.

Setelah mengganti konfigurasi, jalankan `php artisan config:clear` dan mulai ulang server Laravel yang sedang berjalan.

### 6. Menjalankan website

```bash
php artisan serve --host=127.0.0.1 --port=8000
```

Buka **http://127.0.0.1:8000**. Saat mengedit CSS/JS, jalankan `npm run dev` di terminal kedua dan tetap buka port Laravel 8000. Untuk demo tanpa Vite aktif, hentikan Vite lalu jalankan `npm run build`. Build membersihkan penanda `public/hot` agar Laravel memakai aset hasil build.

File `.env.local` lama yang hanya memuat variabel `VITE_` diarsipkan oleh script setup sebagai `.env.react-legacy` agar tidak menimpa `.env` Laravel. File dengan konfigurasi lain perlu diperiksa pemiliknya.

## Alamat halaman

| Alamat | Fungsi |
| --- | --- |
| `/` atau `/jadwal` | Beranda, rencana rute dan progres bus |
| `/peta-halte` | Halte, posisi bus dan lanjut pemesanan |
| `/koridor`, `/infrastruktur` | Katalog koridor dan fasilitas |
| `/tiket`, `/pembayaran`, `/struk` | Pemesanan, pembayaran, struk dan riwayat tiket |
| `/masuk`, `/daftar`, `/verifikasi-email` | Login penumpang, registrasi dan OTP |
| `/profil`, `/verifikasi-pendidikan`, `/inbox` | Profil, pengajuan pendidikan dan notifikasi |
| `/lapor` | Masukan dan tanggapan |
| `/admin/masuk`, `/admin` | Login dan dashboard admin |
| `/supir/masuk`, `/supir` | Login dan dashboard supir |

Akses admin dan supir membutuhkan akun dengan peran yang sesuai. Status pelajar tidak memberikan akses admin.

## Mode demo dan data privat

Konfigurasi awal `SMARTSTOP_DATA_MODE=live` membaca data MySQL. Pilihan rute/jadwal berasal dari data aktif; data kosong atau gagal tidak otomatis diganti data contoh. Pemesanan memakai jadwal dan tanggal tertentu.

Untuk pratinjau sebagian desain tanpa database, gunakan `SMARTSTOP_DATA_MODE=demo`. Posisi bus, penumpang dan ETA contoh ditandai sebagai simulasi. Autentikasi, dokumen, inbox, laporan dan dashboard supir tetap membutuhkan database.

Pratinjau panel admin tersedia pada `/demo/admin` jika `SMARTSTOP_DEMO_ADMIN=true` pada lingkungan local/testing. Perubahan hanya berada di memori halaman dan tidak membuka akses API admin. Pratinjau ditolak pada production.

Dokumen pendidikan disimpan secara privat dan hanya dapat ditinjau melalui akses admin. Jika memindahkan instalasi, database dan dokumen privat dipindahkan terpisah melalui media terbatas. Gunakan `APP_KEY` instalasi asal untuk membaca dokumen lama yang terenkripsi.

## Struktur proyek dan pengujian

| Direktori | Isi |
| --- | --- |
| `app/Http/Controllers/Web`, `resources/views` | Controller halaman dan template Blade |
| `app/Http/Controllers/Api`, `routes/api.php` | API dan proses backend |
| `resources/js`, `resources/css`, `public/images` | Interaksi, gaya dan aset publik |
| `database/migrations`, `database/seeders` | Struktur database dan seeder |
| `tests` | Pengujian backend dan frontend |
| `docs/FRONTEND_API.md` | Dokumentasi integrasi API |

```bash
php artisan test
npm test
npm run build
```

PHPUnit menggunakan SQLite `:memory:` dan sesi `array` agar pengujian tidak mengosongkan database MySQL operasional.

## Kolaborasi GitHub

Setiap anggota berkontribusi menggunakan akun GitHub masing-masing dan pesan commit yang menjelaskan pekerjaan sebenarnya. Contoh: `docs: jelaskan kebutuhan pengguna SmartStop`, `docs: tambahkan panduan desain UI`, atau `fix: perbaiki validasi jadwal`.

Gunakan branch masing-masing, pull pembaruan sebelum bekerja, lalu gabungkan perubahan melalui review. Identitas Git harus sesuai akun pemilik kontribusi.

File `.env`, `vendor`, `node_modules`, hasil build, database SQLite lokal, dokumen unggahan privat dan cache lokal diabaikan oleh Git. `.env.example`, `composer.lock` dan `package-lock.json` disertakan agar instalasi dapat diulang.

## Pengumpulan Backoffice MK3

- Tautan repository tercantum pada bagian awal README; repository dapat diakses publik.
- Nama repository untuk pengumpulan mengikuti format `backoffice-smartstop`.
- Sertakan tautan repository yang sudah sesuai nama pengumpulan dan video demo pada folder pengumpulan Google Drive.
- Periksa bahwa seluruh lima anggota memiliki commit dari akun GitHub masing-masing sebelum pengumpulan.
