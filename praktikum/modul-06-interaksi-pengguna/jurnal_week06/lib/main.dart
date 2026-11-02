import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jurnal ListView + FAB',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const TechListScreen(),
    );
  }
}

class TechItem {
  final String name;
  final String platform;
  final String lang;
  final DateTime date;
  final Color color;

  TechItem({
    required this.name,
    required this.platform,
    required this.lang,
    required this.date,
    required this.color,
  });
}

class TechListScreen extends StatefulWidget {
  const TechListScreen({super.key});

  @override
  State<TechListScreen> createState() => _TechListScreenState();
}

class _TechListScreenState extends State<TechListScreen> {
  final List<TechItem> _items = [];

  void _showAddDialog() {
    final nameController = TextEditingController();
    final platformController = TextEditingController();
    final langController = TextEditingController();
    
    DateTime? selectedDate;
    Color selectedColor = Colors.blue;

    final Map<String, Color> colorOptions = {
      'Blue': Colors.blue,
      'Red': Colors.red,
      'Green': Colors.green,
      'Orange': Colors.orange,
    };

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: const Text('Add New Tech'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        labelText: 'Tech Name',
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: platformController,
                      decoration: const InputDecoration(
                        labelText: 'Platform',
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: langController,
                      decoration: const InputDecoration(
                        labelText: 'Lang',
                      ),
                    ),
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          selectedDate == null
                              ? 'No date selected'
                              : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                          style: const TextStyle(fontSize: 14),
                        ),
                        OutlinedButton(
                          onPressed: () async {
                            final DateTime? picked = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(2000),
                              lastDate: DateTime(2100),
                            );
                            if (picked != null) {
                              setDialogState(() {
                                selectedDate = picked;
                              });
                            }
                          },
                          style: OutlinedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: const Text('Select Date'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    DropdownButtonFormField<Color>(
                      value: selectedColor,
                      decoration: const InputDecoration(
                        labelText: 'Choose Color',
                        border: UnderlineInputBorder(),
                      ),
                      items: colorOptions.entries.map((entry) {
                        return DropdownMenuItem<Color>(
                          value: entry.value,
                          child: Text(entry.key),
                        );
                      }).toList(),
                      onChanged: (Color? newValue) {
                        if (newValue != null) {
                          setDialogState(() {
                            selectedColor = newValue;
                          });
                        }
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (nameController.text.isNotEmpty && selectedDate != null) {
                      setState(() {
                        _items.add(
                          TechItem(
                            name: nameController.text,
                            platform: platformController.text,
                            lang: langController.text,
                            date: selectedDate!,
                            color: selectedColor,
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

  void _showSnackbar() {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('FAB Clicked'),
        action: SnackBarAction(
          label: 'Add',
          onPressed: () {
            _showAddDialog();
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Jurnal ListView + FAB'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: _items.isEmpty
          ? const SizedBox()
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _items.length,
              itemBuilder: (context, index) {
                final item = _items[index];
                final dateStr =
                    '${item.date.day}/${item.date.month}/${item.date.year}';

                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: item.color,
                    ),
                    title: Text(
                      item.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      '${item.platform} - ${item.lang}\nDate: $dateStr',
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showSnackbar,
        child: const Icon(Icons.add),
      ),
    );
  }
}