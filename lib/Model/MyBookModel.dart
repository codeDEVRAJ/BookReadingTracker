

class BookImpName {
 static late final String id = "id";
 static final String username = "username";
 static final String url = "url";
 static final String password = "password";
 static final String bookname = "bookname";
 static final String page = "page";
 static final String createdAt = "createdAt";
 static final String goal = "goal";
 static final String review = "review";
 static final String Tablename = "books";
 static final String ReadPro = "ReadPro";

 static final List<String> values = [
  id,
  username,
  password,
  bookname,
  url,
  page,
  createdAt,
  goal,
  ReadPro,
  review,
 ];
}

class booksModel {
 final int? id;
 final String username;
 final String? url;
 final String password;
 final String bookname;
 final int page;
 final String review;
 final DateTime goal;
 late final double ReadPro;
 final DateTime createdAt;

 booksModel({
  this.id,
  required this.username,
  required this.url,
  required this.password,
  required this.bookname,
  required this.page,
  required this.goal,
  required this.ReadPro,
  required this.createdAt,
  required this.review,
 });

 booksModel copy({
  int? id,
  String? bookname,
  String? password,
  String? username,
  String? url,
  String? review,
  double? ReadPro,
  int? page,
  DateTime? createdAt,
  DateTime? goal,
 }) {
  return booksModel(
   id: id ?? this.id,
   username: username ?? this.username,
   password: password ?? this.password,
   url: url ?? this.url,
   bookname: bookname ?? this.bookname,
   page: page ?? this.page,
   goal: goal ?? this.goal,
   ReadPro: ReadPro ?? this.ReadPro,
   createdAt: createdAt ?? this.createdAt,
   review: review ?? this.review,
  );
 }

 static booksModel fromJson(Map<String, Object?> json) {
  return booksModel(
   id: json[BookImpName.id] as int?,
   username: json[BookImpName.username] as String,
   url: json[BookImpName.url] as String?,
   password: json[BookImpName.password] as String,
   bookname: json[BookImpName.bookname] as String,
   page: json[BookImpName.page] as int,
   ReadPro: (json[BookImpName.ReadPro] as num).toDouble(),
   goal: DateTime.parse(json[BookImpName.goal] as String),
   createdAt: DateTime.parse(json[BookImpName.createdAt] as String),
   review: json[BookImpName.review] as String,
  );
 }

 Map<String, Object?> toJson() {
  return {
   BookImpName.id: id,
   BookImpName.bookname: bookname,
   BookImpName.username: username,
   BookImpName.url: url,
   BookImpName.password: password,
   BookImpName.page: page,
   BookImpName.ReadPro: ReadPro,
   BookImpName.createdAt: createdAt.toIso8601String(),
   BookImpName.review: review,
   BookImpName.goal: goal.toIso8601String(),
  };
 }
}
