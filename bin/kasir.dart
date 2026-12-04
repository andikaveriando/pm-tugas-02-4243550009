import 'dart:io';

String formatRupiah(int angka) {
  return 'Rp${angka.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (match) => '.')}';
}

void main() {
  final Map<String, ({String nama, String kategori, int harga})> katalog = {
    'P01': (nama: 'Kopi Sidikalang 250 g', kategori: 'Kopi', harga: 45000),
    'P02': (nama: 'Kopi Gayo 250 g', kategori: 'Kopi', harga: 55000),
    'P03': (nama: 'Teh Kayu Aro 100 g', kategori: 'Teh', harga: 25000),
    'P04': (nama: 'Gula Aren 500 g', kategori: 'Pemanis', harga: 30000),
    'P05': (nama: 'Bolu Meranti', kategori: 'Makanan', harga: 80000),
  };

  print('==============================================');
  print('       KASIR TOKO OLEH-OLEH MEDAN');
  print('==============================================');
  print('KODE  NAMA PRODUK                 HARGA');
  print('----------------------------------------------');

  katalog.forEach((kode, produk) {
    print(
      '${kode.padRight(6)}'
      '${produk.nama.padRight(28)}'
      '${formatRupiah(produk.harga)}',
    );
  });

  print('----------------------------------------------');
  print('Contoh pesanan: P01x2, P03x1');
  stdout.write('Masukkan pesanan: ');

  final String input = stdin.readLineSync() ?? '';
  final List<String> daftarPesanan = input.split(',');

  final List<
    ({
      String kode,
      String nama,
      String kategori,
      int jumlah,
      int harga,
      int subtotal,
    })
  >
  detailPesanan = [];

  final List<String> pesananDitolak = [];

  for (final String pesanan in daftarPesanan) {
    final String item = pesanan.trim();
    final List<String> bagian = item.split('x');

    if (bagian.length != 2) {
      pesananDitolak.add('$item (format tidak valid)');
      continue;
    }

    final String kode = bagian[0].trim().toUpperCase();
    final int? jumlah = int.tryParse(bagian[1].trim());

    if (jumlah == null || jumlah <= 0) {
      pesananDitolak.add('$item (jumlah tidak valid)');
      continue;
    }

    final produk = katalog[kode];

    if (produk == null) {
      pesananDitolak.add('$item (kode tidak ditemukan)');
      continue;
    }

    detailPesanan.add((
      kode: kode,
      nama: produk.nama,
      kategori: produk.kategori,
      jumlah: jumlah,
      harga: produk.harga,
      subtotal: produk.harga * jumlah,
    ));
  }

  if (detailPesanan.isEmpty) {
    print('\nTidak ada pesanan valid.');
  } else {
    final List<int> daftarSubtotal = detailPesanan
        .map((item) => item.subtotal)
        .toList();

    final int total = daftarSubtotal.fold<int>(
      0,
      (nilai, subtotal) => nilai + subtotal,
    );

    final int diskon = total >= 100000 ? total ~/ 10 : 0;
    final int totalBayar = total - diskon;

    print('\n============== STRUK PEMBELIAN ==============');

    for (final item in detailPesanan) {
      print('${item.nama} (${item.kode})');
      print(
        '  ${item.jumlah} x ${formatRupiah(item.harga)}'
        ' = ${formatRupiah(item.subtotal)}',
      );
    }

    print('----------------------------------------------');
    print('Total       : ${formatRupiah(total)}');
    print('Diskon      : ${formatRupiah(diskon)}');
    print('Total Bayar : ${formatRupiah(totalBayar)}');

    final Set<String> kategoriDibeli = detailPesanan
        .map((item) => item.kategori)
        .toSet();

    print('Kategori dibeli: $kategoriDibeli');
    print('==============================================');
  }

  if (pesananDitolak.isNotEmpty) {
    print('\nPesanan yang ditolak:');
    for (final alasan in pesananDitolak) {
      print('- $alasan');
    }
  }
}
