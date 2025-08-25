import 'package:book_reading_tracker/loginPage.dart';
import 'package:flutter/material.dart';
import 'package:book_reading_tracker/Services/db.dart';

class Signinpage extends StatefulWidget {
  const Signinpage({super.key});

  @override
  State<Signinpage> createState() => _SigninpageState();
}

class _SigninpageState extends State<Signinpage> {
  var usernameCont = TextEditingController();
  var passCont = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/bookAppBackground.jpg"),
              fit: BoxFit.cover,
              colorFilter: ColorFilter.mode(
                Colors.black54, // darkens background for readability
                BlendMode.darken,
              ),
            ),
          ),
          child: Center(
            child: Card(
              margin: const EdgeInsets.all(24),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              elevation: 10,
              color: Colors.white.withOpacity(0.85), // transparent glass-like
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min, // keeps card compact
                  children: [
                    Text(
                      "Sign Up",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue.shade800,
                      ),
                    ),
                    const SizedBox(height: 20),
                    TextField(
                      controller: usernameCont,
                      decoration: InputDecoration(
                        labelText: "Username",
                        prefixIcon: Icon(Icons.person, color: Colors.blue.shade700),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    TextField(
                      controller: passCont,
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: "Password",
                        prefixIcon: Icon(Icons.lock, color: Colors.blue.shade700),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    ElevatedButton(
                      child: Text("Register"),
                      onPressed: () async {
                        String name = usernameCont.text.trim();
                        String pass = passCont.text.trim();

                        try {
                          if (name.isEmpty || pass.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("Fill all the fields"))
                            );
                          } else {
                            // Check if username already exists
                            bool exists = await BooksDataBase.instance.userExists(name);
                            if (exists) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text("Username already exists"))
                              );
                              return;
                            }

                            try {
                              await BooksDataBase.instance.insertUser(name, pass);

                              ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text("Registration successful! Please login."))
                              );

                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(builder: (context) => Loginpage()),
                              );
                            } catch (e) {
                              print(e);
                              ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text("Something went wrong: $e"))
                              );
                            }
                          }
                        } catch (e) {
                          debugPrint(e.toString());
                        }
                      },
                    ),
                    const SizedBox(height: 20),
                    InkWell(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => Loginpage()),
                        );
                      },
                      child: Text(
                        "Already have an account? Click Here",
                        style: TextStyle(
                          color: Colors.blueAccent,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
