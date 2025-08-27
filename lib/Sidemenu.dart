import 'package:book_reading_tracker/Favouriates.dart';
import 'package:book_reading_tracker/Model/MyBookModel.dart';
import 'package:book_reading_tracker/completeBook.dart';
import 'package:book_reading_tracker/home.dart';
import 'package:book_reading_tracker/settings.dart';
import 'package:book_reading_tracker/Services/db.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Sidemenu extends StatefulWidget {
  final VoidCallback onLogout;

  const Sidemenu({super.key, required this.onLogout});

  @override
  State<Sidemenu> createState() => _SidemenuState();
}

class _SidemenuState extends State<Sidemenu> {
  String? _username;
  String? _profileImageUrl;

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final db = await BooksDataBase.instance.database;

    // Fetch the first username from the database (assuming one user is logged in)
    final result = await db.query(
      BookImpName.Tablename,
      columns: [BookImpName.username],
      distinct: true,
    );
    if (result.isNotEmpty) {
      setState(() {
        _username = result.first[BookImpName.username] as String?;
      });
    } else {
      setState(() {
        _username = 'Guest'; // Fallback if no user is found
      });
    }

    setState(() {
      _profileImageUrl = prefs.getString('profileImageUrl') ?? 'assets/profile.jpg';
    });
  }

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.black, Colors.grey],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// User Profile Section
              FutureBuilder(
                future: _loadUserData(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Container(
                      padding: const EdgeInsets.all(16),
                      child: const Row(
                        children: [
                          CircleAvatar(
                            radius: 28,
                            backgroundColor: Colors.grey,
                            child: CircularProgressIndicator(color: Colors.white),
                          ),
                          SizedBox(width: 12),
                          Text("Loading...",
                              style: TextStyle(
                                  color: Colors.white70,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16)),
                        ],
                      ),
                    );
                  }
                  if (snapshot.hasError) {
                    return Container(
                      padding: const EdgeInsets.all(16),
                      child: const Row(
                        children: [
                          CircleAvatar(
                            radius: 28,
                            backgroundImage: AssetImage("assets/profile.jpg"),
                          ),
                          SizedBox(width: 12),
                          Text("Guest",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16)),
                        ],
                      ),
                    );
                  }
                  return Container(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 28,
                          backgroundImage: _profileImageUrl != null
                              ? (_profileImageUrl!.startsWith('http')
                              ? NetworkImage(_profileImageUrl!)
                              : AssetImage(_profileImageUrl!) as ImageProvider)
                              : const AssetImage("assets/profile.jpg")
                          as ImageProvider,
                          onBackgroundImageError: (_, __) => const AssetImage(
                            "assets/profile.jpg",
                          ) as ImageProvider,
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _username ?? 'Guest',
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "${_username != null ? '$_username@example.com' : 'guest@example.com'}",
                              style: const TextStyle(
                                  color: Colors.white70, fontSize: 13),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),

              const Divider(color: Colors.white30, thickness: 0.5),

              /// Menu Items
              drawerItem(Icons.home, "Home", () {
                Navigator.pushReplacement(
                    context, MaterialPageRoute(builder: (context) => const Homepage()));
              }),
              drawerItem(Icons.book, "Completed Books", () {
                Navigator.pushReplacement(
                    context, MaterialPageRoute(builder: (context) => const Completedbook()));
              }),
              drawerItem(Icons.favorite, "Favorites", () {
                Navigator.push(
                    context, MaterialPageRoute(builder: (context) => const Favouriates()));
              }),
              drawerItem(Icons.settings, "Settings", () {
                Navigator.push(
                    context, MaterialPageRoute(builder: (context) => const SettingsPage()));
              }),
              const Spacer(),

              /// Logout at bottom
              drawerItem(Icons.logout, "Logout", () {
                Navigator.pop(context); // Close the drawer
                widget.onLogout(); // Call the logout callback
              }, isLogout: true),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget drawerItem(IconData icon, String title, VoidCallback onTap,
      {bool isLogout = false}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: isLogout ? Colors.red.withOpacity(0.2) : Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, color: isLogout ? Colors.redAccent : Colors.white),
            const SizedBox(width: 16),
            Text(
              title,
              style: TextStyle(
                color: isLogout ? Colors.redAccent : Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}