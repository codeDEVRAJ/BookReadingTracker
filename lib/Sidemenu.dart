import 'package:book_reading_tracker/Favouriates.dart';
import 'package:book_reading_tracker/settings.dart';
import 'package:flutter/material.dart';

class Sidemenu extends StatefulWidget {
  const Sidemenu({super.key});

  @override
  State<Sidemenu> createState() => _SidemenuState();
}

class _SidemenuState extends State<Sidemenu> {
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
              Container(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 28,
                      backgroundImage: AssetImage("assets/profile.jpg"), // replace with your image
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text("Devraj Honmane",
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16)),
                        SizedBox(height: 4),
                        Text("devraj@example.com",
                            style: TextStyle(
                                color: Colors.white70, fontSize: 13)),
                      ],
                    )
                  ],
                ),
              ),

              const Divider(color: Colors.white30, thickness: 0.5),

              /// Menu Items
              drawerItem(Icons.home, "Home", () {
                Navigator.pop(context);
              }),
              drawerItem(Icons.book, "Completed Books", () {

              }),
              drawerItem(Icons.favorite, "Favorites", () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => Favouriates()));
              }),
              drawerItem(Icons.settings, "Settings", () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=> SettingsPage()));
              }),
              const Spacer(),

              /// Logout at bottom
              drawerItem(Icons.logout, "Logout", () {
                // Add logout logic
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
