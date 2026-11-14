import '../models/todo_model.dart';
import '../services/todo_services.dart';

class TodoController {
  final TodoApiService _service;

  TodoController(this._service);

  List<TodoModel> todos = [];
  bool isLoading = false;
  String? errorMessage;

  Future<void> loadTodos() async {
    _setLoading(true);
    _setError(null);

    try {
      todos = await _service.fetchTodos();
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  Future<void> addTodo(String name, String description) async {
    _setError(null);

    try {
      await _service.addTodo(
        name: name,
        description: description,
      );

      await loadTodos();
    } catch (e) {
      _setError(e.toString());
    }
  }

  Future<void> toggleTodoDone(TodoModel todo) async {
    _setError(null);

    try {
      await _service.toggleTodo(
        todo.id,
        !todo.isDone,
      );

      await loadTodos();
    } catch (e) {
      _setError(e.toString());
    }
  }

  Future<void> deleteTodo(TodoModel todo) async {
    _setError(null);

    try {
      await _service.deleteTodo(todo.id);

      await loadTodos();
    } catch (e) {
      _setError(e.toString());
    }
  }

  void _setLoading(bool value) {
    isLoading = value;
  }

  void _setError(String? message) {
    errorMessage = message;
  }
}