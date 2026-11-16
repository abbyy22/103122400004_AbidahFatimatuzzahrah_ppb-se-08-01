class PerhitunganModel {
  final double angkaPertama;
  final double angkaKedua;
  final String simbolOperasi;
  final double hasil;

  PerhitunganModel({
    required this.angkaPertama,
    required this.angkaKedua,
    required this.simbolOperasi,
    required this.hasil,
  });

  // Format list riwayat: contoh "1.0 + 2.0 = 3.0"
  String get formatRiwayat => '$angkaPertama $simbolOperasi $angkaKedua = $hasil';

  // Nama jenis operasi untuk halaman Detail
  String get namaOperasi {
    switch (simbolOperasi) {
      case '+':
        return 'Penjumlahan (+)';
      case '-':
        return 'Pengurangan (-)';
      case '×':
        return 'Perkalian (×)';
      case '÷':
        return 'Pembagian (÷)';
      default:
        return simbolOperasi;
    }
  }

  // Keterangan lengkap untuk halaman Detail
  String get keterangan {
    switch (simbolOperasi) {
      case '+':
        return 'Hasil penjumlahan antara $angkaPertama dan $angkaKedua adalah $hasil';
      case '-':
        return 'Hasil pengurangan antara $angkaPertama dan $angkaKedua adalah $hasil';
      case '×':
        return 'Hasil perkalian antara $angkaPertama dan $angkaKedua adalah $hasil';
      case '÷':
        return 'Hasil pembagian antara $angkaPertama dan $angkaKedua adalah $hasil';
      default:
        return 'Hasil perhitungan adalah $hasil';
    }
  }
}