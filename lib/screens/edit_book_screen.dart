import 'package:flutter/material.dart';
import '../models/book.dart';
import 'book_details_screen.dart' show BookCoverBanner;
/// Edit Book screen: edits an existing book.
/// Pops with the updated [Book] on save, or null if the user goes back.
class EditBookScreen extends StatefulWidget {
  final Book book;

  const EditBookScreen({super.key, required this.book});

  @override
  State<EditBookScreen> createState() => _EditBookScreenState();
}

// ---- Theme (same as AddBookScreen) ----
class _C {
  static const bg = Color(0xFFFAF6F0);
  static const card = Color(0xFFFFFDFA);
  static const field = Color(0xFFF3ECE2);
  static const coral = Color(0xFFE25845);
  static const text = Color(0xFF2D2A26);
  static const hint = Color(0xFF9E968E);
}

const _genres = [
  'Fiction',
  'Non-fiction',
  'Fantasy',
  'Sci-Fi',
  'Mystery',
  'Romance',
  'Biography',
  'Self-Help',
  'Classic',
  'Other',
];

// Must match the values used in book.dart
const _statuses = ['To Read', 'Reading', 'Done'];

class _EditBookScreenState extends State<EditBookScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _title;
  late final TextEditingController _author;
  late final TextEditingController _pages;
  late final TextEditingController _description;
  late final TextEditingController _note;

  late String _genre;
  late String _status;

  @override
  void initState() {
    super.initState();
    final book = widget.book;
    _title = TextEditingController(text: book.title);
    _author = TextEditingController(text: book.author);
    _pages = TextEditingController(text: book.pages.toString());
    _description = TextEditingController(text: book.description);
    _note = TextEditingController(text: book.note);
    _genre = book.genre;
    _status = book.status;
  }

  @override
  void dispose() {
    _title.dispose();
    _author.dispose();
    _pages.dispose();
    _description.dispose();
    _note.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final updated = Book(
      title: _title.text.trim(),
      author: _author.text.trim(),
      description: _description.text.trim(),
      genre: _genre,
      status: _status,
      pages: int.parse(_pages.text.trim()),
      note: _note.text.trim(),
    );
    Navigator.of(context).pop(updated);
  }

  InputDecoration _input(String label, IconData icon, {String? hint}) {
    OutlineInputBorder border(Color c, [double w = 0]) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: w == 0 ? BorderSide.none : BorderSide(color: c, width: w),
        );
    return InputDecoration(
      labelText: label,
      hintText: hint,
      labelStyle: const TextStyle(color: _C.hint),
      hintStyle: const TextStyle(color: _C.hint),
      prefixIcon: Icon(icon, color: _C.coral, size: 20),
      filled: true,
      fillColor: _C.field,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: border(_C.field),
      enabledBorder: border(_C.field),
      focusedBorder: border(_C.coral, 1.5),
      errorBorder: border(Colors.red.shade300, 1.5),
      focusedErrorBorder: border(Colors.red.shade400, 1.5),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Keep the book's current genre selectable even if it isn't in the list
    final genres = [
      ..._genres,
      if (!_genres.contains(widget.book.genre)) widget.book.genre,
    ];

    return Scaffold(
      backgroundColor: _C.bg,
      body: SafeArea(
        child: Form(
          key: _formKey,
          // SingleChildScrollView keeps every field built, so all of them
          // are validated even when scrolled off screen.
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _topBar(context),
                const SizedBox(height: 20),
                // Live preview, same cover as the details screen
                AnimatedBuilder(
                  animation: Listenable.merge([_title, _author]),
                  builder: (context, _) => BookCoverBanner(
                    title: _title.text.trim(),
                    author: _author.text.trim(),
                  ),
                ),
                const SizedBox(height: 20),
                _card(
                  title: 'Book info',
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _title,
                        textCapitalization: TextCapitalization.words,
                        textInputAction: TextInputAction.next,
                        style: const TextStyle(color: _C.text),
                        decoration: _input('Title', Icons.menu_book_rounded),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Enter the book title'
                            : null,
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _author,
                        textCapitalization: TextCapitalization.words,
                        textInputAction: TextInputAction.next,
                        style: const TextStyle(color: _C.text),
                        decoration: _input('Author', Icons.person_rounded),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Enter the author'
                            : null,
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _pages,
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.next,
                        style: const TextStyle(color: _C.text),
                        decoration: _input(
                            'Pages', Icons.format_list_numbered_rounded),
                        validator: (v) {
                          final n = int.tryParse((v ?? '').trim());
                          if (n == null || n <= 0) return 'Enter a page count';
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                _card(
                  title: 'Genre',
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: genres
                        .map((g) => _chip(
                              g,
                              selected: _genre == g,
                              onTap: () => setState(() => _genre = g),
                            ))
                        .toList(),
                  ),
                ),
                const SizedBox(height: 16),
                _card(
                  title: 'Reading status',
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _statuses
                        .map((s) => _chip(
                              s,
                              selected: _status == s,
                              onTap: () => setState(() => _status = s),
                            ))
                        .toList(),
                  ),
                ),
                const SizedBox(height: 16),
                _card(
                  title: 'About this book',
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _description,
                        maxLines: 4,
                        textCapitalization: TextCapitalization.sentences,
                        style: const TextStyle(color: _C.text),
                        decoration: _input('Description', Icons.notes_rounded,
                            hint: 'What is the book about?'),
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _note,
                        maxLines: 3,
                        textCapitalization: TextCapitalization.sentences,
                        style: const TextStyle(color: _C.text),
                        decoration: _input('My note', Icons.edit_note_rounded,
                            hint: 'Your thoughts, quotes, reminders...'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  height: 54,
                  child: ElevatedButton(
                    onPressed: _save,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _C.coral,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30)),
                    ),
                    child: const Text(
                      'Save changes',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ---------- Pieces ----------

  Widget _topBar(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: () => Navigator.of(context).maybePop(),
          borderRadius: BorderRadius.circular(22),
          child: Container(
            width: 44,
            height: 44,
            decoration:
                const BoxDecoration(color: _C.card, shape: BoxShape.circle),
            child: const Icon(Icons.arrow_back_ios_new_rounded,
                size: 18, color: _C.text),
          ),
        ),
        const Expanded(
          child: Text(
            'Edit book',
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 20, fontWeight: FontWeight.w800, color: _C.text),
          ),
        ),
        const SizedBox(width: 44), // balances the back button
      ],
    );
  }

  Widget _card({required String title, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _C.card,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
                fontSize: 16, fontWeight: FontWeight.w800, color: _C.text),
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }

  Widget _chip(String label,
      {required bool selected, required VoidCallback onTap}) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      showCheckmark: false,
      selectedColor: _C.coral,
      backgroundColor: _C.field,
      side: BorderSide.none,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      labelStyle: TextStyle(
        color: selected ? Colors.white : _C.text,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}