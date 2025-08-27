import 'package:book_reading_tracker/BookView.dart';
import 'package:book_reading_tracker/Model/MyBookModel.dart';
import 'package:book_reading_tracker/createAbookData.dart';
import 'package:flutter/material.dart';

import 'Services/db.dart';
import 'Sidemenu.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  GlobalKey<ScaffoldState> _drawerkey = GlobalKey();
  List<booksModel> booksList = [];
  bool _isLoading = true;

  // Create a sample book only if the database is empty
  Future<void> _createSampleBookIfNeeded() async {
    try {
      final books = await BooksDataBase.instance.readBook();
      if (books.isEmpty) {
        await BooksDataBase.instance.insertBook(booksModel(
            username: "devraj09",
            password: "devraj09",
            url: "",
            bookname: "C programming",
            page: 250,
            goal: DateTime(2025, 5, 26),
            ReadPro: 0.4,
            createdAt: DateTime.now(),
            review: "Best book for Beginner"
        ));
        print("Sample book created successfully");
      }
    } catch (e) {
      print("Error creating sample book: $e");
    }
  }

  Future<void> _loadAllBooks() async {
    try {
      setState(() {
        _isLoading = true;
      });

      final books = await BooksDataBase.instance.readBook();
      setState(() {
        booksList = books;
        _isLoading = false;
      });
    } catch (e) {
      print("Error loading books: $e");
      setState(() {
        _isLoading = false;
      });

      // Show error message to user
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
    await _createSampleBookIfNeeded();
    await _loadAllBooks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawerEnableOpenDragGesture: true,
      key: _drawerkey,
      drawer: Sidemenu(),
      backgroundColor: Colors.black,

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orangeAccent,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const Createabookdata()),
          );
          _loadAllBooks(); // refresh when coming back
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
                    // 🔍 Search Bar
                    Container(
                      height: 55,
                      margin: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Colors.grey[900],
                      ),
                      child: Container(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 19, vertical: 5),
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
                              icon: const Icon(Icons.search,
                                  color: Colors.orangeAccent),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // 📌 Section title
                    const Padding(
                      padding:
                      EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      child: Text(
                        "On Going Books",
                        style: TextStyle(
                          color: Colors.greenAccent,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    // 📚 Ongoing books list
                    ShowOnGoingBook(),

                    Divider(
                        color: Colors.white.withOpacity(0.3), thickness: 0.5),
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
                    Divider(
                        color: Colors.white.withOpacity(0.3), thickness: 0.5),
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
    if (booksList.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(20),
        child: Text(
          "No books found. Tap the + button to add one!",
          style: TextStyle(color: Colors.white54),
          textAlign: TextAlign.center,
        ),
      );
    }

    return ListView.builder(
      itemCount: booksList.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      itemBuilder: (context, index) {
        final book = booksList[index];
        return InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Bookviews( book: book)),
            );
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
                // Use network image if URL is provided, otherwise use asset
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
                      const Align(
                        alignment: Alignment.topRight,
                        child: Text(
                          "Ongoing",
                          style: TextStyle(
                              color: Colors.greenAccent,
                              fontWeight: FontWeight.bold,
                              fontSize: 13),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        book.bookname ?? "Untitled",
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18),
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
    // You might want to filter books for wishlist based on some criteria
    final wishlistBooks = booksList.where((book) => book.ReadPro == 0).toList();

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
            );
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
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            "WishList",
                            style: TextStyle(
                                color: Colors.redAccent,
                                fontWeight: FontWeight.bold,
                                fontSize: 18),
                          ),
                        ],
                      ),
                      Text(
                        book.bookname ?? "Untitled",
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18),
                      ),
                      const SizedBox(height: 4),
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
    // Filter completed books (assuming > 95% progress means completed)
    final completedBooks = booksList.where((book) => (book.ReadPro ?? 0.0) > 0.95).toList();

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
            );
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
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          "Completed",
                          style: TextStyle(
                              color: Colors.yellowAccent,
                              fontSize: 12,
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    Text(
                      book.bookname ?? "Untitled",
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18),
                    ),
                    const SizedBox(height: 8),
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