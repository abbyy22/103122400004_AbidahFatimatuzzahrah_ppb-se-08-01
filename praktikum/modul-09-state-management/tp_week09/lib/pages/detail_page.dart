import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/penjumlahan_controller.dart';

class DetailPage extends StatelessWidget {
  DetailPage({super.key});

  // Mengakses controller menggunakan Get.find()
  final PenjumlahanController controller = Get.find<PenjumlahanController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Penjumlahan'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Obx(() {
            final data = controller.dataPenjumlahan.value;

            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (data == null)
                  const Text(
                    'Belum ada data',
                    style: TextStyle(fontSize: 16),
                  )
                else
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade300),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Angka Pertama : ${controller.formatAngka(data.angka1)}',
                          style: const TextStyle(fontSize: 16),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Angka Kedua : ${controller.formatAngka(data.angka2)}',
                          style: const TextStyle(fontSize: 16),
                        ),
                        const Divider(height: 24),
                        Text(
                          'Hasil Penjumlahan : ${controller.formatAngka(data.hasil)}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () => Get.back(),
                  child: const Text('Kembali'),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }
}