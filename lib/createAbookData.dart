import 'package:book_reading_tracker/Model/MyBookModel.dart';
import 'package:book_reading_tracker/home.dart';
import 'package:flutter/material.dart';
import 'Services/db.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Createabookdata extends StatefulWidget {
  const Createabookdata({super.key});

  @override
  State<Createabookdata> createState() => _CreateabookdataState();
}

class _CreateabookdataState extends State<Createabookdata> {
  var bookname = TextEditingController();
  var pages = TextEditingController();
  var imgurl = TextEditingController();
  var goals = TextEditingController();
  var readPros = TextEditingController();
  var review = TextEditingController();
  String _status = 'wishlist';
  bool _isWishlisted = true;

  Future<void> createAbook() async {
    final prefs = await SharedPreferences.getInstance();
    final username = prefs.getString('username') ?? '';

    int pageCount = int.tryParse(pages.text.trim()) ?? 0;
    double readProgress = double.tryParse(readPros.text.trim()) ?? 0.0;
    int goalDays = int.tryParse(goals.text.trim()) ?? 0;
    DateTime goalDate = DateTime.now().add(Duration(days: goalDays));

    await BooksDataBase.instance.insertBook(booksModel(
      username: username,
      password: '',
      url: imgurl.text.trim(),
      bookname: bookname.text.trim(),
      page: pageCount,
      goal: goalDate,
      ReadPro: readProgress,
      createdAt: DateTime.now(),
      review: review.text.trim(),
      status: _status,
      isWishlisted: _isWishlisted,
    ));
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
                const SizedBox(height: 16),
                Card(
                  color: Colors.black.withOpacity(0.3),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: DropdownButtonFormField<String>(
                      value: _status,
                      decoration: const InputDecoration(
                        labelText: 'Book Status',
                        labelStyle: TextStyle(color: Colors.white),
                        icon: Icon(Icons.bookmark, color: Colors.white),
                        border: InputBorder.none,
                      ),
                      style: const TextStyle(color: Colors.white),
                      dropdownColor: Colors.grey[800],
                      items: ['wishlist', 'ongoing', 'completed']
                          .map((status) => DropdownMenuItem(
                        value: status,
                        child: Text(status.capitalize()),
                      ))
                          .toList(),
                      onChanged: (value) {
                        setState(() {
                          _status = value!;
                          _isWishlisted = value == 'wishlist';
                        });
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    onPressed: () async {
                      try {
                        if (bookname.text.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Book name is required")),
                          );
                          return;
                        }
                        await createAbook();
                        Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => Homepage())
                        );
                      } catch(e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Error saving book: $e")),
                        );
                      }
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

extension StringExtension on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${substring(1)}";
  }
}