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

     Future _createDB(Database db , int version) async{
       final textType = "TEXT NOT NULL";
       await db.execute('''
       CREATE TABLE books(
       username $textType, 
       password $textType
       )
       ''');


     }

     Future<int> insertUser(String username , String password) async{
       final db = await instance.database;
       return await db!.insert("books", {'username' : username, 'password' : password } ,
       conflictAlgorithm: ConflictAlgorithm.replace,
       );
     }
     Future<bool?> LoginUser(String username , String password) async{
       final db = await instance.database;
       final result = await  db!.query("books" , where : 'username = ? AND password = ?' ,whereArgs:[username , password] , );
       return result.isNotEmpty;

     }


}