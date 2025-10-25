import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/wine_model.dart';

class WineDatabase {
  static final WineDatabase instance = WineDatabase._init();
  static Database? _database;

  WineDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('wine.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE wines (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        year INTEGER,
        country TEXT,
        type TEXT,
        notes TEXT
      )
    ''');
  }

  Future<List<Wine>> getAllWines() async {
    final db = await instance.database;
    final result = await db.query('wines', orderBy: 'id DESC');
    return result.map((json) => Wine.fromMap(json)).toList();
  }

  Future<int> addWine(Wine wine) async {
    final db = await instance.database;
    return await db.insert('wines', wine.toMap());
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
