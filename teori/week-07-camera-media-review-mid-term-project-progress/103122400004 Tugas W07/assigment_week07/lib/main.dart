import 'dart:io';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';

List<CameraDescription> cameras = [];

Future<void> main() async {
  // Memastikan binding Flutter siap sebelum menginisialisasi kamera
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    // Mendapatkan daftar kamera yang tersedia pada perangkat
    cameras = await availableCameras();
  } on CameraException catch (e) {
    debugPrint('Error inisialisasi kamera: ${e.description}');
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Camera App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const CameraScreen(),
    );
  }
}

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  CameraController? _controller;
  Future<void>? _initializeControllerFuture;

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  void _initCamera() {
    if (cameras.isNotEmpty) {
      // Menggunakan kamera belakang pertama dalam daftar
      _controller = CameraController(
        cameras[0],
        ResolutionPreset.high,
      );

      // Inisialisasi controller kamera
      _initializeControllerFuture = _controller!.initialize();
    }
  }

  @override
  void dispose() {
    // Pastikan controller dihapus saat widget di-dispose
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _takePicture() async {
    try {
      // Memastikan kamera sudah terinisialisasi
      await _initializeControllerFuture;

      // Ambil foto dan dapatkan hasilnya (XFile)
      final image = await _controller!.takePicture();

      if (!mounted) return;

      // Tampilkan hasil foto di halaman baru
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => DisplayPictureScreen(imagePath: image.path),
        ),
      );
    } catch (e) {
      debugPrint('Gagal mengambil gambar: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kamera Flutter')),
      body: FutureBuilder<void>(
        future: _initializeControllerFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            // Jika inisialisasi selesai, tampilkan preview kamera
            return CameraPreview(_controller!);
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else {
            // Tampilkan loading spinner saat inisialisasi
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(
        onPressed: _takePicture,
        child: const Icon(Icons.camera_alt),
      ),
    );
  }
}

// Halaman untuk menampilkan gambar yang telah di-capture
class DisplayPictureScreen extends StatelessWidget {
  final String imagePath;

  const DisplayPictureScreen({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hasil Capture')),
      body: Column(
        children: [
          Expanded(
            child: Image.file(File(imagePath)),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Lokasi File:\n$imagePath',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}