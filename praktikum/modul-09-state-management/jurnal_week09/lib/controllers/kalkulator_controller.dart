import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/perhitungan_model.dart';

class KalkulatorController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final angkaPertamaController = TextEditingController();
  final angkaKeduaController = TextEditingController();

  // Reactive list untuk menyimpan riwayat perhitungan tanpa setState()
  final RxList<PerhitunganModel> riwayat = <PerhitunganModel>[].obs;

  void hitung(String operasi) {
    // Validasi TextFormField kosong / bukan angka
    if (!formKey.currentState!.validate()) return;

    final double angka1 = double.parse(angkaPertamaController.text.trim());
    final double angka2 = double.parse(angkaKeduaController.text.trim());

    // Validasi pencegahan pembagian dengan nol
    if (operasi == '÷' && angka2 == 0) {
      Get.snackbar(
        'Gagal',
        'Tidak dapat melakukan pembagian dengan nol',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        margin: const EdgeInsets.all(12),
      );
      return;
    }

    double hasil = 0;
    switch (operasi) {
      case '+':
        hasil = angka1 + angka2;
        break;
      case '-':
        hasil = angka1 - angka2;
        break;
      case '×':
        hasil = angka1 * angka2;
        break;
      case '÷':
        hasil = angka1 / angka2;
        break;
    }

    // Simpan ke dalam RxList riwayat
    riwayat.add(
      PerhitunganModel(
        angkaPertama: angka1,
        angkaKedua: angka2,
        simbolOperasi: operasi,
        hasil: hasil,
      ),
    );

    Get.snackbar(
      'Berhasil',
      'Perhitungan berhasil dilakukan',
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.green,
      colorText: Colors.white,
      margin: const EdgeInsets.all(12),
    );
  }

  void hapusSatuRiwayat(int index) {
    riwayat.removeAt(index);
    Get.snackbar(
      'Berhasil',
      'Riwayat berhasil dihapus',
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.blue.withValues(alpha: 0.85),
      colorText: Colors.white,
      margin: const EdgeInsets.all(12),
    );
  }

  void hapusSemuaRiwayat() {
    if (riwayat.isEmpty) return;
    riwayat.clear();
    Get.snackbar(
      'Berhasil',
      'Seluruh riwayat berhasil dihapus',
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.blue.withValues(alpha: 0.85),
      colorText: Colors.white,
      margin: const EdgeInsets.all(12),
    );
  }

  @override
  void onClose() {
    angkaPertamaController.dispose();
    angkaKeduaController.dispose();
    super.onClose();
  }
}