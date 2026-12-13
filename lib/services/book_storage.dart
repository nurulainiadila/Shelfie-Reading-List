import 'dart:async';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/book.dart';

class BookStorage {
  static const String _booksKey = 'shelfie_books_v1';
  static const String _nameKey = 'shelfie_profile_name';
  static const String _handleKey = 'shelfie_profile_handle';
  static const String _avatarKey = 'shelfie_profile_avatar'; 

  Future<List<Book>> loadBooks() async {
    final prefs = await SharedPreferences.getInstance();
    final savedText = prefs.getString(_booksKey);

    if (savedText == null || savedText.isEmpty) {
      await saveBooks(dummyBooks);
      return List<Book>.from(dummyBooks);
    }

    final List<dynamic> decodedList = jsonDecode(savedText);
    return decodedList
        .map((item) => Book.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveBooks(List<Book> books) async {
    final prefs = await SharedPreferences.getInstance();
    final encodedText = jsonEncode(books.map((b) => b.toJson()).toList());
    await prefs.setString(_booksKey, encodedText);
  }

  Future<({String name, String handle, int avatarIndex})> loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    return (
      name: prefs.getString(_nameKey) ?? 'Aini',
      handle: prefs.getString(_handleKey) ?? '@aini123',
      avatarIndex: prefs.getInt(_avatarKey) ?? 0,
    );
  }

  Future<void> saveProfile(String name, String handle, int avatarIndex) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_nameKey, name);
    await prefs.setString(_handleKey, handle);
    await prefs.setInt(_avatarKey, avatarIndex);
  }
}