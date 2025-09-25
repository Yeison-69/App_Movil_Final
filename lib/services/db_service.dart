import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:path/path.dart';
import 'dart:io';
import 'package:uuid/uuid.dart';
import '../models/volunteer.dart';

class DBService {
  static final DBService instance = DBService._init();
  static Database? _database;

  DBService._init();

  Future<Database> get database async {
    if (_database != null) return _database!;

    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;

    final dbPath = await databaseFactory.getDatabasesPath();
    final path = join(dbPath, 'volunteers.db');

    _database = await databaseFactory.openDatabase(
      path,
      options: OpenDatabaseOptions(
        version: 2, // aumentamos versión para recrear con userId
        onCreate: _createDB,
      ),
    );
    return _database!;
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE volunteers (
        id TEXT PRIMARY KEY,
        name TEXT,
        email TEXT,
        phone TEXT,
        availability TEXT,
        userId TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE settings (
        key TEXT PRIMARY KEY,
        value TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE users (
        id TEXT PRIMARY KEY,
        email TEXT UNIQUE,
        password TEXT
      )
    ''');
  }

  // ---------- SETTINGS ----------
  Future<void> saveSetting(String key, String value) async {
    final db = await database;
    await db.insert(
      'settings',
      {'key': key, 'value': value},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<String?> getSetting(String key) async {
    final db = await database;
    final result =
        await db.query('settings', where: 'key = ?', whereArgs: [key]);
    if (result.isNotEmpty) return result.first['value'] as String;
    return null;
  }

  Future<bool> loadDarkMode() async {
    final val = await getSetting("darkMode");
    return val == "true";
  }

  Future<void> saveDarkMode(bool v) async {
    await saveSetting("darkMode", v ? "true" : "false");
  }

  // ---------- USERS ----------
  Future<int> createUser(String name, String email, String password) async {
    final db = await database;
    return await db.insert(
      'users',
      {
        'id': const Uuid().v4(),
        'email': email,
        'password': password,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<Map<String, dynamic>?> verifyUser(
      String email, String password) async {
    final db = await database;
    final result = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );
    if (result.isNotEmpty) return result.first;
    return null;
  }

  // ---------- VOLUNTEERS ----------
  Future<int> createVolunteer(Volunteer volunteer) async {
    final db = await database;
    return await db.insert('volunteers', volunteer.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<Volunteer>> getVolunteers(String userId) async {
    final db = await database;
    final result = await db.query(
      'volunteers',
      where: 'userId = ?',
      whereArgs: [userId],
    );
    return result.map((map) => Volunteer.fromMap(map)).toList();
  }

  Future<int> updateVolunteer(Volunteer volunteer, String currentUserId) async {
    final db = await database;
    return await db.update(
      'volunteers',
      volunteer.toMap(),
      where: 'id = ? AND userId = ?',
      whereArgs: [volunteer.id, currentUserId],
    );
  }

  Future<int> deleteVolunteer(String id, String currentUserId) async {
    final db = await database;
    return await db.delete(
      'volunteers',
      where: 'id = ? AND userId = ?',
      whereArgs: [id, currentUserId],
    );
  }
}
