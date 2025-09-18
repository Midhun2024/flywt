import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBService {
  static final DBService _instance = DBService._internal();
  factory DBService() => _instance;
  DBService._internal();

  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    final path = join(await getDatabasesPath(), 'flights.db');
    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE flights(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            json TEXT NOT NULL
          )
        ''');
      },
    );
    return _db!;
  }

  Future<void> insertFlightJson(String json) async {
    final db = await database;
    await db.insert('flights', {'json': json});
  }

  Future<String?> getFlightJson() async {
    final db = await database;
    final data = await db.query('flights', limit: 1);
    if (data.isNotEmpty) {
      return data.first['json'] as String;
    }
    return null;
  }

  Future<void> clearFlights() async {
    final db = await database;
    await db.delete('flights');
  }
}
