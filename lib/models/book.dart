class Book {
  final String title;
  final String author;
  final String description;
  final String genre;
  final String status; // 'To Read', 'Reading', 'Done'
  final int pages;
  final String note;

  Book({
    required this.title,
    required this.author,
    required this.description,
    required this.genre,
    required this.status,
    required this.pages,
    required this.note,
  });

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'author': author,
      'description': description,
      'genre': genre,
      'status': status,
      'pages': pages,
      'note': note,
    };
  }

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      title: json['title'] as String? ?? '',
      author: json['author'] as String? ?? '',
      description: json['description'] as String? ?? '',
      genre: json['genre'] as String? ?? '',
      status: json['status'] as String? ?? 'To Read',
      pages: (json['pages'] as num?)?.toInt() ?? 0,
      note: json['note'] as String? ?? '',
    );
  }
}

// Dummy data for Milestone 1
final List<Book> dummyBooks = [
  Book(
    title: 'The Midnight Library',
    author: 'Matt Haig',
    description: 'Between life and death there is a library filled with infinite lives.',
    genre: 'Fiction',
    status: 'Reading',
    pages: 304,
    note: 'Really enjoying chapter 5 so far.',
  ),
  Book(
    title: 'Educated',
    author: 'Tara Westover',
    description: 'A memoir about a woman who leaves her survivalist family to pursue education.',
    genre: 'Biography',
    status: 'To Read',
    pages: 352,
    note: 'Recommended by a friend.',
  ),
  Book(
    title: 'Atomic Habits',
    author: 'James Clear',
    description: 'An easy and proven way to build good habits and break bad ones.',
    genre: 'Self-Help',
    status: 'Done',
    pages: 320,
    note: 'Great practical tips for daily routines.',
  ),
  Book(
    title: 'Dune',
    author: 'Frank Herbert',
    description: 'A sci-fi epic set on the desert planet Arrakis.',
    genre: 'Sci-Fi',
    status: 'To Read',
    pages: 688,
    note: 'Start during semester break.',
  ),
];