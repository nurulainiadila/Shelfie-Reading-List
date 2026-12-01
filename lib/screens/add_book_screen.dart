import 'package:flutter/material.dart';
import '../models/book.dart';

/// Add Book screen: adds a new book to the reading list.
/// Pops with the new [Book] so the caller can store it.
/// (Viewing a book's details is a separate screen: BookDetailsScreen.)
class AddBookScreen extends StatefulWidget {
  const AddBookScreen({super.key});

  @override
  State<AddBookScreen> createState() => _AddBookScreenState();
}

// ---- Theme (taken from the inspo) ----
class _C {
  static const bg = Color(0xFFFAF6F0); // same cream as HomeScreen
  static const card = Color(0xFFFFFDFA); // card surface
  static const field = Color(0xFFF3ECE2); // input fill (same as search bar)
  static const coral = Color(0xFFE25845); // same coral as HomeScreen
  static const bookmark = Color(0xFFF5B84B); // yellow bookmark
  static const text = Color(0xFF2D2A26); // dark text
  static const hint = Color(0xFF9E968E);
  static const teal = Color(0xFF2E7F8C);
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

// Must match the values used in book.dart: 'To Read', 'Reading', 'Done'
const _statuses = ['To Read', 'Reading', 'Done'];

class _AddBookScreenState extends State<AddBookScreen> {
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
    _title = TextEditingController();
    _author = TextEditingController();
    _pages = TextEditingController();
    _description = TextEditingController();
    _note = TextEditingController();
    _genre = _genres.first;
    _status = _statuses.first; // new books start as "To Read"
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

    final book = Book(
      title: _title.text.trim(),
      author: _author.text.trim(),
      description: _description.text.trim(),
      genre: _genre,
      status: _status,
      pages: int.parse(_pages.text.trim()),
      note: _note.text.trim(),
    );
    Navigator.of(context).pop(book);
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
    return Scaffold(
      backgroundColor: _C.bg,
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
            children: [
              _topBar(context),
              const SizedBox(height: 20),
              _coverPreview(),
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
                      decoration:
                          _input('Pages', Icons.format_list_numbered_rounded),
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
                  children: _genres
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
                  child: Text(
                    'Add to reading list',
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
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
        Expanded(
          child: Text(
            'Add book',
            textAlign: TextAlign.center,
            style: const TextStyle(
                fontSize: 20, fontWeight: FontWeight.w800, color: _C.text),
          ),
        ),
        const SizedBox(width: 44), // balances the back button
      ],
    );
  }

  /// Gradient banner (like the "Christmas Sale" card) with a live book cover.
  Widget _coverPreview() {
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
      child: AnimatedBuilder(
        animation: Listenable.merge([_title, _author]),
        builder: (context, _) {
          final t = _title.text.trim().isEmpty ? 'Your title' : _title.text.trim();
          final a =
              _author.text.trim().isEmpty ? 'Author' : _author.text.trim();
          return Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 120,
                height: 160,
                padding: const EdgeInsets.fromLTRB(14, 16, 12, 12),
                decoration: BoxDecoration(
                  color: _C.teal,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(6),
                    bottomLeft: Radius.circular(6),
                    topRight: Radius.circular(14),
                    bottomRight: Radius.circular(14),
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x40000000),
                      blurRadius: 16,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        t,
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFFFFF3B0),
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          height: 1.15,
                        ),
                      ),
                    ),
                    Text(
                      a,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          color: Colors.white, fontSize: 11),
                    ),
                  ],
                ),
              ),
              // yellow bookmark ribbon
              Positioned(
                right: 18,
                bottom: -2,
                child: Container(
                  width: 18,
                  height: 34,
                  decoration: const BoxDecoration(
                    color: _C.bookmark,
                    borderRadius:
                        BorderRadius.vertical(bottom: Radius.circular(4)),
                  ),
                ),
              ),
            ],
          );
        },
      ),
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