import 'package:book_reading_tracker/Model/MyBookModel.dart';
import 'package:flutter/cupertino.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
class BooksDataBase{
    static final BooksDataBase instance = BooksDataBase._init();
     static Database? _database;
     BooksDataBase._init();

     Future<Database?> get database async{
       if(_database != null) return _database;
       _database = await _initializeDB('BOOKS.db');
       return _database;
     }
     Future<Database?>  _initializeDB(String filepath) async{
       final dbPath = await getDatabasesPath();
       final path = join(dbPath , filepath);
       return await openDatabase(path , version : 1 , onCreate: _createDB);
     }
    Future _createDB(Database db, int version) async {
      await db.execute('''
    CREATE TABLE ${BookImpName.Tablename}(
      ${BookImpName.id} INTEGER PRIMARY KEY AUTOINCREMENT,
      ${BookImpName.username} TEXT NOT NULL,
      ${BookImpName.password} TEXT NOT NULL,
      ${BookImpName.bookname} TEXT,
      ${BookImpName.page} INTEGER DEFAULT 0,
      ${BookImpName.review} TEXT,
      ${BookImpName.goal} TEXT,
      ${BookImpName.ReadPro} REAL DEFAULT 0,
      ${BookImpName.createdAt} TEXT
    )
  ''');
    }
    Future<int> insertUser(String username, String password) async {
      final db = await instance.database;

      // Create a new user with default values
      final newUser = booksModel(
        username: username,
        password: password,
        bookname: "", // default empty
        page: 0, // default 0
        review: "", // default empty
        goal: DateTime.now().add(const Duration(days: 30)), // default 30 days from now
        ReadPro: 0.0, // default 0%
        createdAt: DateTime.now(),
      );

      return await db!.insert(
        BookImpName.Tablename,
        newUser.toJson(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
    Future<bool> LoginUser(String username, String password) async {
      final db = await instance.database;
      final result = await db!.query(
        BookImpName.Tablename,
        where: '${BookImpName.username} = ? AND ${BookImpName.password} = ?',
        whereArgs: [username, password], // Pass the actual values, not field names
      );
      return result.isNotEmpty;
    }
    Future<bool> userExists(String username) async {
      final db = await instance.database;
      final result = await db!.query(
        BookImpName.Tablename,
        where: '${BookImpName.username} = ?',
        whereArgs: [username],
      );
      return result.isNotEmpty;
    }


}