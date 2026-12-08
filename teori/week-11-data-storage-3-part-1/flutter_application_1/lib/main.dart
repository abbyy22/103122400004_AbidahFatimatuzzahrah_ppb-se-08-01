import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Penyimpanan Lokal Profil',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const ProfilStoragePage(),
    );
  }
}

class ProfilStoragePage extends StatefulWidget {
  const ProfilStoragePage({super.key});

  @override
  State<ProfilStoragePage> createState() => _ProfilStoragePageState();
}

class _ProfilStoragePageState extends State<ProfilStoragePage> {
  // Controller untuk menangkap input dari keempat kolom
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Variabel untuk menampung hasil pembacaan dari penyimpanan lokal
  String _hasilUsername = '-';
  String _hasilEmail = '-';
  String _hasilNama = '-';
  String _hasilPassword = '-';

  // Fungsi untuk menyimpan data ke SharedPreferences
  Future<void> _simpanData() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('username', _usernameController.text);
    await prefs.setString('email', _emailController.text);
    await prefs.setString('nama', _namaController.text);
    await prefs.setString('password', _passwordController.text);

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Profil berhasil disimpan ke penyimpanan lokal!'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  // Fungsi untuk membaca data dari SharedPreferences
  Future<void> _bacaData() async {
    final prefs = await SharedPreferences.getInstance();

    final savedUsername = prefs.getString('username') ?? '';
    final savedEmail = prefs.getString('email') ?? '';
    final savedNama = prefs.getString('nama') ?? '';
    final savedPassword = prefs.getString('password') ?? '';

    setState(() {
      _hasilUsername = savedUsername.isNotEmpty ? savedUsername : '-';
      _hasilEmail = savedEmail.isNotEmpty ? savedEmail : '-';
      _hasilNama = savedNama.isNotEmpty ? savedNama : '-';
      // Menampilkan status "tersimpan" jika password tidak kosong sesuai contoh
      _hasilPassword = savedPassword.isNotEmpty ? 'tersimpan' : '-';
    });
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _namaController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Storage Flutter'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Teks instruksi utama
            const Text(
              'Isi empat kolom, tekan Simpan, lalu tekan Baca untuk melihat profil dari penyimpanan lokal.',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 16),

            // KARTU 1: Formulir Profil
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: Colors.deepPurple.shade100),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          vertical: 8, horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.deepPurple.shade50,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'Formulir Profil',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepPurple,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _usernameController,
                      decoration: const InputDecoration(
                        labelText: 'Username',
                        hintText: 'ayu.rpl',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        labelText: 'Email',
                        hintText: 'ayu@example.com',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _namaController,
                      decoration: const InputDecoration(
                        labelText: 'Nama',
                        hintText: 'Ayu',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _passwordController,
                      obscureText: true,
                      decoration: const InputDecoration(
                        labelText: 'Password demo',
                        hintText: '********',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        ElevatedButton(
                          onPressed: _simpanData,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepPurple,
                            foregroundColor: Colors.white,
                          ),
                          child: const Text('Simpan'),
                        ),
                        const SizedBox(width: 12),
                        OutlinedButton(
                          onPressed: _bacaData,
                          child: const Text('Baca'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // KARTU 2: Hasil setelah menekan Baca
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: Colors.deepPurple.shade100),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          vertical: 8, horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.deepPurple.shade50,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'Hasil setelah menekan Baca',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepPurple,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text('Username: $_hasilUsername',
                        style: const TextStyle(fontSize: 15)),
                    const Divider(),
                    Text('Email: $_hasilEmail',
                        style: const TextStyle(fontSize: 15)),
                    const Divider(),
                    Text('Nama: $_hasilNama',
                        style: const TextStyle(fontSize: 15)),
                    const Divider(),
                    Text('Password demo: $_hasilPassword',
                        style: const TextStyle(fontSize: 15)),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Catatan Data Uji di bagian bawah
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: const Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'Data uji: ',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextSpan(
                      text:
                          'Isi password fiktif, misalnya Latihan123!, dan gunakan email contoh di atas.',
                    ),
                  ],
                ),
                style: TextStyle(fontSize: 13),
              ),
            ),
          ],
        ),
      ),
    );
  }
}