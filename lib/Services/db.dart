import 'package:book_reading_tracker/Model/MyBookModel.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class BooksDataBase {
  static final BooksDataBase instance = BooksDataBase._init();
  static Database? _database;
  BooksDataBase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initializeDB('BOOKS.db');
    return _database!;
  }

  Future<Database> _initializeDB(String filepath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filepath);
    return await openDatabase(path, version: 2, onCreate: _createDB, onUpgrade: _onUpgrade);
  }

  Future _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      // Check if columns exist before adding them
      try {
        await db.execute('ALTER TABLE ${BookImpName.Tablename} ADD COLUMN createdAt TEXT');
      } catch (e) {
        print("Column createdAt may already exist: $e");
      }

      try {
        await db.execute('ALTER TABLE ${BookImpName.Tablename} ADD COLUMN url TEXT');
      } catch (e) {
        print("Column url may already exist: $e");
      }

      // Note: id column should already exist as PRIMARY KEY, no need to add it
    }
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
    CREATE TABLE ${BookImpName.Tablename}(
      ${BookImpName.id} INTEGER PRIMARY KEY AUTOINCREMENT,
      ${BookImpName.username} TEXT NOT NULL,
      ${BookImpName.password} TEXT NOT NULL,
      ${BookImpName.bookname} TEXT,
      ${BookImpName.url} TEXT,
      ${BookImpName.page} INTEGER DEFAULT 0,
      ${BookImpName.review} TEXT,
      ${BookImpName.goal} TEXT,
      ${BookImpName.ReadPro} REAL DEFAULT 0,
      ${BookImpName.createdAt} TEXT
    )
  ''');
  }

  Future<int> insertUser(String username, String password) async {
    final db = await database;

    // Create a new user with default values
    final newUser = booksModel(
      username: username,
      password: password,
      bookname: "", // default empty
      url: "",
      page: 0, // default 0
      review: "", // default empty
      goal: DateTime.now().add(const Duration(days: 30)), // default 30 days from now
      ReadPro: 0.0, // default 0%
      createdAt: DateTime.now(),
    );

    return await db.insert(
      BookImpName.Tablename,
      newUser.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<bool> LoginUser(String username, String password) async {
    final db = await database;
    final result = await db.query(
      BookImpName.Tablename,
      where: '${BookImpName.username} = ? AND ${BookImpName.password} = ?',
      whereArgs: [username, password],
    );
    return result.isNotEmpty;
  }

  Future<bool> userExists(String username) async {
    final db = await database;
    final result = await db.query(
      BookImpName.Tablename,
      where: '${BookImpName.username} = ?',
      whereArgs: [username],
    );
    return result.isNotEmpty;
  }

  Future<booksModel> insertBook(booksModel book) async {
    final db = await database;
    final id = await db.insert(BookImpName.Tablename, book.toJson());
    return book.copy(id: id);
  }

  Future<List<booksModel>> readBook() async {
    final db = await database;
    final orderBy = "${BookImpName.createdAt} ASC";
    final query_result = await db.query(BookImpName.Tablename, orderBy: orderBy);
    print(query_result);
    return query_result.map((json) => booksModel.fromJson(json)).toList();
  }

  Future<booksModel?> readSingleBook(int id) async {
    final db = await database;
    final map = await db.query(
      BookImpName.Tablename,
      where: '${BookImpName.id} = ?',
      whereArgs: [id],
    );
    if (map.isNotEmpty) {
      return booksModel.fromJson(map.first);
    } else {
      return null;
    }
  }

  Future<int> updateBook(booksModel book) async {
    final db = await database;
    if (book.id == null) {
      throw Exception("Book must have an id to update");
    }

    return await db.update(
      BookImpName.Tablename,
      book.toJson(),
      where: '${BookImpName.id} = ?',
      whereArgs: [book.id],
    );
  }

  Future<int> deleteBook(int id) async {
    final db = await database;
    return await db.delete(
      BookImpName.Tablename,
      where: '${BookImpName.id} = ?',
      whereArgs: [id],
    );
  }

  // Close the database
  Future close() async {
    final db = await database;
    db.close();
  }
}