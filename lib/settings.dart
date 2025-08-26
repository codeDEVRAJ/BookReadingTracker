import 'package:flutter/material.dart';
class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(

        elevation: 0,
        iconTheme: IconThemeData(
          color: Colors.white
        ),
        title: Text("Settings" , style: TextStyle(
          color: Colors.white,
          fontSize: 21 ,
          fontWeight: FontWeight.bold
        ),),
        leading: IconButton(
          icon: const Icon(Icons.menu ,), // 👈 arrow ki jagah menu icon
          onPressed: () {
            Navigator.pop(context); // back karne ka kaam same rakha
          },
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.black , Colors.grey,
              ]
            )
          ),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(
          child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [Colors.black87 , Colors.black26] ,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ) ,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black54,
                    blurRadius: 6,
                    offset: Offset(0, 4)
                  ) ,
            
            
                ] ,
            
              ),
                child:ListView(
                  children: [
                    ListTile(
                      leading: Icon(Icons.delete_forever , color: Colors.red,),
                      title: const Text("Delete All Data" , style: TextStyle(color: Colors.white),),
            
                      onTap: (){
                        showDialog(context: context, builder: (context) => AlertDialog(
                          title: Text("Confirm Delete"),
                          content: Text("Are you sure you want to delete your all data? This cannot be undone "),
                          actions: [
                            TextButton(onPressed: (){Navigator.pop(context);}, child: Text("Cancel")),
                            ElevatedButton(onPressed: (){}, child:Text("Delete") ,
                            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),)
                          ],
                        ));
                      },
                    ) , 
                    Divider(color: Colors.white.withOpacity(0.2),) , 
                    ListTile(
                      leading: Icon(Icons.verified_user , color: Colors.white,),
                      title: Text("Version : 1.0.0" , style: TextStyle(color: Colors.white),),
                      onTap: (){
                        showDialog(context: context, builder: (context)=> AlertDialog(
                          title: Text("Version " ),

                          content: Text("1.0.0"),
                          actions: [
                            ElevatedButton(onPressed: (){
                              Navigator.pop(context);
                            }, child: Text("Done",
                              style: TextStyle(color: Colors.white ,),
                            ) , style: ElevatedButton.styleFrom(backgroundColor: Colors.black),)
                          ],
                        ));
                      },
                    ),
                 Divider(color: Colors.white.withOpacity(0.2),),

                    // Developer Info
                    ListTile(
                      leading: const Icon(Icons.info_outline , color: Colors.white,),
                      title: const Text("Developer Info" , style: TextStyle(color: Colors.white ),),
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            title: const Text("Developer Info"),
                            content: const Text(
                              "Developed by: Devraj Honmane\n\n"
                                  "Contact: devrajhonmane@gmail.com",
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(ctx),
                                child: const Text("Close"),
                              ),
                            ],
                          ),
                        );
                      },
                    ),


                  ],
                ) ,
              
            
            
    
          ))

    );
  }
}
