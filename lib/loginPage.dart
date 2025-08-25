import 'package:book_reading_tracker/home.dart';
import 'package:book_reading_tracker/signInpage.dart';
import 'package:flutter/material.dart';
import 'package:book_reading_tracker/Services/db.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  var userNameCont = TextEditingController();
  var passContro = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            // Background with flip
            Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()..scale(-1.0, 1.0, 1.0), // flip horizontally
              child: Image.asset(
                "assets/bookAppBackground.jpg", // same as SignInPage
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
            ),

            // Optional dark overlay for readability
            Container(
              color: Colors.black.withOpacity(0.3),
            ),

            // Login Card
            Center(
              child: Card(
                color: Colors.white.withOpacity(0.9),
                elevation: 8,
                margin: const EdgeInsets.all(24),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextField(
                        controller: userNameCont,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.person, color: Colors.blueAccent),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          labelText: "Username",
                        ),
                      ),
                      const SizedBox(height: 20),
                      TextField(
                        controller: passContro,
                        obscureText: true,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.lock, color: Colors.blueAccent),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          labelText: "Password",
                        ),
                      ),
                      const SizedBox(height: 25),
                      ElevatedButton(



                        onPressed: () async {
                          String user = userNameCont.text.trim();
                          String pass = passContro.text.trim();

                          if(user.isEmpty || pass.isEmpty){
                            ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("Fill all the fields"))
                            );
                            return;
                          }

                          try {
                            bool isValid = await BooksDataBase.instance.LoginUser(user, pass);
                            if(isValid){
                              Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(builder: (context)=> Homepage())
                              );
                            }
                            else{
                              ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text("Invalid Username or Password"))
                              );
                            }
                          } catch(e) {
                            print(e);
                            ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("Login failed: $e"))
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueAccent,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                        ),
                        child: const Text("Login"),
                      ),
                      const SizedBox(height: 20),
                      InkWell(
                        onTap: (){


                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => const Signinpage()),
                          );
                        },
                        child: const Text(
                          "Didn't have an account ? Click Here",
                          style: TextStyle(color: Colors.blueAccent),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
