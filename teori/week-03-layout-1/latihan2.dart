class Kendaraan {
  String nama;
  int kecepatan;

  Kendaraan(this.nama, this.kecepatan);
  
  void bergerak() {
    print('$nama bergerak dengan kecepatan $kecepatan km/jam');
  }
}

abstract class BisaDiservis {
  void servis();
}

mixin GPS {
  void tampilkanLokasi() {
    print('Menampilkan lokasi kendaraan');
  }
}

extension FormatKecepatan on int {
  String get kmPerJam => '$this km/jam';
}

class Mobil extends Kendaraan with GPS implements BisaDiservis {
  String nomorPolisi;
  String? namaPemilik;
  int? tahunProduksi;
  late String nomorMesin;

  Mobil({
    required String nama,
    required String nomorPolisi,
    this.namaPemilik,
    this.tahunProduksi,
    int kecepatan = 0,
  }) : nomorPolisi = nomorPolisi, super(nama, kecepatan);

  void tampilkanInfo() {
    print('Nama Mobil: $nama');
    print('Nomor Polisi: $nomorPolisi');
    print('Nama Pemilik: ${namaPemilik ?? 'Tidak diketahui'}');
    print('Tahun Produksi: ${tahunProduksi ?? 'Tidak diketahui'}');
    print('Kecepatan: ${kecepatan.kmPerJam}');
  }

  void registrasiMesin (String nomor){
    nomorMesin = nomor;
    print('Nomor mesin $nomorMesin telah diregistrasi');
  }

  @override
  void servis() {
    print('Mobil $nama sedang diservis');
  }

  void daftarKendaraan({
    required String nama,
    required String nomorPolisi,
    String? pemilik,
    String warna = 'Hitam',
    int kecepatan = 0
  }) {
    print('Pendaftaran Kendaraan berhasil: $nama ($nomorPolisi)');
  }
}

void tampilkanMobilPositional(String nama, int kecepatan){
  print('Mobil: $nama, Kecepatan: $kecepatan km/jam');
}

void tampilkanMobilOptional(String nama, [String? warna]) {
  print('Mobil: $nama, Warna: ${warna ?? "Standar"}');
}

void dataMobilNamed({required String nama, String warna = 'Hitam'}) {
  print('Data Mobil: $nama, Warna: $warna');
}

void main() {
  // Demo Penggunaan Extension
  int speed = 80;
  print('Penggunaan Extension: ${speed.kmPerJam}'); // Output: 80 km/jam

  print('\n----------------------------------------\n');

  // Membuat Instance Mobil
  Mobil mobil1 = Mobil(
    nama: 'Toyota Avanza',
    nomorPolisi: 'B 1234 CDG',
    namaPemilik: 'Budi',
    tahunProduksi: 2021,
    kecepatan: 80,
  );

  // Memanggil Method
  mobil1.tampilkanInfo();
  mobil1.bergerak();
  mobil1.tampilkanLokasi(); // dari Mixin GPS
  mobil1.servis();          // dari Interface BisaDiservis
  mobil1.registrasiMesin('ENG-987654321');

  print('\n----------------------------------------\n');

  // Demo Function Parameter Contoh dari Catatan Diagram
  tampilkanMobilPositional('Honda Civic', 100);
  tampilkanMobilOptional('Suzuki Swift');
  tampilkanMobilOptional('Suzuki Swift', 'Merah');
  dataMobilNamed(nama: 'Mitsubishi Pajero');
}