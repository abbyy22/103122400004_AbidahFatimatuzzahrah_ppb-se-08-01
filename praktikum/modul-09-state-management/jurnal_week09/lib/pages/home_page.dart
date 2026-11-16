import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/kalkulator_controller.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  // Dependency Injection: mendaftarkan controller
  final KalkulatorController controller = Get.put(KalkulatorController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kalkulator'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Form Input Angka Pertama & Angka Kedua
            Form(
              key: controller.formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: controller.angkaPertamaController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                      signed: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Angka Pertama',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Angka pertama wajib diisi';
                      }
                      if (double.tryParse(value.trim()) == null) {
                        return 'Masukkan angka yang valid';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: controller.angkaKeduaController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                      signed: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Angka Kedua',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Angka kedua wajib diisi';
                      }
                      if (double.tryParse(value.trim()) == null) {
                        return 'Masukkan angka yang valid';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Baris 4 Tombol Operasi (+, -, ×, ÷)
            Row(
              children: [
                _buildOperatorButton('+'),
                const SizedBox(width: 8),
                _buildOperatorButton('-'),
                const SizedBox(width: 8),
                _buildOperatorButton('×'),
                const SizedBox(width: 8),
                _buildOperatorButton('÷'),
              ],
            ),
            const SizedBox(height: 20),

            // Header Riwayat Perhitungan & Tombol Hapus Semua
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Riwayat Perhitungan',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  onPressed: controller.hapusSemuaRiwayat,
                  icon: const Icon(Icons.delete_sweep),
                  tooltip: 'Hapus seluruh riwayat',
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Daftar Riwayat Reaktif menggunakan Obx()
            Expanded(
              child: Obx(() {
                if (controller.riwayat.isEmpty) {
                  return const Center(
                    child: Text(
                      'Belum ada data',
                      style: TextStyle(color: Colors.black54),
                    ),
                  );
                }

                return ListView.separated(
                  itemCount: controller.riwayat.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final item = controller.riwayat[index];
                    return InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () {
                        // Navigasi ke halaman Detail menggunakan Get.to()
                        Get.to(() => DetailPage(index: index));
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              item.formatRiwayat,
                              style: const TextStyle(fontSize: 15),
                            ),
                            IconButton(
                              onPressed: () =>
                                  controller.hapusSatuRiwayat(index),
                              icon: const Icon(
                                Icons.delete,
                                color: Colors.black87,
                              ),
                              tooltip: 'Hapus riwayat ini',
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOperatorButton(String simbol) {
    return Expanded(
      child: ElevatedButton(
        onPressed: () => controller.hitung(simbol),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.grey.shade100,
          foregroundColor: Colors.blueGrey.shade700,
          elevation: 1,
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(vertical: 12),
        ),
        child: Text(
          simbol,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}