import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class TestDataBase {
  static Database? _database;

  Future<Database?> get database async => _database ?? await initalDb();

  Future<Database> initalDb() async {
    String localPath = await getDatabasesPath();
    String path = join(localPath, 'test.db');
    Database db = await openDatabase(path, onCreate: _onCreate);
    return db;
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
  CREATE TABLE "test"
  ( "id" INTEGER PRIMARY KEY AUTODICREMENT ,
    "title" TEXT NOT NULL
  )
  ''');
  }
}
