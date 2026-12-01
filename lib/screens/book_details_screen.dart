import 'package:flutter/material.dart';
import 'package:shelfie/models/book.dart';

class BookDetailsScreen extends StatelessWidget {
  final Book book;
  final VoidCallback? onMarkAsDone;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const BookDetailsScreen({
    super.key,
    required this.book,
    this.onMarkAsDone,
    this.onEdit,
    this.onDelete,
  });

  bool get _isDone => book.status.toLowerCase() == 'done';

  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: const Color(0xFFFFFDFA),
        title: const Text(
          'Delete Book?',
          style: TextStyle(color: Color(0xFF2D2A26), fontWeight: FontWeight.w700),
        ),
        content: Text(
          'Are you sure you want to remove "${book.title}" from your reading list?',
          style: const TextStyle(color: Color(0xFF2D2A26)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text(
              'Cancel',
              style: TextStyle(color: Color(0xFF9E968E)),
            ),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFE25845),
              foregroundColor: Colors.white,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      onDelete?.call();
      if (context.mounted) {
        Navigator.pop(context, true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF6F0),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
          children: [
            _topBar(context),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFFFFFDFA),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text(
                        'Book details',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF2D2A26),
                        ),
                      ),
                      const Spacer(),
                      BookStatusBadge(status: book.status),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _BookCoverBanner(
                    title: book.title,
                    author: book.author,
                  ),
                  const SizedBox(height: 18),
                  Text(
                    book.title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF2D2A26),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    book.author,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF9E968E),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _DetailRow(
                    icon: Icons.category_rounded,
                    label: 'Genre: ${book.genre}',
                  ),
                  const SizedBox(height: 10),
                  _DetailRow(
                    icon: Icons.format_list_numbered_rounded,
                    label: '${book.pages} pages',
                  ),
                  const SizedBox(height: 10),
                  _DetailRow(
                    icon: Icons.notes_rounded,
                    label: book.description.isEmpty
                        ? 'Description: no description added'
                        : book.description,
                  ),
                  const SizedBox(height: 10),
                  _DetailRow(
                    icon: Icons.edit_note_rounded,
                    label: book.note.isEmpty
                        ? 'Note: no note added'
                        : 'Note: ${book.note}',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 54,
              child: ElevatedButton(
                onPressed: onMarkAsDone,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _isDone
                      ? const Color(0xFF9E968E)
                      : const Color(0xFFE25845),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: Text(
                  _isDone ? 'Undo done' : 'Mark as done',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: OutlinedButton.icon(
                      onPressed: onEdit,
                      icon: const Icon(Icons.edit_rounded, size: 18),
                      label: const Text('Edit'),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: const Color(0xFFFFFDFA),
                        foregroundColor: const Color(0xFF2D2A26),
                        side: BorderSide.none,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: OutlinedButton.icon(
                      onPressed: () => _confirmDelete(context),
                      icon: const Icon(Icons.delete_rounded, size: 18),
                      label: const Text('Delete'),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: const Color(0xFFFFFDFA),
                        foregroundColor: const Color(0xFFE25845),
                        side: BorderSide.none,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _topBar(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: () => Navigator.of(context).maybePop(),
          borderRadius: BorderRadius.circular(22),
          child: Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: Color(0xFFFFFDFA),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 18,
              color: Color(0xFF2D2A26),
            ),
          ),
        ),
        const Expanded(
          child: Text(
            'Book details',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: Color(0xFF2D2A26),
            ),
          ),
        ),
        const SizedBox(width: 44),
      ],
    );
  }
}

class _CoverPalette {
  final Color cover;
  final Color spine;
  final Color titleColor;

  const _CoverPalette({
    required this.cover,
    required this.spine,
    required this.titleColor,
  });
}

const _coverPalettes = [
  _CoverPalette(
    cover: Color(0xFF2E7F8C),
    spine: Color(0xFF205E68),
    titleColor: Color(0xFFFFF3B0),
  ),
  _CoverPalette(
    cover: Color(0xFFE25845),
    spine: Color(0xFFB53E2E),
    titleColor: Color(0xFFFFF8E7),
  ),
  _CoverPalette(
    cover: Color(0xFF6C5B9B),
    spine: Color(0xFF4F4078),
    titleColor: Color(0xFFFFE8A3),
  ),
  _CoverPalette(
    cover: Color(0xFF3A7D5C),
    spine: Color(0xFF285B42),
    titleColor: Color(0xFFFFF3B0),
  ),
  _CoverPalette(
    cover: Color(0xFF2F5D8A),
    spine: Color(0xFF1F4163),
    titleColor: Color(0xFFFFE599),
  ),
  _CoverPalette(
    cover: Color(0xFFC86D44),
    spine: Color(0xFF9C4F2D),
    titleColor: Color(0xFFFFF8E7),
  ),
];

_CoverPalette _paletteForBook(String title, String author) {
  final seed = '$title|$author';
  var hash = 0;
  for (final codeUnit in seed.codeUnits) {
    hash = (hash * 31 + codeUnit) & 0x7fffffff;
  }
  return _coverPalettes[hash % _coverPalettes.length];
}

class _BookCoverBanner extends StatelessWidget {
  final String title;
  final String author;

  const _BookCoverBanner({
    required this.title,
    required this.author,
  });

  @override
  Widget build(BuildContext context) {
    final palette = _paletteForBook(title, author);
    const bookRadius = BorderRadius.only(
      topLeft: Radius.circular(12),
      bottomLeft: Radius.circular(12),
      topRight: Radius.circular(6),
      bottomRight: Radius.circular(6),
    );

    return Container(
      height: 210,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFF4A261),
            Color(0xFFE9575E),
            Color(0xFF8E6BBF),
            Color(0xFF3FA7A0),
          ],
        ),
      ),
      alignment: Alignment.center,
      child: Container(
        width: 124,
        height: 162,
        decoration: BoxDecoration(
          color: palette.cover,
          borderRadius: bookRadius,
          boxShadow: const [
            BoxShadow(
              color: Color(0x40000000),
              blurRadius: 16,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: bookRadius,
          child: Row(
            children: [
              Container(
                width: 14,
                color: palette.spine,
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(10, 16, 12, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          title.isEmpty ? 'Your title' : title,
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: palette.titleColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            height: 1.15,
                          ),
                        ),
                      ),
                      Text(
                        author.isEmpty ? 'Author' : author,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;

  const _DetailRow({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 19, color: const Color(0xFFE25845)),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 15,
              color: Color(0xFF2D2A26),
            ),
          ),
        ),
      ],
    );
  }
}

class BookStatusBadge extends StatelessWidget {
  final String status;

  const BookStatusBadge({super.key, required this.status});

  Color _getStatusBgColor(String status) {
    switch (status.toLowerCase()) {
      case 'reading':
        return const Color(0xFFFFF3CD);
      case 'done':
        return const Color(0xFFD1E7DD);
      case 'to read':
      default:
        return const Color(0xFFDCE8FA);
    }
  }

  Color _getStatusTextColor(String status) {
    switch (status.toLowerCase()) {
      case 'reading':
        return const Color(0xFF997404);
      case 'done':
        return const Color(0xFF0F5132);
      case 'to read':
      default:
        return const Color(0xFF1E4E8C);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: _getStatusBgColor(status),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: _getStatusTextColor(status),
          fontWeight: FontWeight.w700,
          fontSize: 13,
        ),
      ),
    );
  }
}