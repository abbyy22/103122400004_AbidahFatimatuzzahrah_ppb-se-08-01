import 'package:flutter/material.dart';

class PesanPage extends StatelessWidget {
  const PesanPage({super.key});

  // List berisi Map dengan 4 pasangan key-value
  static final List<Map<String, dynamic>> daftarPesan = [
    {
      'nama': 'Vio',
      'pesan': 'Hari Kamis tuh selalu punya vibe yang berbeda',
      'waktu': '07:45 AM',
      'warna': Colors.pinkAccent,
    },
    {
      'nama': 'Tila',
      'pesan': 'Lucu ya kamu',
      'waktu': '08:30 AM',
      'warna': Colors.blueAccent,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAF5FC),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),

            const Text(
              'Pesan',
              style: TextStyle(
                color: Colors.blueAccent,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                ),
                itemCount: daftarPesan.length,
                itemBuilder: (context, index) {
                  final pesan = daftarPesan[index];

                  return Card(
                    elevation: 2,
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          // Ikon pesan
                          CircleAvatar(
                            backgroundColor: pesan['warna'],
                            radius: 18,
                            child: const Icon(
                              Icons.message,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),

                          const SizedBox(width: 12),

                          // Nama dan isi pesan
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                  pesan['nama'],
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  pesan['pesan'],
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(width: 8),

                          // Waktu pesan
                          Text(
                            pesan['waktu'],
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 9,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
