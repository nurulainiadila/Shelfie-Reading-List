import 'package:flutter/material.dart';
import 'models/book.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'services/book_storage.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized(); 
  runApp(const ShelfieApp());
}

class ShelfieApp extends StatelessWidget {
  const ShelfieApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shelfie',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFFE25845),
      ),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  final BookStorage _storage = BookStorage();

  int _currentIndex = 0;
  bool _loading = true;
  List<Book> _books = [];
  String _displayName = 'Aini';
  String _handle = '@aini123';
  int _avatarIndex = 0; 

  @override
  void initState() {
    super.initState();
    _loadSavedData();
  }

  Future<void> _loadSavedData() async {
    final loadedBooks = await _storage.loadBooks();
    final loadedProfile = await _storage.loadProfile();

    if (!mounted) return;
    setState(() {
      _books = loadedBooks;
      _displayName = loadedProfile.name;
      _handle = loadedProfile.handle;
      _avatarIndex = loadedProfile.avatarIndex; 
      _loading = false;
    });
  }

  Future<void> _updateBooks(List<Book> updatedBooks) async {
    setState(() {
      _books = updatedBooks;
    });
    await _storage.saveBooks(updatedBooks);
  }

  Future<void> _updateProfile(
    String newName,
    String newHandle,
    int newAvatarIndex, 
  ) async {
    setState(() {
      _displayName = newName;
      _handle = newHandle;
      _avatarIndex = newAvatarIndex; 
    });
    await _storage.saveProfile(newName, newHandle, newAvatarIndex); 
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final screens = [
      HomeScreen(
        books: _books,
        displayName: _displayName, 
        avatarIndex: _avatarIndex, 
        onBooksChanged: _updateBooks,
      ),
      ProfileScreen(
        books: _books,
        displayName: _displayName,
        handle: _handle,
        avatarIndex: _avatarIndex, 
        onProfileSaved: _updateProfile,
      ),
    ];

    return Scaffold(
      body: screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        selectedItemColor: const Color(0xFFE25845),
        unselectedItemColor: const Color(0xFF9E968E),
        backgroundColor: Colors.white,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}