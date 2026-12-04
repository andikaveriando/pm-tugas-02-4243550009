# Aplikasi Kasir Sederhana

## Identitas Mahasiswa
- NIM: 4243550009
- Nama: Andika Veriando Saragih
- Mata Kuliah: Pemrograman Mobile

## Deskripsi Proyek
Aplikasi Kasir Sederhana adalah program berbasis command-line yang dibuat menggunakan bahasa pemrograman Dart. Program ini digunakan untuk membantu proses transaksi penjualan dengan menampilkan daftar produk, menerima kode produk dan jumlah pembelian, menghitung subtotal, serta menghitung total pembayaran.

Program menyediakan lima produk, yaitu Kopi Sidikalang, Kopi Gayo, Teh Kayu Aro, Gula Aren, dan Bolu Meranti. Program juga menerapkan diskon sebesar 10% apabila total belanja mencapai Rp100.000 atau lebih.

Aplikasi menggunakan Map untuk menyimpan data produk, List untuk mencatat transaksi, Set untuk menampilkan kategori produk yang dibeli, serta Record untuk menyimpan informasi transaksi. Program dilengkapi validasi input agar kode produk yang tidak dikenal dan jumlah pembelian yang tidak valid dapat ditolak.

## Cara Menjalankan Program
1. Buka terminal pada folder proyek.
2. Jalankan perintah `dart analyze` untuk memeriksa kode.
3. Jalankan perintah `dart run bin/kasir.dart` untuk menjalankan aplikasi.
4. Masukkan kode produk dan jumlah pembelian sesuai petunjuk program.

## Bukti Screenshot

### Skenario 1: Pesanan Valid (P01x2, P03x1)
![Skenario Valid](skenario-valid.png)

### Skenario 2: Pesanan dengan Kode Salah (P01x2, P99x1, P03xabc)
![Skenario Salah](skenario-salah.png)

## Penjelasan Variabel dan Null Safety
Pada Dart, `var` menyimpan nilai yang boleh diubah setelah diinisialisasi, `final` menyimpan nilai yang hanya bisa diisi sekali saat program berjalan, sedangkan `const` menyimpan nilai tetap yang sudah diketahui saat kompilasi. Di `bin/kasir.dart`, variabel seperti `katalog` (baris 8), `input` (baris 37), dan `total` (baris 95) menggunakan `final` karena referensinya tidak diubah ulang setelah ditetapkan.

*Null safety* mencegah *crash* saat nilai kosong muncul dari input pengguna atau pencarian data. Pada baris 37, `stdin.readLineSync() ?? ''` mengembalikan `String?` yang bisa `null`, lalu operator `??` menggantinya menjadi string kosong agar tidak memicu error *null*. Pada baris 55, `int.tryParse(...)` mengembalikan `int?` sehingga teks seperti `abc` menghasilkan `null` dan ditolak pada pengecekan `jumlah == null` (baris 57) alih-alih membuat program *crash*. Selanjutnya, pencarian `katalog[kode]` pada baris 62 bernilai *nullable*, sehingga dicek lewat `produk == null` (baris 64) sebelum field `produk.nama` atau `produk.harga` diakses.

## Penggunaan AI
AI digunakan sebagai alat bantu untuk memahami logika program, mempelajari penggunaan struktur data Dart, dan membantu proses pemeriksaan kesalahan. Kode dan hasil program tetap diperiksa serta diuji kembali oleh mahasiswa.