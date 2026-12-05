# Sistem Informasi Manajemen Parkir (CodeIgniter 3)

Paket aplikasi CI3 untuk tugas Pertemuan 11. Database ada di `database.sql`. Kapasitas diatur 10 kendaraan; durasi memakai pembulatan ke atas dan tarif transaksi disimpan sebagai snapshot.

## Setup di Laragon

1. Pastikan PHP dan MySQL aktif dari Laragon. Folder `system/` CodeIgniter 3.1.13 dan file aplikasi (`application/`, `index.php`) sudah disiapkan di root proyek ini.
2. Buka phpMyAdmin, pilih tab **Import**, pilih `database.sql`, lalu klik **Import**. Script membuat database `sistem_parkir`; perhatian: tabel dengan nama sama akan dihapus/dibuat ulang.
3. Atur kredensial MySQL dalam `application/config/database.php` (default Laragon biasanya username `root`, password kosong). Sesuaikan `base_url` di `application/config/config.php` menjadi `http://localhost/sistem_parkir/`.
4. Buka `http://localhost/sistem_parkir/`. Login admin: `admin` / `password`. Login demo petugas: `petugas` / `password`.
5. Tambahkan petugas melalui menu Pengguna. Gunakan Master Kendaraan untuk mengubah tarif/jenis. Menu Laporan mendukung filter tanggal dan CSV.

Jika database sudah pernah dibuat sebelum akun demo ditambahkan, jalankan query di `demo_petugas.sql` lewat phpMyAdmin (tab **SQL**). Jangan impor ulang `database.sql` untuk menghindari penghapusan data.

## ERD / Relasi

```text
users 1---* parking_transactions *---1 vehicle_types
users 1---* parking_transactions (entry_user_id, exit_user_id)
parking_transactions 1---0..1 payments *---1 users (cashier_id)
users 1---* activity_logs
users 1---* login_logs
parking_settings: satu baris konfigurasi kapasitas
```

`parking_transactions` menyimpan salinan nama dan tarif saat masuk agar perubahan tarif berikutnya tidak mengubah transaksi lama. Status `parked` menandai kendaraan aktif; kunci transaksi mencegah dua kendaraan dengan plat sama masuk bersamaan.

## Skenario pengujian manual (20)

| # | Skenario | Hasil yang diharapkan |
|---|---|---|
|1|Login admin valid|Dashboard terbuka, login tercatat|
|2|Login password salah|Ditolak, login_failed tercatat|
|3|Petugas membuka URL admin|HTTP ditolak/redirect|
|4|Logout|Session dihapus, logout tercatat|
|5|Admin membuat petugas|Akun aktif tersimpan dengan hash|
|6|Input username duplikat|Ditolak validasi|
|7|Admin menonaktifkan petugas|Akun tidak bisa login|
|8|Admin tambah/ubah jenis|Data tersimpan tervalidasi|
|9|Nonaktifkan jenis kendaraan|Tidak tersedia untuk kendaraan masuk|
|10|Masukkan plat kosong/tidak valid|Ditolak validasi|
|11|Kendaraan masuk dengan jenis aktif|Waktu masuk otomatis dan snapshot tarif tersimpan|
|12|Plat yang sama masuk saat masih aktif|Ditolak transaksi ganda|
|13|Kendaraan masuk saat 10 slot penuh|Ditolak kapasitas|
|14|Hitung durasi kurang dari 1 jam|Minimum 1 jam|
|15|Hitung durasi lintas tengah malam|Jam dibulatkan ke atas dengan benar|
|16|Pembayaran kurang dari tagihan|Kendaraan tetap aktif, pembayaran ditolak|
|17|Pembayaran cukup/lebih|Transaksi lunas, kembalian benar, bukti tampil|
|18|Proses transaksi yang sudah lunas|Ditolak, tidak ada pembayaran kedua|
|19|Ubah tarif lalu cek transaksi lama|Biaya transaksi lama memakai snapshot|
|20|Filter riwayat/laporan dan unduh CSV|Hasil sesuai rentang tanggal dan file dapat dibuka|
|21|Kendaraan masuk/keluar|Activity log mencatat kedua aksi|
|22|Laporan bulanan/rekap jenis|Total transaksi dan pendapatan sesuai data|

Kolom **hasil aktual/status** diisi saat uji langsung di lingkungan kampus.
