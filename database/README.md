# Snapshot database SmartStop

File: [`db_smartstop_recovery.sql`](db_smartstop_recovery.sql).

Snapshot diperbarui dari ekspor tanggal **5 Desember 2026**. Nama file sengaja tidak menggunakan nomor salinan seperti `(3)`.

## Isi snapshot publik

- Struktur tabel, indeks, foreign key, stored procedure dan trigger dari dump terbaru.
- Data operasional halte, rute, urutan halte, jadwal, hari layanan, kendaraan, tarif dan catatan migrasi.
- ID dan peran akun dipertahankan untuk relasi data operasional, tetapi nama/email diganti dengan identitas contoh, nomor telepon dihapus, dan hash password diganti dengan password acak yang tidak dibagikan.
- Sesi autentikasi, OTP, kode pendamping, laporan pengguna, notifikasi, perjalanan, pesanan, tiket, pembayaran dan dokumen pendidikan tidak disertakan datanya. Struktur tabelnya tetap tersedia.

Snapshot ini merupakan data awal untuk instalasi/demo, bukan cadangan lengkap transaksi atau akun pribadi. Jangan menambahkan dump asli berisi data pribadi ke repository public.

## Impor untuk instalasi baru

Ekspor sumber memakai **MySQL 8.4**. Gunakan server MySQL yang kompatibel. Dump memuat trigger dan routine; akun pengimpor harus mempunyai izin yang diperlukan. Beberapa routine/trigger menyertakan `DEFINER=root@localhost`; instalasi dengan akun berbeda perlu menyesuaikan definer bersama pengelola database.

1. Buat database **baru dan kosong**, misalnya melalui tab SQL phpMyAdmin:

   ```sql
   CREATE DATABASE db_smartstop_recovery
   CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   ```

2. Pilih database tersebut, buka tab **Import**, pilih `database/db_smartstop_recovery.sql`, lalu jalankan impor. Jangan menempelkan perintah `SOURCE` ke tab SQL phpMyAdmin.
3. Sesuaikan `DB_DATABASE`, `DB_USERNAME` dan `DB_PASSWORD` pada `.env` lokal.
4. Dari folder proyek, jalankan:

   ```bash
   php artisan config:clear
   php artisan migrate:status
   php artisan migrate
   ```

5. Isi `ADMIN_NAME`, `ADMIN_EMAIL`, dan `ADMIN_PASSWORD` pada `.env` lokal. Gunakan email admin sendiri, bukan email akun contoh. Buat akun admin:

   ```bash
   php artisan smartstop:create-admin
   ```

6. Untuk mencoba dashboard supir/penumpang, buat akun melalui alur aplikasi. Akun contoh pada dump tidak mempunyai password login yang dibagikan. Pengajuan kartu pendidikan perlu dilakukan ulang dengan dokumen uji sendiri.

Jangan menimpa database operasional yang sudah berisi data. Jika nama database di atas sudah digunakan, pilih nama baru dan sesuaikan `.env`. Mengimpor ulang ke database yang sudah terisi dapat menyebabkan error tabel/procedure sudah ada.

## Pembaruan snapshot

Periksa data pribadi, hash password, sesi, OTP, token pembayaran dan dokumen sebelum menerbitkan dump berikutnya. Salinan lengkap database disimpan privat di luar repository; `.env` juga tidak dimasukkan ke Git.
