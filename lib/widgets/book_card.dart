import 'package:flutter/material.dart';
import '../models/book.dart';

class BookCard extends StatelessWidget {
  final Book book;
  final VoidCallback onTap;

  const BookCard({
    super.key,
    required this.book,
    required this.onTap,
  });

  // Helper for status badge colors
  Color _getStatusBgColor(String status) {
    switch (status) {
      case 'Reading':
        return const Color(0xFFFFF3CD); // Soft yellow
      case 'Done':
        return const Color(0xFFD1E7DD); // Soft green
      case 'To Read':
      default:
        return const Color(0xFFDCE8FA); // Soft blue
    }
  }

  Color _getStatusTextColor(String status) {
    switch (status) {
      case 'Reading':
        return const Color(0xFF997404);
      case 'Done':
        return const Color(0xFF0F5132);
      case 'To Read':
      default:
        return const Color(0xFF1E4E8C);
    }
  }

  // Helper for pastel book icon color based on genre
  Color _getBookIconColor(String genre) {
    switch (genre.toLowerCase()) {
      case 'fiction':
        return const Color(0xFF7CA982); // Sage green
      case 'biography':
        return const Color(0xFFE07A5F); // Coral
      case 'self-help':
        return const Color(0xFF7FA6C4); // Dusty blue
      case 'sci-fi':
        return const Color(0xFF9D8DF1); // Soft purple
      default:
        return const Color(0xFFD4A373); // Warm tan
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0D000000),
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Pastel Book Icon Placeholder
            Container(
              width: 54,
              height: 74,
              decoration: BoxDecoration(
                color: _getBookIconColor(book.genre),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.menu_book_rounded,
                color: Colors.white,
                size: 28,
              ),
            ),
            const SizedBox(width: 14),

            // Title, Author, Genre
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    book.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D2A26),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    book.author,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF7A746E),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3ECE2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      book.genre,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF5C554E),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Status Badge (Extension E8)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: _getStatusBgColor(book.status),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                book.status,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: _getStatusTextColor(book.status),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}