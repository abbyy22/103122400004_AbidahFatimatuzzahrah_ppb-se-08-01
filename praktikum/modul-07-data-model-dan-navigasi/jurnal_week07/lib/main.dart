import 'package:flutter/material.dart';
import 'comic_detail_page.dart';
import 'comic_edit_page.dart';

void main() {
  runApp(const MyApp());
}

class Comic {
  String judul;
  String kategori;
  String deskripsi;

  Comic({
    required this.judul,
    required this.kategori,
    required this.deskripsi,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Daftar Komik',
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: const ComicListPage(),
    );
  }
}

class ComicListPage extends StatefulWidget {
  const ComicListPage({super.key});

  @override
  State<ComicListPage> createState() => _ComicListPageState();
}

class _ComicListPageState extends State<ComicListPage> {
  final List<String> _categories = ['Manga', 'Action', 'Fantasy'];

  final List<Comic> _comics = [
    Comic(
      judul: 'Boku no Hero Academia',
      kategori: 'Manga',
      deskripsi: 'Boku no Hero Academia adalah manga karya Kohei Horikoshi.',
    ),
    Comic(
      judul: 'Jujutsu Kaisen',
      kategori: 'Action',
      deskripsi: 'Jujutsu Kaisen adalah manga karya Gege Akutami.',
    ),
  ];

  void _showAddComicDialog() {
    final TextEditingController judulController = TextEditingController();
    final TextEditingController deskripsiController = TextEditingController();
    String selectedCategory = _categories.first;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Tambah Komik Baru'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: judulController,
                    decoration: const InputDecoration(
                      labelText: 'Judul',
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: deskripsiController,
                    decoration: const InputDecoration(
                      labelText: 'Deskripsi',
                    ),
                  ),
                  const SizedBox(height: 16),
                  DropdownButton<String>(
                    value: selectedCategory,
                    isExpanded: true,
                    items: _categories.map((String category) {
                      return DropdownMenuItem<String>(
                        value: category,
                        child: Text(category),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      if (newValue != null) {
                        setDialogState(() {
                          selectedCategory = newValue;
                        });
                      }
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (judulController.text.trim().isNotEmpty) {
                      setState(() {
                        _comics.add(
                          Comic(
                            judul: judulController.text.trim(),
                            kategori: selectedCategory,
                            deskripsi: deskripsiController.text.trim(),
                          ),
                        );
                      });
                      Navigator.pop(context);
                    }
                  },
                  child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Future<void> _navigateToEdit(int index) async {
    final updatedComic = await Navigator.push<Comic>(
      context,
      MaterialPageRoute(
        builder: (context) => ComicEditPage(comic: _comics[index]),
      ),
    );

    if (updatedComic != null) {
      setState(() {
        _comics[index] = updatedComic;
      });
    }
  }

  void _deleteComic(int index) {
    final deletedTitle = _comics[index].judul;
    setState(() {
      _comics.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Data '$deletedTitle' sudah dihapus"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text('Daftar Komik'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.builder(
          itemCount: _comics.length,
          itemBuilder: (context, index) {
            final comic = _comics[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ComicDetailPage(comic: comic),
                  ),
                );
              },
              onLongPress: () => _navigateToEdit(index),
              onDoubleTap: () => _deleteComic(index),
              child: Card(
                child: ListTile(
                  leading: const Icon(
                    Icons.book,
                    color: Colors.blue,
                  ),
                  title: Text(comic.judul),
                  subtitle: Text(comic.kategori),
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddComicDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}