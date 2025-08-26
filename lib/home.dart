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

  Future<booksModel> createAbook() async {
    return await BooksDataBase.instance.insertBook(booksModel(
        username: "devraj09",
        password: "devraj09",
        url: "",
        bookname: "C programming",
        page: 250,
        goal: DateTime(2025, 5, 26),
        ReadPro: 0.4,
        createdAt: DateTime.now(),
        review: "Best book for Beginer"));
  }

  Future<List<booksModel>> ReadAllBook() async {
    final Rbooks = await BooksDataBase.instance.readBook();
    setState(() {
      booksList = Rbooks;
    });
    return Rbooks;
  }

  @override
  void initState() {
    super.initState();
    createAbook();
    ReadAllBook();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawerEnableOpenDragGesture: true,
      key: _drawerkey,
      drawer: Sidemenu(),
      backgroundColor: Colors.black,

      // ✅ FloatingActionButton moved here (bottom right)
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orangeAccent,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const Createabookdata()),
          );
          ReadAllBook(); // refresh when coming back
        },
      ),

      body: SafeArea(
        child: SingleChildScrollView(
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
    return ListView.builder(
      itemCount: booksList.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () {
            Navigator.push(
                context, MaterialPageRoute(builder: (context) => Bookviews()));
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
                ClipRRect(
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
                        booksList[index].bookname,
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Pages: ${booksList[index].page}",
                        style: const TextStyle(
                            color: Colors.blueGrey,
                            fontSize: 12,
                            fontStyle: FontStyle.italic),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Goal: ${booksList[index].goal}",
                        style: const TextStyle(
                            color: Colors.blueGrey,
                            fontSize: 12,
                            fontStyle: FontStyle.italic),
                      ),
                      const SizedBox(height: 10),
                      const LinearProgressIndicator(
                        value: 0.4,
                        backgroundColor: Colors.white24,
                        color: Colors.orangeAccent,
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
    return ListView.builder(
      itemCount: 5,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      itemBuilder: (context, index) {
        return InkWell(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey[850],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    "assets/bookAppBackground.jpg",
                    width: 80,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 16),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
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
                        "Sample Book Title",
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Author : ******",
                        style: TextStyle(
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
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 5,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      itemBuilder: (context, index) {
        return InkWell(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey[850],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  "assets/bookAppBackground.jpg",
                  width: 80,
                  height: 100,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          "Completed Books ",
                          style: TextStyle(
                              color: Colors.yellowAccent,
                              fontSize: 12,
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    Text(
                      "Book Name",
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "Author : ******",
                      style: TextStyle(
                          color: Colors.blueGrey,
                          fontSize: 12,
                          fontWeight: FontWeight.normal),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Pages",
                      style: TextStyle(
                          color: Colors.blueGrey,
                          fontSize: 12,
                          fontWeight: FontWeight.normal),
                    ),
                    SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: 1.0,
                      color: Colors.green,
                      backgroundColor: Colors.white24,
                    )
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
