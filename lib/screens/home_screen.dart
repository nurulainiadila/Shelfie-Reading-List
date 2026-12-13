import 'package:flutter/material.dart';
import '../models/book.dart';
import '../widgets/book_card.dart';
import 'book_details_screen.dart';
import 'add_book_screen.dart';
import 'profile_screen.dart'; 
import 'edit_book_screen.dart';

class HomeScreen extends StatefulWidget {
  final List<Book> books;
  final String displayName; 
  final int avatarIndex; 
  final Future<void> Function(List<Book> updatedBooks) onBooksChanged;

  const HomeScreen({
    super.key,
    required this.books,
    required this.displayName, 
    required this.avatarIndex, 
    required this.onBooksChanged,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _searchQuery = '';
  String _selectedStatus = 'All';

  final List<String> _statuses = ['All', 'To Read', 'Reading', 'Done'];

  List<Book> get _filteredBooks {
    return widget.books.where((book) {
      final matchesStatus =
          _selectedStatus == 'All' || book.status == _selectedStatus;
      final matchesSearch =
          book.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          book.author.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesStatus && matchesSearch;
    }).toList();
  }

  void _openBookDetails(Book book) {
    final initialIndex = widget.books.indexOf(book);
    if (initialIndex == -1) return;

    String previousStatus =
        book.status.toLowerCase() == 'done' ? 'Reading' : book.status;

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => StatefulBuilder(
          builder: (detailsContext, setDetailsState) {
            final currentIndex = widget.books.indexOf(book);
            final currentBook =
                currentIndex != -1 ? widget.books[currentIndex] : book;

            return BookDetailsScreen(
              book: currentBook,
              onMarkAsDone: () async {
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

                final updatedList = List<Book>.from(widget.books);
                if (currentIndex != -1) {
                  updatedList[currentIndex] = updatedBook;
                }

                await widget.onBooksChanged(updatedList);
                book = updatedBook;
                setDetailsState(() {});
              },
              onEdit: () async {
              final updatedBook = await Navigator.of(detailsContext).push<Book>(
                MaterialPageRoute(
                  builder: (_) => EditBookScreen(book: currentBook),
                ),
              );
              if (updatedBook == null || !mounted) return; // user pressed back

              // So "Undo done" goes back to the right status
              if (updatedBook.status == 'Done' && currentBook.status != 'Done') {
                previousStatus = currentBook.status;
              }

              final updatedList = List<Book>.from(widget.books);
              if (currentIndex != -1) {
                updatedList[currentIndex] = updatedBook;
              }
              await widget.onBooksChanged(updatedList);

              book = updatedBook;
              if (detailsContext.mounted) setDetailsState(() {});
            },
              onDelete: () async {
                final updatedList = List<Book>.from(widget.books);
                if (currentIndex != -1) {
                  updatedList.removeAt(currentIndex);
                }
                await widget.onBooksChanged(updatedList);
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
    final currentAvatar = profileAvatars[
        widget.avatarIndex.clamp(0, profileAvatars.length - 1)]; 

    return Scaffold(
      backgroundColor: const Color(0xFFFAF6F0),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Header (now reflects saved displayName and avatar)
              Row(
                children: [
                  CircleAvatar( 
                    radius: 22,
                    backgroundColor: currentAvatar.bgColor,
                    child: Icon(
                      currentAvatar.icon,
                      color: currentAvatar.iconColor,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hi, ${widget.displayName}!', 
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF7A746E),
                        ),
                      ),
                      const Text(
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

      // 6. Floating Action Button
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final Book? newBook = await Navigator.push<Book>(
            context,
            MaterialPageRoute(builder: (_) => const AddBookScreen()),
          );
          if (newBook != null) {
            final updatedList = [...widget.books, newBook];
            await widget.onBooksChanged(updatedList);
          }
        },
        backgroundColor: const Color(0xFFE25845),
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
    );
  }
}