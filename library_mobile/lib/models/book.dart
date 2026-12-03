class Book {
  const Book({
    required this.id,
    required this.title,
    required this.author,
    required this.category,
    required this.isbn,
    required this.copies,
  });

  final int id;
  final String title;
  final String author;
  final String category;
  final String isbn;
  final int copies;

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'] as int,
      title: json['title'] as String,
      author: json['author'] as String,
      category: json['category'] as String,
      isbn: json['isbn'] as String? ?? '',
      copies: json['copies'] as int,
    );
  }
}

class BookDraft {
  const BookDraft({
    required this.title,
    required this.author,
    required this.category,
    required this.isbn,
    required this.copies,
  });

  final String title;
  final String author;
  final String category;
  final String isbn;
  final int copies;

  Map<String, dynamic> toJson() => {
        'title': title,
        'author': author,
        'category': category,
        'isbn': isbn,
        'copies': copies,
      };
}
