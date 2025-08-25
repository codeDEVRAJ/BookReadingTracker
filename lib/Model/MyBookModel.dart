class BookImpName{
 static final String id ="id";
 static final String username = "username";
 static final String password= "password";
 static final String bookname ="bookname";
 static final String page = "page";
 static final String createdAt ="createdAt";
 static final String goal = "goal";
 static final String review = "review";
 static final String Tablename ="books";
 static final String ReadPro = "ReadPro";
 static final List<String> values = [id , username , password , bookname , page , createdAt , goal , ReadPro];


}

class booksModel{
 final int? id;
 final String username;
 final String password;
 final String bookname;
 final int page;
 final String review;
 final DateTime goal;
 final double ReadPro;
 final DateTime createdAt;


 booksModel({
  this.id,
     required this.username,
  required this.password,
     required this.bookname,
     required this.page,
     required this.goal,
     required this.ReadPro,
     required this.createdAt,
  required this.review


 });

 static booksModel fromJson(Map<String, Object?> json ){
  return booksModel(
   id: json[BookImpName.id] as int?,
      username: json[BookImpName.username] as String,
      password: json[BookImpName.password] as String,
      bookname: json[BookImpName.bookname] as String,
      page: json[BookImpName.page] as int,
      ReadPro: json[BookImpName.ReadPro] as double,

      goal: DateTime.parse(json[BookImpName.goal] as String),
      createdAt: DateTime.parse(json[BookImpName.createdAt] as String),

      review: json[BookImpName.review] as String);
 }
 Map<String , Object?> toJson(){
  return{
   BookImpName.id : id,
   BookImpName.bookname : bookname,
   BookImpName.username : username,
   BookImpName.password : password,
   BookImpName.page : page,
   BookImpName.ReadPro: ReadPro,
   BookImpName.createdAt : createdAt.toIso8601String() ,
   BookImpName.review : review,
   BookImpName.goal : goal.toIso8601String(),


  };
 }
}
//
// String password,
//     String bookname,
// String page,
//     int readPro,       // use 0 or 1
// String goal,
//     String createdAt