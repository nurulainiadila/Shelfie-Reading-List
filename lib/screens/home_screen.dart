import 'package:flutter/material.dart';
import '../models/book.dart';
import '../widgets/book_card.dart';
import 'book_details_screen.dart';
import 'add_book_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Book> _allBooks = List.from(dummyBooks);
  String _searchQuery = '';
  String _selectedStatus = 'All';

  final List<String> _statuses = ['All', 'To Read', 'Reading', 'Done'];

  // Filter books by search text and reading status
  List<Book> get _filteredBooks {
    return _allBooks.where((book) {
      final matchesStatus =
          _selectedStatus == 'All' || book.status == _selectedStatus;
      final matchesSearch =
          book.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          book.author.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesStatus && matchesSearch;
    }).toList();
  }

void _openBookDetails(Book book) {
    final initialIndex = _allBooks.indexOf(book);
    if (initialIndex == -1) return;

    // Remember the status before marking as 'Done' so Undo restores it accurately
    String previousStatus =
        book.status.toLowerCase() == 'done' ? 'Reading' : book.status;

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => StatefulBuilder(
          builder: (detailsContext, setDetailsState) {
            final currentIndex = _allBooks.indexOf(book);
            final currentBook =
                currentIndex != -1 ? _allBooks[currentIndex] : book;

            return BookDetailsScreen(
              book: currentBook,
              onMarkAsDone: () {
                final isCurrentlyDone =
                    currentBook.status.toLowerCase() == 'done';

                if (!isCurrentlyDone) {
                  previousStatus = currentBook.status;
                }

                final nextStatus = isCurrentlyDone ? previousStatus : 'Done';

                final updatedBook = Book(
                  title: currentBook.title,
                  author: currentBook.author,
                  description: currentBook.description,
                  genre: currentBook.genre,
                  status: nextStatus,
                  pages: currentBook.pages,
                  note: currentBook.note,
                );

                setState(() {
                  if (currentIndex != -1) {
                    _allBooks[currentIndex] = updatedBook;
                  }
                });
                book = updatedBook;
                setDetailsState(() {});
              },
              onEdit: () {
                // Hook up edit form navigation here for Week 9/10
                ScaffoldMessenger.of(detailsContext).showSnackBar(
                  SnackBar(
                    content: Text('Edit "${currentBook.title}"'),
                    duration: const Duration(seconds: 1),
                  ),
                );
              },
              onDelete: () {
                setState(() {
                  if (currentIndex != -1) {
                    _allBooks.removeAt(currentIndex);
                  }
                });
              },
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final books = _filteredBooks;

    return Scaffold(
      backgroundColor: const Color(0xFFFAF6F0), // Warm cream background
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Header
              Row(
                children: [
                  const CircleAvatar(
                    radius: 22,
                    backgroundColor: Color(0xFFE8DDD0),
                    child: Icon(Icons.person, color: Color(0xFF5C554E)),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Hi, Aini!',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF7A746E),
                        ),
                      ),
                      Text(
                        'Shelfie',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFE25845),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // 2. Search Bar
              TextField(
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search books...',
                  hintStyle: const TextStyle(color: Color(0xFF9E968E)),
                  prefixIcon: const Icon(Icons.search, color: Color(0xFF7A746E)),
                  filled: true,
                  fillColor: const Color(0xFFF3ECE2),
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // 3. Reading Status Filter Chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _statuses.map((status) {
                    final isSelected = _selectedStatus == status;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(status),
                        selected: isSelected,
                        onSelected: (_) {
                          setState(() {
                            _selectedStatus = status;
                          });
                        },
                        selectedColor: const Color(0xFFE25845),
                        backgroundColor: const Color(0xFFF3ECE2),
                        labelStyle: TextStyle(
                          color: isSelected
                              ? Colors.white
                              : const Color(0xFF5C554E),
                          fontWeight: FontWeight.w600,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                          side: BorderSide.none,
                        ),
                        showCheckmark: false,
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 20),

              // 4. Section Title & Book Count
              const Text(
                'My Reading List',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2D2A26),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '${books.length} ${books.length == 1 ? 'book' : 'books'}',
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF7A746E),
                ),
              ),
              const SizedBox(height: 14),

              // 5. Book List (or Empty State)
              Expanded(
                child: books.isEmpty
                    ? const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.menu_book_outlined,
                              size: 48,
                              color: Color(0xFFB8AFA6),
                            ),
                            SizedBox(height: 10),
                            Text(
                              'No books found',
                              style: TextStyle(
                                fontSize: 16,
                                color: Color(0xFF7A746E),
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        itemCount: books.length,
                        itemBuilder: (context, index) {
                          final book = books[index];
                          return BookCard(
                            book: book,
                            onTap: () => _openBookDetails(book),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),

      // 6. Floating Action Button for Maisarah's Add Book Screen
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final Book? newBook = await Navigator.push<Book>(
            context,
            MaterialPageRoute(builder: (_) => const AddBookScreen()),
          );
          if (newBook != null) {
            setState(() => _allBooks.add(newBook));
          }
        },
        backgroundColor: const Color(0xFFE25845),
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
    );
  }
}