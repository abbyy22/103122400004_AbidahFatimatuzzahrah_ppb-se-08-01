
import 'package:dio/dio.dart';

import '../env/env_config.dart';
import '../models/todo_model.dart';

class TodoApiService {
  final String _baseUrl = EnvConfig.supabaseUrl;
  final String _anonKey = EnvConfig.supabaseAnonKey;
  final String _table = EnvConfig.todosTable;

  late final Dio _dio;

  // Constructor
  TodoApiService() {
    print('SUPABASE URL: $_baseUrl');
    print('TABLE: $_table');
    print('API KEY LOADED: ${_anonKey.isNotEmpty}');

    _dio = Dio(
      BaseOptions(
        baseUrl: _baseUrl,
        headers: {
          'apikey': _anonKey,
          'Authorization': 'Bearer $_anonKey',
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );
  }

  // GET: mengambil semua Todo
  Future<List<TodoModel>> fetchTodos() async {
    try {
      final response = await _dio.get(
        '/rest/v1/$_table',
        queryParameters: {'select': '*'},
      );

      final data = response.data as List<dynamic>;

      return data
          .map((item) => TodoModel.fromJson(item))
          .toList();
    } on DioException catch (e) {
      print('STATUS: ${e.response?.statusCode}');
      print('ERROR DATA: ${e.response?.data}');
      print('REQUEST URL: ${e.requestOptions.uri}');
      rethrow;
    } catch (e) {
      throw Exception('Error fetchTodos: $e');
    }
  }

  // POST: menambahkan Todo
  Future<TodoModel> addTodo({
    required String name,
    required String description,
  }) async {
    try {
      final response = await _dio.post(
        '/rest/v1/$_table',
        data: {
          'name': name,
          'description': description,
          'is_done': false,
        },
        options: Options(
          headers: {'Prefer': 'return=representation'},
        ),
      );

      final list = response.data as List<dynamic>;

      return TodoModel.fromJson(list.first);
    } on DioException catch (e) {
      print('STATUS: ${e.response?.statusCode}');
      print('ERROR DATA: ${e.response?.data}');
      rethrow;
    } catch (e) {
      throw Exception('Error addTodo: $e');
    }
  }

  // PATCH: mengubah status Todo
  Future<TodoModel> toggleTodo(int id, bool isDone) async {
    try {
      final response = await _dio.patch(
        '/rest/v1/$_table',
        queryParameters: {'id': 'eq.$id'},
        data: {'is_done': isDone},
        options: Options(
          headers: {'Prefer': 'return=representation'},
        ),
      );

      final list = response.data as List<dynamic>;

      return TodoModel.fromJson(list.first);
    } on DioException catch (e) {
      print('STATUS: ${e.response?.statusCode}');
      print('ERROR DATA: ${e.response?.data}');
      rethrow;
    } catch (e) {
      throw Exception('Error toggleTodo: $e');
    }
  }

  // DELETE: menghapus Todo
  Future<void> deleteTodo(int id) async {
    try {
      await _dio.delete(
        '/rest/v1/$_table',
        queryParameters: {'id': 'eq.$id'},
      );
    } on DioException catch (e) {
      print('STATUS: ${e.response?.statusCode}');
      print('ERROR DATA: ${e.response?.data}');
      print('REQUEST URL: ${e.requestOptions.uri}');
      rethrow;
    } catch (e) {
      throw Exception('Error deleteTodo: $e');
    }
  }
}
