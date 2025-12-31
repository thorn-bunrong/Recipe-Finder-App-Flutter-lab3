import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../model/meal.dart';

class FavoriteDB {
  static Database? _db;

  Future<Database> get db async {
    _db ??= await initDB();
    return _db!;
  }

  Future<Database> initDB() async {
    final path = join(await getDatabasesPath(), 'favorite.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, v) {
        db.execute('''
          CREATE TABLE favorite(
            id INTEGER PRIMARY KEY,
            name TEXT,
            image TEXT,
            category TEXT,
            area TEXT,
            instructions TEXT
          )
        ''');
      },
    );
  }

  Future<void> add(Meal meal) async {
    final database = await db;
    await database.insert(
      'favorite',
      {
        'id': meal.id,
        'name': meal.name,
        'image': meal.image,
        'category': meal.category,
        'area': meal.area,
        'instructions': meal.instructions,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> delete(int id) async {
    final database = await db;
    await database.delete(
      'favorite',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<Map<String, dynamic>?> get(int id) async {
    final database = await db;
    final result = await database.query(
      'favorite',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (result.isNotEmpty) {
      return result.first;
    }
    return null;
  }

  Future<List<Map<String, dynamic>>> getAll() async {
    final database = await db;
    return database.query('favorite');
  }
}
