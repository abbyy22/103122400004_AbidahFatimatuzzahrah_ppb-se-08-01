import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/kalkulator_controller.dart';

class DetailPage extends StatelessWidget {
  final int index;

  DetailPage({super.key, required this.index});

  // Dependency Injection: mengambil instance controller yang sudah terdaftar
  final KalkulatorController controller = Get.find<KalkulatorController>();

  @override
  Widget build(BuildContext context) {
    final item = controller.riwayat[index];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Perhitungan'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDetailRow('Angka Pertama', '${item.angkaPertama}'),
                    const Divider(),
                    _buildDetailRow('Jenis Operasi', item.namaOperasi),
                    const Divider(),
                    _buildDetailRow('Angka Kedua', '${item.angkaKedua}'),
                    const Divider(),
                    _buildDetailRow('Hasil Perhitungan', '${item.hasil}'),
                    const Divider(),
                    const SizedBox(height: 8),
                    const Text(
                      'Keterangan',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black54,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.keterangan,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => Get.back(),
              icon: const Icon(Icons.arrow_back),
              label: const Text('Kembali'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.black54, fontSize: 15),
          ),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
        ],
      ),
    );
  }
}