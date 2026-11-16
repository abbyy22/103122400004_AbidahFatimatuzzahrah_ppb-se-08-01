import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/penjumlahan.dart';

class PenjumlahanController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final angka1Controller = TextEditingController();
  final angka2Controller = TextEditingController();

  // Reactive state menggunakan .obs dan Rxn
  final jumlahPerhitungan = 0.obs;
  final dataPenjumlahan = Rxn<Penjumlahan>();

  // Helper agar bilangan bulat tampil tanpa ".0" (misal: 3.0 -> "3")
  String formatAngka(double nilai) {
    if (nilai == nilai.toInt()) {
      return nilai.toInt().toString();
    }
    return nilai.toString();
  }

  void hitungPenjumlahan() {
    if (formKey.currentState!.validate()) {
      final double a1 =
          double.parse(angka1Controller.text.trim().replaceAll(',', '.'));
      final double a2 =
          double.parse(angka2Controller.text.trim().replaceAll(',', '.'));
      final double total = a1 + a2;

      // Memperbarui data model dan counter secara reaktif
      dataPenjumlahan.value = Penjumlahan(
        angka1: a1,
        angka2: a2,
        hasil: total,
      );
      jumlahPerhitungan.value++;

      // Menampilkan notifikasi keberhasilan dengan Get.snackbar()
      Get.snackbar(
        'Berhasil',
        'Proses penjumlahan berhasil dilakukan (${formatAngka(a1)} + ${formatAngka(a2)} = ${formatAngka(total)})',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.shade100,
        colorText: Colors.green.shade900,
        margin: const EdgeInsets.all(16),
        borderRadius: 8,
        duration: const Duration(seconds: 3),
      );
    }
  }

  @override
  void onClose() {
    angka1Controller.dispose();
    angka2Controller.dispose();
    super.onClose();
  }
}