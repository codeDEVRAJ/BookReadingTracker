import 'package:book_reading_tracker/BookView.dart';
import 'package:book_reading_tracker/Model/MyBookModel.dart';
import 'package:book_reading_tracker/createAbookData.dart';
import 'package:flutter/material.dart';
import 'Services/db.dart';
import 'Sidemenu.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'loginPage.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  GlobalKey<ScaffoldState> _drawerkey = GlobalKey();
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
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => Loginpage()),
    );
  }

  Future<void> _loadAllBooks() async {
    try {
      setState(() {
        _isLoading = true;
      });

      final books = await BooksDataBase.instance.readBooksForUser(_currentUser!);
      setState(() {
        booksList = books;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to load books: $e")),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  Future<void> _initializeData() async {
    await _loadCurrentUser();
    if (_currentUser == null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Loginpage()),
      );
      return;
    }
    await _loadAllBooks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawerEnableOpenDragGesture: true,
      key: _drawerkey,
      drawer: Sidemenu(onLogout: _logout),
      backgroundColor: Colors.black,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orangeAccent,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Createabookdata()),
          );
          _loadAllBooks();
        },
      ),
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator(color: Colors.orangeAccent))
            : SingleChildScrollView(
          child: Column(
            children: [
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.black, Colors.grey],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 55,
                      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Colors.grey[900],
                      ),
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 19, vertical: 5),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextField(
                                cursorColor: Colors.orangeAccent,
                                style: const TextStyle(color: Colors.white),
                                textInputAction: TextInputAction.search,
                                decoration: InputDecoration(
                                  prefixIcon: InkWell(
                                      onTap: () {
                                        _drawerkey.currentState!.openDrawer();
                                      },
                                      child: const Icon(
                                        Icons.menu_outlined,
                                        color: Colors.white,
                                        size: 24,
                                      )),
                                  border: InputBorder.none,
                                  hintText: "Search Books",
                                  hintStyle: TextStyle(
                                    color: Colors.grey[500],
                                    fontSize: 15,
                                  ),
                                ),
                                onSubmitted: (value) {
                                  // TODO: implement search
                                },
                              ),
                            ),
                            IconButton(
                              onPressed: () {},
                              icon: const Icon(Icons.search, color: Colors.orangeAccent),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      child: Text(
                        "On Going Books",
                        style: TextStyle(
                          color: Colors.greenAccent,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    ShowOnGoingBook(),
                    Divider(color: Colors.white.withOpacity(0.3), thickness: 0.5),
                    const Padding(
                      padding: EdgeInsets.all(12),
                      child: Text(
                        "Wishlist",
                        style: TextStyle(
                            color: Colors.redAccent,
                            fontWeight: FontWeight.bold,
                            fontSize: 22),
                      ),
                    ),
                    WishListBook(),
                    Divider(color: Colors.white.withOpacity(0.3), thickness: 0.5),
                    const Padding(
                      padding: EdgeInsets.all(12),
                      child: Text(
                        "Completed books",
                        style: TextStyle(
                            color: Colors.yellowAccent,
                            fontWeight: FontWeight.bold,
                            fontSize: 22),
                      ),
                    ),
                    CompletedBook(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget ShowOnGoingBook() {
    final ongoingBooks = booksList.where((book) => book.status == 'ongoing').toList();

    if (ongoingBooks.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(20),
        child: Text(
          "No ongoing books. Tap the + button to add one!",
          style: TextStyle(color: Colors.white54),
          textAlign: TextAlign.center,
        ),
      );
    }

    return ListView.builder(
      itemCount: ongoingBooks.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      itemBuilder: (context, index) {
        final book = ongoingBooks[index];
        return InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Bookviews(book: book)),
            ).then((value) => _loadAllBooks());
          },
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey[850],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                book.url != null && book.url!.isNotEmpty
                    ? ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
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
                  ),
                )
                    : ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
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
                                  fontSize: 18),
                            ),
                          ),
                          IconButton(
                            icon: Icon(
                              book.isWishlisted ? Icons.favorite : Icons.favorite_border,
                              color: Colors.red,
                            ),
                            onPressed: () async {
                              await BooksDataBase.instance.updateBook(
                                book.copy(
                                  isWishlisted: !book.isWishlisted,
                                  status: book.isWishlisted ? 'ongoing' : 'wishlist',
                                ),
                              );
                              _loadAllBooks();
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Pages: ${book.page ?? 0}",
                        style: const TextStyle(
                            color: Colors.blueGrey,
                            fontSize: 12,
                            fontStyle: FontStyle.italic),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Goal: ${book.goal != null ? "${book.goal!.day}/${book.goal!.month}/${book.goal!.year}" : "Not set"}",
                        style: const TextStyle(
                            color: Colors.blueGrey,
                            fontSize: 12,
                            fontStyle: FontStyle.italic),
                      ),
                      const SizedBox(height: 10),
                      LinearProgressIndicator(
                        value: book.ReadPro ?? 0.0,
                        backgroundColor: Colors.white24,
                        color: Colors.orangeAccent,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "${((book.ReadPro ?? 0.0) * 100).toStringAsFixed(1)}% complete",
                        style: const TextStyle(
                          color: Colors.white54,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  Widget WishListBook() {
    final wishlistBooks = booksList.where((book) => book.status == 'wishlist').toList();

    if (wishlistBooks.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(20),
        child: Text(
          "No books in wishlist",
          style: TextStyle(color: Colors.white54),
          textAlign: TextAlign.center,
        ),
      );
    }

    return ListView.builder(
      itemCount: wishlistBooks.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      itemBuilder: (context, index) {
        final book = wishlistBooks[index];
        return InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Bookviews(book: book)),
            ).then((value) => _loadAllBooks());
          },
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey[850],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                book.url != null && book.url!.isNotEmpty
                    ? ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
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
                  ),
                )
                    : ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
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
                                  fontSize: 18),
                            ),
                          ),
                          IconButton(
                            icon: Icon(
                              book.isWishlisted ? Icons.favorite : Icons.favorite_border,
                              color: Colors.red,
                            ),
                            onPressed: () async {
                              await BooksDataBase.instance.updateBook(
                                book.copy(
                                  isWishlisted: !book.isWishlisted,
                                  status: book.isWishlisted ? 'ongoing' : 'wishlist',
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
                            fontWeight: FontWeight.normal),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget CompletedBook() {
    final completedBooks = booksList.where((book) => book.status == 'completed').toList();

    if (completedBooks.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(20),
        child: Text(
          "No completed books yet",
          style: TextStyle(color: Colors.white54),
          textAlign: TextAlign.center,
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: completedBooks.length,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      itemBuilder: (context, index) {
        final book = completedBooks[index];
        return InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Bookviews(book: book)),
            ).then((value) => _loadAllBooks());
          },
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey[850],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(children: [
              book.url != null && book.url!.isNotEmpty
                  ? ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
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
                ),
              )
                  : ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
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
                                fontSize: 18),
                          ),
                        ),
                        IconButton(
                          icon: Icon(
                            book.isWishlisted ? Icons.favorite : Icons.favorite_border,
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
                          fontWeight: FontWeight.normal),
                    ),
                    const SizedBox(height: 10),
                    LinearProgressIndicator(
                      value: book.ReadPro ?? 0.0,
                      color: Colors.green,
                      backgroundColor: Colors.white24,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "100% complete",
                      style: const TextStyle(
                        color: Colors.white54,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              )
            ]),
          ),
        );
      },
    );
  }
}