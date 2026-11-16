import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/penjumlahan_controller.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  // Dependency Injection menggunakan Get.put()
  final PenjumlahanController controller = Get.put(PenjumlahanController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kalkulator Penjumlahan'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: controller.formKey,
          child: Column(
            children: [
              TextFormField(
                controller: controller.angka1Controller,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Masukkan Angka Pertama',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Angka pertama tidak boleh kosong';
                  }
                  if (double.tryParse(value.trim().replaceAll(',', '.')) ==
                      null) {
                    return 'Masukkan angka yang valid';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: controller.angka2Controller,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Masukkan Angka Kedua',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Angka kedua tidak boleh kosong';
                  }
                  if (double.tryParse(value.trim().replaceAll(',', '.')) ==
                      null) {
                    return 'Masukkan angka yang valid';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: controller.hitungPenjumlahan,
                  child: const Text('Jumlahkan'),
                ),
              ),
              const SizedBox(height: 24),
              // Menampilkan jumlah perhitungan secara reaktif dengan Obx()
              Obx(
                () => Text(
                  'Jumlah Perhitungan: ${controller.jumlahPerhitungan.value}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 12),
              // Teks hasil penjumlahan yang dapat ditekan menuju halaman Detail
              Obx(() {
                final data = controller.dataPenjumlahan.value;
                final bool adaData = data != null;

                return GestureDetector(
                  onTap: () => Get.to(() => DetailPage()),
                  child: Text(
                    adaData
                        ? 'Hasil: ${controller.formatAngka(data.hasil)} (Tekan untuk detail)'
                        : 'Belum ada data',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: adaData ? Colors.blue : Colors.grey.shade700,
                      decoration: TextDecoration.underline,
                      decorationColor:
                          adaData ? Colors.blue : Colors.grey.shade700,
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}