import 'dart:async';

import 'package:app2/constant/string_test.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

// داتابيس الخاصة بالتطبيق
class MyDataBase {
  static Database? _db;
// نتحقق اذا كان اول مرة نتسخدم هذه الداتا بيس ام موجودة مسبقا
  Future<Database?> get db async=> _db ??await initalDb();

// لأول مرة عند استخدام الداتا بيس نعمل تهيئة
  Future<Database> initalDb() async {
    String dbPath = await getDatabasesPath();
    String path = join(dbPath, 'test.db');
    Database myDb = await openDatabase(path,
        onCreate: _onCreate, version: 1, onUpgrade: _onUpgrade);
    return myDb;
  }

  // on create database
  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
    CREATE TABLE "${DbTable.notes.name}" (
      "${NoteColumn.id.name}" ${DbType.intPrimary.value},
      "${NoteColumn.title.name}" ${DbType.textNotNull.value},
      "${NoteColumn.content.name}" ${DbType.textNotNull.value},
      "${NoteColumn.idColor.name}" ${DbType.intNotNull.value},
      "${NoteColumn.dateTime.name}" ${DbType.textNullable.value},
      "${NoteColumn.themeMode.name}" ${DbType.intNotNull.value}
    )
  ''');
    print('on create ==================================');
  }

  // on upgrade database
  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {}

  // on read data
  Future<List<Map<String, dynamic>>> readData(String path) async {
    Database? mydb = await db;
    print('on read =============================');
    return await mydb!.rawQuery(path);
  }

  // on insert data
  Future<int> insertData(String sql) async {
    Database? mybb = await db;
    int response = await mybb!.rawInsert(sql);
    print('on insert ==================================');
    return response;
  }

  // on delete data
  Future<int> deleteData(String sql) async {
    Database? mydb = await db;
    int response = await mydb!.rawDelete(sql);
    print('on delete =============================');
    return response;
  }

  // on delete data by another way
  Future<void> ondeleteAnothrWay() async {
    String localStorage = await getDatabasesPath();
    String path = join(localStorage, 'test.db');
    await deleteDatabase(path);
  }

  //on update data
  Future<int> updateData(String sql) async {
    Database? mydb = await db;
    int response = await mydb!.rawUpdate(sql);
    return response;
  }
}
