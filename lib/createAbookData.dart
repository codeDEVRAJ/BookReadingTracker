import 'package:book_reading_tracker/Model/MyBookModel.dart';
import 'package:book_reading_tracker/home.dart';
import 'package:flutter/material.dart';

import 'Services/db.dart';

class Createabookdata extends StatefulWidget {
  const Createabookdata({super.key});

  @override
  State<Createabookdata> createState() => _CreateabookdataState();
}

class _CreateabookdataState extends State<Createabookdata> {
  late List<booksModel> booksd = [];


  var bookname = TextEditingController();
  var pages = TextEditingController();
  var imgurl = TextEditingController();
  var goals = TextEditingController();
  var readPros = TextEditingController();
  var review = TextEditingController();
  Future<booksModel> createAbook() async {
    return await BooksDataBase.instance.insertBook(booksModel(
        username: "devraj09",
        password: "devraj09",
        url: imgurl.text.trim(),
        bookname: bookname.text.trim(),
        page: pages.text.trim() as int,
        goal: goals.text.trim() as DateTime,
        ReadPro: goals.text.trim() as double,
        createdAt: DateTime.now(),
        review: goals.text.trim() ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Add New Book",
          style: TextStyle(
              color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold),
        ),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
        flexibleSpace: Container(
          height: MediaQuery.of(context).size.height,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
                colors: [Colors.black, Colors.grey],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight),
          ),
        ),
        backgroundColor: Colors.transparent,
      ),

      body: SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Colors.black, Colors.grey],
            ),
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                _buildInput("Book Name", "Enter book name", Icons.book, bookname),
                const SizedBox(height: 16),
        
                _buildInput("Total Pages", "Enter total pages", Icons.menu_book, pages, keyboard: TextInputType.number),
                const SizedBox(height: 16),
        
                _buildInput("Book Image URL", "Paste image link", Icons.image, imgurl),
                const SizedBox(height: 16),
        
                _buildInput("Goal (days)", "Enter no. of days", Icons.calendar_today, goals, keyboard: TextInputType.number),
                const SizedBox(height: 16),
        
                _buildInput("Read Progress", "eg: 0.1 , 0.2", Icons.trending_up, readPros, keyboard: TextInputType.number),
                const SizedBox(height: 16),
        
                _buildInput("Review", "Write your review", Icons.rate_review, review, maxLines: 3),
                const SizedBox(height: 24),
        
                // Save Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30)),
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      textStyle: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    onPressed: () {
                      setState(() {
                        try {
                          createAbook();
                          print("data save succesfully");
                          print(bookname.text.trim());
                          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Homepage()));
                        }catch(e){
                          print(e);
                        }
                      });
                    },
                    child: const Text("Save Book"),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ✅ Modern styled TextField with label + icon
  Widget _buildInput(
      String label,
      String hint,
      IconData icon,
      TextEditingController controller, {
        TextInputType keyboard = TextInputType.text,
        int maxLines = 1,
      }) {
    return Card(
      color: Colors.black.withOpacity(0.3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: TextField(
          controller: controller,
          keyboardType: keyboard,
          maxLines: maxLines,
          cursorColor: Colors.white,
          decoration: InputDecoration(
            icon: Icon(icon, color: Colors.white),
            labelText: label,
            labelStyle: const TextStyle(color: Colors.white),
            hintText: hint,
            hintStyle: const TextStyle(color: Colors.white70),
            border: InputBorder.none,
          ),
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
