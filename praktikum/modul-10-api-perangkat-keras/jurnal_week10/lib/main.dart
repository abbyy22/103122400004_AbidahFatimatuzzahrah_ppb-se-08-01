import 'dart:io';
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
      title: 'Modul 9',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const CameraPage(),
    );
  }
}

class CameraPage extends StatefulWidget {
  const CameraPage({super.key});

  @override
  State<CameraPage> createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> with WidgetsBindingObserver {
  List<CameraDescription> _cameras = [];
  CameraController? _controller;
  XFile? _capturedImage;
  bool _isInitializing = true;
  bool _isTakingPicture = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initCameras();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller?.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final controller = _controller;
    if (controller == null || !controller.value.isInitialized) return;

    if (state == AppLifecycleState.inactive) {
      controller.dispose();
    } else if (state == AppLifecycleState.resumed) {
      _startCamera(controller.description);
    }
  }

  Future<void> _initCameras() async {
    try {
      _cameras = await availableCameras();
      if (_cameras.isEmpty) {
        if (mounted) setState(() => _isInitializing = false);
        return;
      }

      final backCamera = _cameras.firstWhere(
        (cam) => cam.lensDirection == CameraLensDirection.back,
        orElse: () => _cameras.first,
      );

      await _startCamera(backCamera);
    } catch (e) {
      debugPrint('Error inisialisasi daftar kamera: $e');
      if (mounted) setState(() => _isInitializing = false);
    }
  }

  Future<void> _startCamera(CameraDescription description) async {
    if (mounted) setState(() => _isInitializing = true);

    final oldController = _controller;
    _controller = null;
    await oldController?.dispose();

    final newController = CameraController(
      description,
      ResolutionPreset.high,
      enableAudio: false,
    );

    try {
      await newController.initialize();
      if (!mounted) return;
      setState(() {
        _controller = newController;
        _isInitializing = false;
      });
    } on CameraException catch (e) {
      debugPrint('CameraException: ${e.code} - ${e.description}');
      if (mounted) setState(() => _isInitializing = false);
    }
  }

  // Berpindah antara kamera depan dan belakang secara dinamis tanpa restart
  Future<void> _switchCamera() async {
    if (_cameras.length < 2 || _controller == null || _isInitializing) return;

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

    await _startCamera(nextCamera);
  }

  // Mengambil foto dan menyimpannya ke state untuk ditampilkan di kanan atas
  Future<void> _capturePhoto() async {
    if (_controller == null ||
        !_controller!.value.isInitialized ||
        _isTakingPicture) {
      return;
    }

    setState(() => _isTakingPicture = true);

    try {
      final XFile image = await _controller!.takePicture();
      if (!mounted) return;
      setState(() {
        _capturedImage = image;
        _isTakingPicture = false;
      });
    } on CameraException catch (e) {
      debugPrint('Gagal mengambil foto: ${e.description}');
      if (mounted) setState(() => _isTakingPicture = false);
    }
  }

  // Menampilkan ModalBottomSheet berisi foto hasil capture
  void _showCapturedBottomSheet() {
    if (_capturedImage == null) return;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 40, 16, 24),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxHeight: MediaQuery.of(context).size.height * 0.65,
                    ),
                    child: Image.file(
                      File(_capturedImage!.path),
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    'Close',
                    style: TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isReady =
        !_isInitializing &&
        _controller != null &&
        _controller!.value.isInitialized;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Modul 9',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Stack(
        children: [
          // 1. Layer Preview Kamera
          if (isReady)
            Positioned.fill(
              child: FittedBox(
                fit: BoxFit.cover,
                child: SizedBox(
                  width: _controller!.value.previewSize?.height ?? 1,
                  height: _controller!.value.previewSize?.width ?? 1,
                  child: CameraPreview(_controller!),
                ),
              ),
            )
          else
            const ColoredBox(
              color: Colors.black,
              child: Center(
                child: CircularProgressIndicator(color: Colors.white),
              ),
            ),

          // 2. Thumbnail Foto Hasil Capture di Kanan Atas
          if (_capturedImage != null)
            Positioned(
              top: 24,
              right: 16,
              child: GestureDetector(
                onTap: _showCapturedBottomSheet,
                child: Container(
                  width: 68,
                  height: 88,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white, width: 2),
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black38,
                        blurRadius: 6,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Image.file(
                      File(_capturedImage!.path),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),

          // 3. Tombol Switch Camera & Capture di Bagian Bawah
          Positioned(
            bottom: 32,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Tombol Switch Camera
                IconButton(
                  onPressed: isReady ? _switchCamera : null,
                  icon: const Icon(
                    Icons.cameraswitch_outlined,
                    color: Colors.white,
                    size: 32,
                  ),
                  tooltip: 'Switch Camera',
                ),
                const SizedBox(width: 28),

                // Tombol Capture (Lingkaran Putih)
                GestureDetector(
                  onTap: isReady ? _capturePhoto : null,
                  child: Container(
                    width: 68,
                    height: 68,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3.5),
                      color: _isTakingPicture
                          ? Colors.white38
                          : Colors.transparent,
                    ),
                  ),
                ),

                // Penyeimbang agar tombol Capture tepat di tengah layar
                const SizedBox(width: 76),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
