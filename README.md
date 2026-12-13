# Sistem Informasi Laundry Kiloan

Aplikasi proyek akhir Pemrograman Web — Soal 2.

## Teknologi
- PHP Native (prosedural), MySQL/MariaDB, mysqli
- Bootstrap 5
- Session login dengan level admin dan pelanggan

## Fitur
- Login/logout dan proteksi hak akses
- CRUD layanan laundry
- Pencatatan transaksi; total dihitung di server dari tarif database
- Update status: diterima, dicuci, selesai, diambil
- Pelanggan hanya melihat transaksi miliknya
- Laporan pendapatan bulanan, pencarian nama pelanggan, pagination

## Instalasi lokal
1. Salin folder proyek ke folder htdocs/laundry (XAMPP).
2. Buat database dengan mengimpor database/laundry.sql melalui phpMyAdmin atau MySQL CLI.
3. Sesuaikan kredensial pada config/koneksi.php.
4. Buka http://localhost/laundry/.
5. Login dengan akun demo di bawah, lalu segera ganti password untuk penggunaan nyata.

## Akun demo
- Admin: admin / password
- Pelanggan: pelanggan / password

Akun demo dibuat oleh seed SQL menggunakan hash bcrypt dari password contoh. Jangan gunakan kredensial demo di server publik.

## Struktur
- config/ konfigurasi dan koneksi
- includes/ autentikasi, helper, header/footer
- admin/ dashboard, layanan, transaksi, laporan
- pelanggan/ riwayat dan pelacakan transaksi
- database/ skema dan data awal

## Keamanan & catatan deployment
Prepared statements untuk query berparameter, output HTML di-escape dengan htmlspecialchars, validasi server-side, penghapusan via POST + token CSRF, password password_hash/password_verify. Untuk hosting, aktifkan HTTPS, set display_errors=Off, dan gunakan akun database khusus dengan hak minimum (bukan root).
