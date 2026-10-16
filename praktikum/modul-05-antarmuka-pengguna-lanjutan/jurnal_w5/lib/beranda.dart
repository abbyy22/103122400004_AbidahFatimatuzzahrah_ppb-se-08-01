import 'package:flutter/material.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background gradasi
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF90CAF9),
                  Color(0xFFE3F2FD),
                ],
              ),
            ),
          ),

          // Judul halaman
          const Positioned(
            top: 55,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                'Beranda',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          // Panel putih bagian bawah
          Positioned(
            left: 0,
            right: 0,
            top: MediaQuery.of(context).size.height * 0.48,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(28),
                ),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 25),

                  const Text(
                    'PPB MODUL 5!',
                    style: TextStyle(
                      color: Colors.blueAccent,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),

                  const Spacer(),

                  const Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Random Text 1',
                        style: TextStyle(fontSize: 10),
                      ),
                      Text(
                        'Random Text 2',
                        style: TextStyle(fontSize: 10),
                      ),
                    ],
                  ),

                  const Spacer(),

                  const Text(
                    'Hari ini.',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 10,
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
