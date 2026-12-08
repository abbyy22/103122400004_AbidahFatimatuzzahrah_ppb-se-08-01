import 'package:path/path.dart' as path;
import 'package:sqflite/sqflite.dart' as sql;

class DbHelper {
  // 1. Membuat / membuka database
  static Future<sql.Database> db() async {
    final dbPath = await sql.getDatabasesPath();
    return sql.openDatabase(
      path.join(dbPath, 'tp_mod11.db'),
      version: 1,
      onCreate: (sql.Database database, int version) async {
        await createTable(database);
      },
    );
  }

  // 2. Membuat tabel
  static Future<void> createTable(sql.Database database) async {
    await database.execute("""
      CREATE TABLE items(
        id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
        title TEXT,
        description TEXT,
        createdAt TEXT
      )
    """);
  }

  // 3. Menambahkan data ke dalam tabel (Create)
  static Future<int> addItem(String title, String description) async {
    final db = await DbHelper.db();
    final data = {
      'title': title,
      'description': description,
      'createdAt': DateTime.now().toString().substring(0, 19),
    };
    return await db.insert(
      'items',
      data,
      conflictAlgorithm: sql.ConflictAlgorithm.replace,
    );
  }

  // 4. Mengambil seluruh data dari tabel (Read)
  static Future<List<Map<String, Object?>>> readItem() async {
    final db = await DbHelper.db();
    return db.query('items', orderBy: 'id DESC');
  }
}