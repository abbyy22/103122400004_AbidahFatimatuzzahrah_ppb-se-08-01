import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Camera Preview App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const CameraPreviewScreen(),
    );
  }
}

class CameraPreviewScreen extends StatefulWidget {
  const CameraPreviewScreen({super.key});

  @override
  State<CameraPreviewScreen> createState() => _CameraPreviewScreenState();
}

class _CameraPreviewScreenState extends State<CameraPreviewScreen>
    with WidgetsBindingObserver {
  List<CameraDescription> _cameras = [];
  CameraController? _controller;
  bool _isInitializing = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _setupCameras();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller?.dispose();
    super.dispose();
  }

  // Menangani lifecycle aplikasi agar resource kamera aman saat app di-minimize
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final CameraController? currentController = _controller;
    if (currentController == null || !currentController.value.isInitialized) {
      return;
    }

    if (state == AppLifecycleState.inactive) {
      currentController.dispose();
    } else if (state == AppLifecycleState.resumed) {
      _initializeCamera(currentController.description);
    }
  }

  // Mendapatkan daftar kamera yang tersedia pada perangkat
  Future<void> _setupCameras() async {
    try {
      _cameras = await availableCameras();
      if (_cameras.isEmpty) {
        setState(() {
          _errorMessage = 'Tidak ada kamera yang terdeteksi pada perangkat.';
          _isInitializing = false;
        });
        return;
      }

      // Utamakan kamera belakang sebagai kamera awal
      final backCamera = _cameras.firstWhere(
        (cam) => cam.lensDirection == CameraLensDirection.back,
        orElse: () => _cameras.first,
      );

      await _initializeCamera(backCamera);
    } catch (e) {
      setState(() {
        _errorMessage = 'Gagal mengakses kamera: $e';
        _isInitializing = false;
      });
    }
  }

  // Inisialisasi CameraController berdasarkan deskripsi kamera yang dipilih
  Future<void> _initializeCamera(CameraDescription cameraDescription) async {
    setState(() {
      _isInitializing = true;
      _errorMessage = null;
    });

    final oldController = _controller;
    _controller = null;
    await oldController?.dispose();

    final newController = CameraController(
      cameraDescription,
      ResolutionPreset.high,
      enableAudio: true, // Memunculkan dialog izin kamera & audio seperti contoh output
    );

    try {
      await newController.initialize();
      if (!mounted) return;
      setState(() {
        _controller = newController;
        _isInitializing = false;
      });
    } on CameraException catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = 'Error kamera (${e.code}): ${e.description}';
        _isInitializing = false;
      });
    }
  }

  // Fungsi untuk mengganti kamera depan <-> belakang secara dinamis
  Future<void> _switchCamera() async {
    if (_cameras.length < 2 || _controller == null || _isInitializing) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Kamera depan/belakang lainnya tidak tersedia.'),
        ),
      );
      return;
    }

    final currentDirection = _controller!.description.lensDirection;
    final targetDirection = currentDirection == CameraLensDirection.back
        ? CameraLensDirection.front
        : CameraLensDirection.back;

    final nextCamera = _cameras.firstWhere(
      (cam) => cam.lensDirection == targetDirection,
      orElse: () => _cameras.firstWhere(
        (cam) => cam != _controller!.description,
        orElse: () => _cameras.first,
      ),
    );

    await _initializeCamera(nextCamera);
  }

  @override
  Widget build(BuildContext context) {
    final isFrontCamera =
        _controller?.description.lensDirection == CameraLensDirection.front;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Camera Preview'),
        centerTitle: true,
      ),
      body: _buildBody(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _isInitializing ? null : _switchCamera,
        icon: const Icon(Icons.cameraswitch),
        label: Text(isFrontCamera ? 'Kamera Belakang' : 'Kamera Depan'),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _buildBody() {
    if (_errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            _errorMessage!,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.red),
          ),
        ),
      );
    }

    if (_isInitializing ||
        _controller == null ||
        !_controller!.value.isInitialized) {
      return const Center(child: CircularProgressIndicator());
    }

    return Center(
      child: CameraPreview(_controller!),
    );
  }
}