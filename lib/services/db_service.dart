import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBService {
  // Singleton
  DBService._privateConstructor();
  static final DBService instance = DBService._privateConstructor();

  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'ong_voluntarios.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        // Crear tabla de voluntarios
        await db.execute('''
          CREATE TABLE volunteers(
            id TEXT PRIMARY KEY,
            name TEXT,
            email TEXT,
            phone TEXT,
            availability TEXT,
            skills TEXT,
            createdAt TEXT
          )
        ''');

        // Crear tabla de configuración
        await db.execute('''
          CREATE TABLE settings(
            key TEXT PRIMARY KEY,
            value TEXT
          )
        ''');
      },
    );
  }

  // ================== VOLUNTARIOS ==================

  Future<void> insertVolunteer(Map<String, dynamic> volunteer) async {
    final db = await database;
    await db.insert('volunteers', volunteer,
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<Map<String, dynamic>>> getVolunteers() async {
    final db = await database;
    return await db.query('volunteers', orderBy: 'createdAt DESC');
  }

  Future<void> updateVolunteer(Map<String, dynamic> volunteer) async {
    final db = await database;
    await db.update(
      'volunteers',
      volunteer,
      where: 'id = ?',
      whereArgs: [volunteer['id']],
    );
  }

  Future<void> deleteVolunteer(String id) async {
    final db = await database;
    await db.delete(
      'volunteers',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ================== MODO OSCURO ==================

  Future<bool> loadDarkMode() async {
    final db = await database;
    final res =
        await db.query('settings', where: 'key=?', whereArgs: ['darkMode']);
    if (res.isNotEmpty) {
      return res.first['value'] == 'true';
    }
    return false;
  }

  Future<void> saveDarkMode(bool value) async {
    final db = await database;
    await db.insert(
      'settings',
      {'key': 'darkMode', 'value': value.toString()},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }
}
