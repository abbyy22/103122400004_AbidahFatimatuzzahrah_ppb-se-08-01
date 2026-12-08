
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class Helper {
  static Future<Database>? _database;

  static Future<Database> db() {
    return _database ??= _initDatabase();
  }

  static Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();

    return openDatabase(
      join(dbPath, 'jurnal_modul11.db'),
      version: 1,
      onCreate: (database, version) async {
        await database.execute('''
          CREATE TABLE IF NOT EXISTS items (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            description TEXT,
            createdAt TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
          )
        ''');
      },
    );
  }

  static Future<int> addItem(
    String title,
    String description,
  ) async {
    final database = await db();

    return database.insert(
      'items',
      {
        'title': title,
        'description': description,
      },
    );
  }

  static Future<List<Map<String, dynamic>>> readItem() async {
    final database = await db();

    return database.query(
      'items',
      orderBy: 'id DESC',
    );
  }

  static Future<int> updateItem(
    int id,
    String title,
    String description,
  ) async {
    final database = await db();

    return database.update(
      'items',
      {
        'title': title,
        'description': description,
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  static Future<int> deleteItem(int id) async {
    final database = await db();

    return database.delete(
      'items',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
