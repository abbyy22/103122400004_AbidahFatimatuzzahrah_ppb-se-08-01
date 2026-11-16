import 'package:flutter/material.dart';
import 'main.dart';

class ComicEditPage extends StatefulWidget {
  final Comic comic;

  const ComicEditPage({super.key, required this.comic});

  @override
  State<ComicEditPage> createState() => _ComicEditPageState();
}

class _ComicEditPageState extends State<ComicEditPage> {
  final _formKey = GlobalKey<FormState>();
  final List<String> _categories = ['Manga', 'Action', 'Fantasy'];

  late TextEditingController _judulController;
  late TextEditingController _deskripsiController;
  late String _selectedCategory;

  @override
  void initState() {
    super.initState();
    _judulController = TextEditingController(text: widget.comic.judul);
    _deskripsiController = TextEditingController(text: widget.comic.deskripsi);
    _selectedCategory = _categories.contains(widget.comic.kategori)
        ? widget.comic.kategori
        : _categories.first;
  }

  @override
  void dispose() {
    _judulController.dispose();
    _deskripsiController.dispose();
    super.dispose();
  }

  void _updateComic() {
    if (_formKey.currentState!.validate()) {
      final updatedComic = Comic(
        judul: _judulController.text.trim(),
        kategori: _selectedCategory,
        deskripsi: _deskripsiController.text.trim(),
      );
      Navigator.pop(context, updatedComic);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text('Edit Komik'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _judulController,
                decoration: const InputDecoration(
                  labelText: 'Judul',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Judul tidak boleh kosong';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _deskripsiController,
                decoration: const InputDecoration(
                  labelText: 'Deskripsi',
                ),
              ),
              const SizedBox(height: 16),
              DropdownButton<String>(
                value: _selectedCategory,
                isExpanded: true,
                items: _categories.map((String category) {
                  return DropdownMenuItem<String>(
                    value: category,
                    child: Text(category),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  if (newValue != null) {
                    setState(() {
                      _selectedCategory = newValue;
                    });
                  }
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _updateComic,
                child: const Text('Perbaharui'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}