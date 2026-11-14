import 'package:flutter/material.dart';

import '../controllers/todo_controllers.dart';
import '../models/todo_model.dart';
import '../services/todo_services.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  late final TodoController _controller;

  final TextEditingController _nameController =
      TextEditingController();

  final TextEditingController _descriptionController =
      TextEditingController();

  @override
  void initState() {
    super.initState();

    _controller = TodoController(TodoApiService());

    _loadInitialData();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();

    super.dispose();
  }

  Future<void> _loadInitialData() async {
    await _controller.loadTodos();

    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _onRefresh() async {
    await _controller.loadTodos();

    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _onAddTodo() async {
    final name = _nameController.text.trim();
    final description = _descriptionController.text.trim();

    if (name.isEmpty) return;

    await _controller.addTodo(name, description);

    _nameController.clear();
    _descriptionController.clear();

    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _onToggle(TodoModel todo) async {
    await _controller.toggleTodoDone(todo);

    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _onDelete(TodoModel todo) async {
    await _controller.deleteTodo(todo);

    if (mounted) {
      setState(() {});
    }
  }

  void _showAddDialog() {
    _nameController.clear();
    _descriptionController.clear();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Tambah Todo'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Nama Todo',
                ),
              ),
              TextField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Deskripsi',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () async {
                await _onAddTodo();

                if (context.mounted) {
                  Navigator.pop(context);
                }
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo List'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: _onRefresh,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        child: const Icon(Icons.add),
      ),
      body: _controller.isLoading
          ? const Center(child: CircularProgressIndicator())
          : _controller.errorMessage != null
              ? Center(
                  child: Text(_controller.errorMessage!),
                )
              : RefreshIndicator(
                  onRefresh: _onRefresh,
                  child: _controller.todos.isEmpty
                      ? ListView(
                          children: const [
                            SizedBox(height: 180),
                            Center(
                              child: Text('Belum ada Todo'),
                            ),
                          ],
                        )
                      : ListView.builder(
                          itemCount: _controller.todos.length,
                          itemBuilder: (context, index) {
                            final todo =
                                _controller.todos[index];

                            return Card(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 6,
                              ),
                              child: ListTile(
                                leading: Checkbox(
                                  value: todo.isDone,
                                  onChanged: (_) =>
                                      _onToggle(todo),
                                ),
                                title: Text(
                                  todo.name,
                                  style: TextStyle(
                                    decoration: todo.isDone
                                        ? TextDecoration.lineThrough
                                        : null,
                                  ),
                                ),
                                subtitle: Text(todo.description),
                                trailing: IconButton(
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                  ),
                                  onPressed: () =>
                                      _onDelete(todo),
                                ),
                              ),
                            );
                          },
                        ),
                ),
    );
  }
}