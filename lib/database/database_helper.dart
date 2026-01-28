import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static final DatabaseHelper instance = DatabaseHelper._internal(); // Re-added this line
  static Database? _database;

  DatabaseHelper._internal();

  factory DatabaseHelper() {
    return _instance;
  }

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String databasesPath = await getDatabasesPath();
    String path = join(databasesPath, 'rentget.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    // PLACE_TABLE
    await db.execute('''
      CREATE TABLE PLACE_TABLE (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        place_name TEXT,
        address TEXT,
        created_at TEXT
      )
    ''');

    // ROOM_TABLE
    await db.execute('''
      CREATE TABLE ROOM_TABLE (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        place_id INTEGER,
        room_name TEXT,
        rent_amount REAL,
        FOREIGN KEY(place_id) REFERENCES PLACE_TABLE(id) ON DELETE CASCADE
      )
    ''');

    // TENANT_TABLE
    await db.execute('''
      CREATE TABLE TENANT_TABLE (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        room_id INTEGER,
        tenant_name TEXT,
        phone TEXT,
        join_date TEXT,
        active INTEGER,
        FOREIGN KEY(room_id) REFERENCES ROOM_TABLE(id) ON DELETE CASCADE
      )
    ''');

    // TAKE_RENT_TABLE
    await db.execute('''
      CREATE TABLE TAKE_RENT_TABLE (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        tenant_id INTEGER,
        month TEXT,
        rent_amount REAL,
        paid INTEGER,
        paid_date TEXT,
        FOREIGN KEY(tenant_id) REFERENCES TENANT_TABLE(id) ON DELETE CASCADE
      )
    ''');

    // BILL_TABLE
    await db.execute('''
      CREATE TABLE BILL_TABLE (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        tenant_id INTEGER,
        bill_type TEXT,
        amount REAL,
        bill_month TEXT,
        paid INTEGER,
        FOREIGN KEY(tenant_id) REFERENCES TENANT_TABLE(id) ON DELETE CASCADE
      )
    ''');

    // UTILITY_TABLE
    await db.execute('''
      CREATE TABLE UTILITY_TABLE (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        tenant_id INTEGER,
        utility_name TEXT,
        start_reading REAL,
        end_reading REAL,
        amount REAL,
        FOREIGN KEY(tenant_id) REFERENCES TENANT_TABLE(id) ON DELETE CASCADE
      )
    ''');

    // EXTRA_TABLE
    await db.execute('''
      CREATE TABLE EXTRA_TABLE (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        tenant_id INTEGER,
        description TEXT,
        amount REAL,
        date TEXT,
        FOREIGN KEY(tenant_id) REFERENCES TENANT_TABLE(id) ON DELETE CASCADE
      )
    ''');

    // PLACE_EXPENSE_TABLE
    await db.execute('''
      CREATE TABLE PLACE_EXPENSE_TABLE (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        place_id INTEGER,
        expense_title TEXT,
        amount REAL,
        expense_date TEXT,
        FOREIGN KEY(place_id) REFERENCES PLACE_TABLE(id) ON DELETE CASCADE
      )
    ''');

    // NOTIFICATION_TABLE
    await db.execute('''
      CREATE TABLE NOTIFICATION_TABLE (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT,
        message TEXT,
        created_at TEXT,
        read_status INTEGER
      )
    ''');

    // APP_SETTINGS_TABLE
    await db.execute('''
      CREATE TABLE APP_SETTINGS_TABLE (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        setting_key TEXT,
        setting_value TEXT
      )
    ''');
  }

  Future<int> insertPlace(Map<String, dynamic> place) async {
    final db = await database;
    return await db.insert('PLACE_TABLE', place);
  }

  // Example for fetching all places
  Future<List<Map<String, dynamic>>> getPlaces() async {
    final db = await database;
    return await db.query('PLACE_TABLE');
  }

  // Example for deleting a place
  Future<int> deletePlace(int id) async {
    final db = await database;
    return await db.delete(
      'PLACE_TABLE',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Method to insert a room
  Future<int> insertRoom(Map<String, dynamic> room) async {
    final db = await database;
    return await db.insert('ROOM_TABLE', room);
  }

  // Method to fetch all rooms
  Future<List<Map<String, dynamic>>> getRooms() async {
    final db = await database;
    return await db.query('ROOM_TABLE');
  }
}