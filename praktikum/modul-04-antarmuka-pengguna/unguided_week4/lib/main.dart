import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RiwayatTesPage(),
    );
  }
}

class RiwayatTesPage extends StatelessWidget {
  const RiwayatTesPage({super.key});

  // Data List of Map dengan minimal 18 data (key: 'tanggal' dan 'nilai')
  final List<Map<String, String>> dataRiwayat = const [
    {'tanggal': '02/03/2022', 'nilai': '150'},
    {'tanggal': '01/02/2022', 'nilai': '140'},
    {'tanggal': '12/01/2022', 'nilai': '170'},
    {'tanggal': '11/12/2021', 'nilai': '110'},
    {'tanggal': '10/11/2021', 'nilai': '180'},
    {'tanggal': '09/10/2021', 'nilai': '130'},
    {'tanggal': '02/03/2021', 'nilai': '150'},
    {'tanggal': '01/02/2021', 'nilai': '140'},
    {'tanggal': '12/01/2021', 'nilai': '170'},
    {'tanggal': '11/12/2020', 'nilai': '110'},
    {'tanggal': '10/11/2020', 'nilai': '180'},
    {'tanggal': '09/10/2020', 'nilai': '130'},
    {'tanggal': '02/03/2020', 'nilai': '150'},
    {'tanggal': '01/02/2020', 'nilai': '160'},
    {'tanggal': '12/01/2020', 'nilai': '165'},
    {'tanggal': '11/12/2019', 'nilai': '170'},
    {'tanggal': '10/11/2019', 'nilai': '160'},
    {'tanggal': '09/10/2019', 'nilai': '160'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const CircleAvatar(
              radius: 20,
              backgroundColor: Colors.blue,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: const [
                Text(
                  'Welcome,',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.purple,
                  ),
                ),
                Text(
                  '103122400004 - Abidah Fatimatuzzahrah', // Ganti dengan NIM dan Nama Anda
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Card Status tes TOEFL (Tetap / tidak ikut di-scroll)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: const LinearGradient(
                  colors: [Colors.blue, Colors.purpleAccent],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
              ),
              child: Column(
                children: [
                  const Text(
                    'Status tes TOEFL Anda:',
                    style: TextStyle(color: Colors.white, fontSize: 13),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'LULUS',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: const [
                      _StatItem(label: 'Listening', value: '80'),
                      _StatItem(label: 'Structure', value: '80'),
                      _StatItem(label: 'Reading', value: '90'),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Judul "Riwayat Tes"
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Text(
              'Riwayat Tes',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // ListView Dinamis yang independen di dalam Expanded
          Expanded(
            child: ListView.separated(
              itemCount: dataRiwayat.length,
              separatorBuilder: (context, index) => const Divider(
                height: 1,
                color: Color(0xFFEEEEEE),
              ),
              itemBuilder: (context, index) {
                final item = dataRiwayat[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8.0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Tanggal tes:',
                            style: TextStyle(
                              color: Colors.blue[300],
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            'Nilai: ${item['nilai']}',
                            style: TextStyle(
                              color: Colors.blue[300],
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            item['tanggal']!,
                            style: TextStyle(
                              color: Colors.blue[200],
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            item['nilai']!,
                            style: TextStyle(
                              color: Colors.blue[200],
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// Widget Pembantu untuk menampilkan Listening, Structure, Reading
class _StatItem extends StatelessWidget {
  final String label;
  final String value;

  const _StatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 11),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}