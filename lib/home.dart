import 'package:book_reading_tracker/BookView.dart';
import 'package:flutter/material.dart';

import 'Sidemenu.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  GlobalKey<ScaffoldState> _drawerkey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawerEnableOpenDragGesture: true,
      key: _drawerkey,
      drawer: Sidemenu(),
      backgroundColor: Colors.black, // dark base
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            decoration: BoxDecoration(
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
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.grey[900], // dark gray background
                  ),
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 19  ,vertical: 5),
                    child: Row(
                      children: [

                        Expanded(
                          child: TextField(

                          cursorColor: Colors.orangeAccent,
                          style: const TextStyle(color: Colors.white),
                          textInputAction: TextInputAction.search,
                          decoration: InputDecoration(
                            prefixIcon: InkWell(
                              onTap: (){
                                _drawerkey.currentState!.openDrawer();

                              },
                                child: Icon( Icons.menu_outlined ,
                                  color: Colors.white ,
                                  size: 24 ,) ),
                            border: InputBorder.none,
                            hintText: "Search Books",

                            hintStyle: TextStyle(
                              color: Colors.grey[500], // better contrast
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

                // 📌 Section title
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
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

                // 📌 Divider + Example Book Card
                Divider(color: Colors.white.withOpacity(0.3), thickness: 0.5),
                Padding(padding: EdgeInsets.all(12) ,
                child: Text("Wishlist" , style: TextStyle(color: Colors.redAccent , fontWeight: FontWeight.bold , fontSize: 22),),),
                WishListBook(),
                Divider(color: Colors.white.withOpacity(0.3), thickness: 0.5),
                Padding(padding: EdgeInsets.all(12) ,
                  child: Text("Completed books" , style: TextStyle(color: Colors.yellowAccent , fontWeight: FontWeight.bold , fontSize: 22),),),
                  CompletedBook(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget ShowOnGoingBook() {
    return ListView.builder(
      itemCount: 5,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => Bookviews()));
            // TODO: open book details/update page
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
                    children: const [
                      Align(
                        alignment: Alignment.topRight,
                        child: Text(
                          "Ongoing",
                          style: TextStyle(
                              color: Colors.greenAccent,
                              fontWeight: FontWeight.bold,
                              fontSize: 13),
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Book Title",
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Pages : 350",
                        style: TextStyle(
                            color: Colors.blueGrey,
                            fontSize: 12,
                            fontStyle: FontStyle.italic),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Goal: Complete by 20 Sep",
                        style: TextStyle(
                            color: Colors.blueGrey,
                            fontSize: 12,
                            fontStyle: FontStyle.italic),
                      ),
                      SizedBox(height: 10,),
                      LinearProgressIndicator(
                        value: 0.4,
                        backgroundColor: Colors.white24,
                        color:Colors.orangeAccent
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

  Widget WishListBook(){
    return ListView.builder(
      itemCount: 5,
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        itemBuilder: (context , index){
          return InkWell(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[850],
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                // crossAxisAlignment: CrossAxisAlignment.start,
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

                      children: const [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                         children: [ Text("WishList", style: TextStyle(color: Colors.redAccent , fontWeight: FontWeight.bold , fontSize: 18),),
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
                        Text("Author : ******" ,
                          style: TextStyle(color: Colors.blueGrey ,
                              fontSize: 12 ,
                              fontWeight: FontWeight.normal),

                        )


                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }

      );
  }
  Widget CompletedBook(){
   return ListView.builder(
     shrinkWrap: true,
       physics: NeverScrollableScrollPhysics(),
       itemCount: 5,
       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
       itemBuilder: (context , index){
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
                 SizedBox(width: 16,),
                 Expanded(
                   child : Column(
                     crossAxisAlignment: CrossAxisAlignment.start,
                     children: [
                       Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                         children: [
                           Text("Completed Books " , style: TextStyle(color: Colors.yellowAccent , fontSize: 12, fontWeight: FontWeight.bold),),
                         ],
                       ),

                   Text("Book Name" , style: TextStyle(color: Colors.white , fontWeight: FontWeight.bold , fontSize: 18),),
                       SizedBox(height: 8,),
                       Text("Author : ******" , style: TextStyle(color: Colors.blueGrey , fontSize: 12 ,
                           fontWeight: FontWeight.normal),),
                       SizedBox(height: 10,),
                       Text("Pages" , style: TextStyle(color: Colors.blueGrey ,
                           fontSize: 12 ,
                           fontWeight: FontWeight.normal),),
                       SizedBox(height: 8,),
                       LinearProgressIndicator(
                         value: 1.0,
                         color: Colors.green,
                         backgroundColor: Colors.white24,
                       )

                     ],
                   )

                 )
       ]
         ),
         ),
         );
   });
  }
}
