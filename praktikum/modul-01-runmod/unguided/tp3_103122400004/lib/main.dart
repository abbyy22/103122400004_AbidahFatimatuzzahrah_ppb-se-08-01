import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MatrixTaskPage(),
    );
  }
}

class MatrixTaskPage extends StatefulWidget {
  const MatrixTaskPage({super.key});

  @override
  State<MatrixTaskPage> createState() => _MatrixTaskPageState();
}

class _MatrixTaskPageState extends State<MatrixTaskPage> {
  // Nilai A (baris) dan B (kolom)
  int rowsA = 3;
  int colsB = 4;

  late List<List<int>> originalMatrix;
  late List<List<int>> transposedMatrix;

  @override
  void initState() {
    super.initState();
    _generateAndTranspose();
  }

  // 1 & 2. Fungsi membuat matriks A x B dengan angka acak (1 - 9)
  List<List<int>> generateMatrix(int a, int b) {
    final random = Random();
    return List.generate(
      a, // a adalah jumlah baris
      (_) => List.generate(b, (_) => random.nextInt(9) + 1),
      // b, (_) buat setiap baris, buat list baru dengan b elemen acak
    );
  }

  // Fungsi untuk melakukan transpose matriks
  List<List<int>> transposeMatrix(List<List<int>> matrix) {
    int rowCount = matrix.length; // Jumlah baris
    int colCount = matrix[0].length; // Jumlah kolom

    return List.generate(
      colCount,
      (i) => List.generate(
        rowCount,
        (j) => matrix[j][i],
      ),
    );
  }

  void _generateAndTranspose() {
    setState(() {
      originalMatrix = generateMatrix(rowsA, colsB);
      transposedMatrix = transposeMatrix(originalMatrix);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tugas Matriks Dart'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Teks Tugas
            const Text(
              'Tugas:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('1. Buatlah sebuah fungsi Dart yang menghasilkan sebuah matriks berukuran A x B, dengan A (jumlah baris) dan B (jumlah kolom) sebagai parameter.'),
            const SizedBox(height: 4),
            const Text('2. Isi setiap elemen matriks dengan angka bebas atau menggunakan angka acak.'),
            const SizedBox(height: 4),
            const Text('3. Tampilkan:'),
            const Padding(
              padding: EdgeInsets.only(left: 16.0, top: 4.0),
              child: Text('a. Matriks berukuran A x B.'),
            ),
            const Padding(
              padding: EdgeInsets.only(left: 16.0, top: 4.0),
              child: Text('b. Matriks hasil transpose dari matriks tersebut.'),
            ),
            const Divider(height: 32, thickness: 1.5),

            // Tombol Generate Ulang
            Center(
              child: ElevatedButton.icon(
                onPressed: _generateAndTranspose,
                icon: const Icon(Icons.refresh),
                label: const Text('Acak Ulang Matriks'),
              ),
            ),
            const SizedBox(height: 20),

            // a. Hasil Matriks A x B
            Text(
              'a. Matriks Berukuran ($rowsA x $colsB):',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            _buildMatrixWidget(originalMatrix),

            const SizedBox(height: 24),

            // b. Hasil Matriks Transpose
            Text(
              'b. Matriks Hasil Transpose ($colsB x $rowsA):',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            _buildMatrixWidget(transposedMatrix),
          ],
        ),
      ),
    );
  }

  // Widget pendukung untuk menampilkan matriks rapi di dalam kotak
  Widget _buildMatrixWidget(List<List<int>> matrix) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        children: matrix.map((row) {
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: row.map((value) {
              return Container(
                width: 40,
                height: 40,
                margin: const EdgeInsets.all(4),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.deepPurple.shade50,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '$value',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            }).toList(),
          );
        }).toList(),
      ),
    );
  }
}