class BookImpName {
 static const String Tablename = 'Books';
 static const String id = 'id';
 static const String username = 'username';
 static const String password = 'password';
 static const String bookname = 'bookname';
 static const String url = 'url';
 static const String page = 'page';
 static const String review = 'review';
 static const String goal = 'goal';
 static const String ReadPro = 'ReadPro';
 static const String createdAt = 'createdAt';
 static const String status = 'status';
 static const String isWishlisted = 'isWishlisted';
}

class booksModel {
 final int? id;
 final String username;
 final String password;
 final String? bookname;
 final String? url;
 final int? page;
 final String? review;
 final DateTime? goal;
 final double? ReadPro;
 final DateTime? createdAt;
 final String? status;
 final bool isWishlisted;

 booksModel({
  this.id,
  required this.username,
  required this.password,
  this.bookname,
  this.url,
  this.page,
  this.review,
  this.goal,
  this.ReadPro,
  this.createdAt,
  this.status = 'wishlist',
  this.isWishlisted = false,
 });

 booksModel copy({
  int? id,
  String? username,
  String? password,
  String? bookname,
  String? url,
  int? page,
  String? review,
  DateTime? goal,
  double? ReadPro,
  DateTime? createdAt,
  String? status,
  bool? isWishlisted,
 }) =>
     booksModel(
      id: id ?? this.id,
      username: username ?? this.username,
      password: password ?? this.password,
      bookname: bookname ?? this.bookname,
      url: url ?? this.url,
      page: page ?? this.page,
      review: review ?? this.review,
      goal: goal ?? this.goal,
      ReadPro: ReadPro ?? this.ReadPro,
      createdAt: createdAt ?? this.createdAt,
      status: status ?? this.status,
      isWishlisted: isWishlisted ?? this.isWishlisted,
     );

 Map<String, Object?> toJson() => {
  BookImpName.id: id,
  BookImpName.username: username,
  BookImpName.password: password,
  BookImpName.bookname: bookname,
  BookImpName.url: url,
  BookImpName.page: page,
  BookImpName.review: review,
  BookImpName.goal: goal?.toIso8601String(),
  BookImpName.ReadPro: ReadPro,
  BookImpName.createdAt: createdAt?.toIso8601String(),
  BookImpName.status: status,
  BookImpName.isWishlisted: isWishlisted ? 1 : 0,
 };

 static booksModel fromJson(Map<String, Object?> json) => booksModel(
  id: json[BookImpName.id] as int?,
  username: json[BookImpName.username] as String,
  password: json[BookImpName.password] as String,
  bookname: json[BookImpName.bookname] as String?,
  url: json[BookImpName.url] as String?,
  page: json[BookImpName.page] as int?,
  review: json[BookImpName.review] as String?,
  goal: json[BookImpName.goal] == null
      ? null
      : DateTime.parse(json[BookImpName.goal] as String),
  ReadPro: json[BookImpName.ReadPro] as double?,
  createdAt: json[BookImpName.createdAt] == null
      ? null
      : DateTime.parse(json[BookImpName.createdAt] as String),
  status: json[BookImpName.status] as String? ?? 'wishlist',
  isWishlisted: (json[BookImpName.isWishlisted] as int? ?? 0) == 1,
 );
}