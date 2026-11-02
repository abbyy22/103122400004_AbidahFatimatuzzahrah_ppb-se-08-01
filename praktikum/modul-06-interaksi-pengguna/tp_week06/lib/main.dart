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
      title: 'Menu Bangor',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const ItemListScreen(),
    );
  }
}

// Model data untuk menyimpan informasi item
class ItemData {
  final String title;
  final String subtitle;
  final String price;
  final Color color;

  ItemData({
    required this.title,
    required this.subtitle,
    required this.price,
    required this.color,
  });
}

class ItemListScreen extends StatelessWidget {
  const ItemListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Daftar data sesuai contoh tugas
    final List<ItemData> items = [
      ItemData(
        title: 'Bangor Pitik Fire',
        subtitle: 'Burger Ayam dengan saus pedas',
        price: 'Rp 25.000',
        color: Colors.red,
      ),
      ItemData(
        title: 'Bangor Garlic',
        subtitle: 'Beed Burger dengan saus garlic',
        price: 'Rp 28.000',
        color: Colors.grey,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('ListView dengan Dialog'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.black87,
        elevation: 0,
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: item.color,
                radius: 12,
              ),
              title: Text(
                item.title,
                style: const TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(item.subtitle),
              onTap: () {
                // Menampilkan Dialog detail saat item diklik
                _showDetailDialog(context, item);
              },
            ),
          );
        },
      ),
    );
  }

  void _showDetailDialog(BuildContext context, ItemData item) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Detail',
            style: TextStyle(fontSize: 16, color: Colors.black54),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                item.subtitle,
                style: const TextStyle(color: Colors.black87),
              ),
              const SizedBox(height: 4),
              Text(
                item.price,
                style: const TextStyle(color: Colors.black54, fontSize: 13),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text(
                'Close',
                style: TextStyle(color: Colors.green),
              ),
            ),
          ],
        );
      },
    );
  }
}