import 'package:book_reading_tracker/BookView.dart';
import 'package:book_reading_tracker/Model/MyBookModel.dart';
import 'package:book_reading_tracker/Services/db.dart';
import 'package:book_reading_tracker/Sidemenu.dart';
import 'package:book_reading_tracker/home.dart';
import 'package:book_reading_tracker/loginPage.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Completedbook extends StatefulWidget {
  const Completedbook({super.key});

  @override
  State<Completedbook> createState() => _CompletedbookState();
}

class _CompletedbookState extends State<Completedbook> {
  List<booksModel> booksList = [];
  bool _isLoading = true;
  String? _currentUser;

  Future<void> _loadCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _currentUser = prefs.getString('username');
    });
  }

  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('username');
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Loginpage()),
      );
    }
  }

  Future<void> _loadAllBooks() async {
    if (_currentUser == null) {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const Loginpage()),
        );
      }
      return;
    }
    try {
      setState(() => _isLoading = true);
      final books = await BooksDataBase.instance.readBooksForUser(_currentUser!);
      setState(() {
        booksList = books.where((book) => book.status == 'completed').toList();
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Failed to load books: $e")),
        );
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  Future<void> _initializeData() async {
    await _loadCurrentUser();
    await _loadAllBooks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          "Completed Books",
          style: TextStyle(
            color: Colors.white,
            fontSize: 21,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.black, Colors.grey],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        backgroundColor: Colors.transparent,
      ),
      drawer: Sidemenu(onLogout: _logout),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.black, Colors.grey],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: RefreshIndicator(
          onRefresh: _loadAllBooks,
          child: _isLoading
              ? const Center(child: CircularProgressIndicator(color: Colors.orangeAccent))
              : booksList.isEmpty
              ? const Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              "No completed books yet",
              style: TextStyle(color: Colors.white54),
              textAlign: TextAlign.center,
            ),
          )
              : ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            itemCount: booksList.length,
            itemBuilder: (context, index) {
              final book = booksList[index];
              return Card(
                color: Colors.grey[850],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Bookviews(book: book)),
                    ).then((value) => _loadAllBooks());
                  },
                  borderRadius: BorderRadius.circular(16),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: book.url != null && book.url!.isNotEmpty
                              ? Image.network(
                            book.url!,
                            width: 80,
                            height: 100,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Image.asset(
                                "assets/bookAppBackground.jpg",
                                width: 80,
                                height: 100,
                                fit: BoxFit.cover,
                              );
                            },
                          )
                              : Image.asset(
                            "assets/bookAppBackground.jpg",
                            width: 80,
                            height: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      book.bookname ?? "Untitled",
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  IconButton(
                                    icon: Icon(
                                      book.isWishlisted
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                      color: Colors.red,
                                    ),
                                    onPressed: () async {
                                      await BooksDataBase.instance.updateBook(
                                        book.copy(
                                          isWishlisted: !book.isWishlisted,
                                        ),
                                      );
                                      _loadAllBooks();
                                    },
                                  ),
                                ],
                              ),
                              Text(
                                "Pages: ${book.page ?? 0}",
                                style: const TextStyle(
                                  color: Colors.blueGrey,
                                  fontSize: 12,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                              const SizedBox(height: 10),
                              LinearProgressIndicator(
                                value: book.ReadPro ?? 1.0,
                                color: Colors.green,
                                backgroundColor: Colors.white24,
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                "100% complete",
                                style: TextStyle(
                                  color: Colors.white54,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}