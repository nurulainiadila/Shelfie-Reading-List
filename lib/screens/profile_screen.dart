import 'package:flutter/material.dart';
import '../models/book.dart';

class ProfileScreen extends StatefulWidget {
  final List<Book> books;

  const ProfileScreen({
    super.key,
    required this.books,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _displayName = 'Aini';
  String _handle = '@aini123';

  // Sample daily pages matching days 19 to 28 from your sketch
  final List<int> _days = [19, 20, 21, 22, 23, 24, 25, 26, 27, 28];
  final List<int> _dailyPages = [4, 2, 30, 30, 20, 13, 3, 10, 1, 1];

  Future<void> _openEditProfileDialog() async {
    final nameController = TextEditingController(text: _displayName);
    final handleController = TextEditingController(text: _handle);

    final saved = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Edit Profile'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Name'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: handleController,
                decoration: const InputDecoration(labelText: 'Username'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Save'),
            ),
          ],
        );
      },
    );

    if (saved == true) {
      setState(() {
        final newName = nameController.text.trim();
        final newHandle = handleController.text.trim();
        if (newName.isNotEmpty) _displayName = newName;
        if (newHandle.isNotEmpty) {
          _handle = newHandle.startsWith('@') ? newHandle : '@$newHandle';
        }
      });
    }

    nameController.dispose();
    handleController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final toReadCount =
        widget.books.where((b) => b.status.toLowerCase() == 'to read').length;
    final readingCount =
        widget.books.where((b) => b.status.toLowerCase() == 'reading').length;
    final completedCount = widget.books
        .where((b) =>
            b.status.toLowerCase() == 'done' ||
            b.status.toLowerCase() == 'completed')
        .length;
    final totalPages =
        widget.books.fold<int>(0, (sum, book) => sum + book.pages);

    final maxPages = _dailyPages.reduce((a, b) => a > b ? a : b);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Header
            Row(
              children: [
                const CircleAvatar(
                  radius: 34,
                  backgroundColor: Color(0xFFFCE8E5),
                  child: Icon(
                    Icons.person,
                    size: 36,
                    color: Color(0xFFE25845),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _displayName,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _handle,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: _openEditProfileDialog,
                  icon: const Icon(Icons.edit, size: 16),
                  label: const Text('Edit profile'),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Reading Statistics Header
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Reading statistics',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Nov 2026',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Reading Statistics Card
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: const BorderSide(width: 1.5),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _StatTile(
                            label: 'To read',
                            value: '$toReadCount',
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _StatTile(
                            label: 'Reading',
                            value: '$readingCount',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _StatTile(
                            label: 'Completed',
                            value: '$completedCount',
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _StatTile(
                            label: 'Pages read',
                            value: '$totalPages',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Activity Rhythm Header
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Activity rhythm',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  'pages',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Activity Rhythm Bar Chart
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: const BorderSide(width: 1.5),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 16, 12, 12),
                child: SizedBox(
                  height: 170,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: List.generate(_days.length, (index) {
                      final pages = _dailyPages[index];
                      final heightFactor =
                          maxPages == 0 ? 0.0 : pages / maxPages;

                      return Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              '$pages',
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Container(
                              height: (heightFactor * 105).clamp(4.0, 105.0),
                              width: 14,
                              decoration: BoxDecoration(
                                color: const Color(0xFFE25845),
                                borderRadius: BorderRadius.circular(3),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '${_days[index]}',
                              style: const TextStyle(fontSize: 11),
                            ),
                          ],
                        ),
                      );
                    }),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // About Section
            const Text(
              'About',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              'Shelfie v1.0.0 by Flutter Flyers',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final String label;
  final String value;

  const _StatTile({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.menu_book_outlined, size: 18),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}