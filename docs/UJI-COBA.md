# Skenario Pengujian — Laundry Kiloan

| No. | Skenario | Langkah | Hasil yang diharapkan |
|---|---|---|---|
| 1 | Login admin benar | Masuk sebagai admin | Dialihkan ke dashboard admin |
| 2 | Login salah | Masukkan password salah | Pesan gagal, tidak membuat session |
| 3 | Hak akses admin | Pelanggan membuka /admin/layanan.php | Ditolak dengan HTTP 403 |
| 4 | Tambah layanan | Isi nama, harga/kg, durasi | Layanan tersimpan dan tampil di tabel |
| 5 | Ubah dan hapus layanan | Edit lalu hapus layanan uji | Data berubah lalu terhapus |
| 6 | Hitung total server | Pilih layanan Rp9.000/kg dan berat 2,5 kg | Total tersimpan Rp22.500, bukan dari nilai form |
| 7 | Update status | Admin ubah diterima menjadi dicuci/selesai/diambil | Status baru tampil di daftar |
| 8 | Privasi pelanggan | Login sebagai pelanggan | Hanya transaksi dengan id_user session yang tampil |
| 9 | Laporan bulanan | Pilih bulan tertentu | Total pendapatan status diambil sesuai bulan |
| 10 | Pencarian dan pagination | Cari nama pelanggan dan pindah halaman | Hasil cocok; kata kunci tetap terbawa |
| 11 | SQL injection | Isi username dengan payload SQL | Login tetap gagal; query memakai prepared statement |
| 12 | XSS | Simpan nama layanan dengan tag script | Saat ditampilkan, tag di-escape sebagai teks |

## Catatan validasi
- Uji dengan database lokal sebelum hosting.
- Pastikan akun demo segera diganti password-nya.
- Tes CSRF: kirim POST tanpa token yang valid; server harus menolak.
- Tes relasi: layanan/pelanggan yang sudah dipakai transaksi tidak dapat dihapus karena foreign key RESTRICT.
