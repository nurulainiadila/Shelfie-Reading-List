import 'package:flutter/material.dart';
import '../models/book.dart';

class ProfileAvatarOption {
  final IconData icon;
  final Color bgColor;
  final Color iconColor;

  const ProfileAvatarOption({
    required this.icon,
    required this.bgColor,
    required this.iconColor,
  });
}

const List<ProfileAvatarOption> profileAvatars = [
  ProfileAvatarOption(
    icon: Icons.person_rounded,
    bgColor: Color(0xFFFCE8E5),
    iconColor: Color(0xFFE25845),
  ),
  ProfileAvatarOption(
    icon: Icons.auto_stories_rounded,
    bgColor: Color(0xFFE3F2FD),
    iconColor: Color(0xFF2F5D8A),
  ),
  ProfileAvatarOption(
    icon: Icons.local_cafe_rounded,
    bgColor: Color(0xFFFFF3CD),
    iconColor: Color(0xFFB57B18),
  ),
  ProfileAvatarOption(
    icon: Icons.pets_rounded,
    bgColor: Color(0xFFE6F4EA),
    iconColor: Color(0xFF2E7D5B),
  ),
  ProfileAvatarOption(
    icon: Icons.nightlight_round,
    bgColor: Color(0xFFEDE7F6),
    iconColor: Color(0xFF6C5B9B),
  ),
  ProfileAvatarOption(
    icon: Icons.local_florist_rounded,
    bgColor: Color(0xFFFCE4EC),
    iconColor: Color(0xFFC2185B),
  ),
];

class ProfileScreen extends StatefulWidget {
  final List<Book> books;
  final String displayName;
  final String handle;
  final int avatarIndex; 
  final Future<void> Function(String name, String handle, int avatarIndex)
      onProfileSaved; 

  const ProfileScreen({
    super.key,
    required this.books,
    required this.displayName,
    required this.handle,
    required this.avatarIndex, 
    required this.onProfileSaved, 
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const List<({String label, Color color})> _baseGenres = [
    (label: 'Fiction', color: Color(0xFF5C7AEA)),
    (label: 'Mystery', color: Color(0xFF5C7AEA)),
    (label: 'Fantasy', color: Color(0xFFD99B26)),
    (label: 'Biography', color: Color(0xFF8E9299)),
    (label: 'Self-Help', color: Color(0xFF5C7AEA)),
  ];

  List<({String label, int pages, Color color})> _buildGenreBreakdown() {
    final Map<String, int> totals = {
      for (final g in _baseGenres) g.label: 0,
    };

    for (final book in widget.books) {
      final normalizedGenre =
          book.genre.toLowerCase() == 'self-help' ? 'Self-Help' : book.genre;

      totals[normalizedGenre] = (totals[normalizedGenre] ?? 0) + book.pages;
    }

    final result = <({String label, int pages, Color color})>[];

    for (final g in _baseGenres) {
      result.add((label: g.label, pages: totals[g.label] ?? 0, color: g.color));
    }

    for (final entry in totals.entries) {
      final alreadyListed = _baseGenres.any((g) => g.label == entry.key);
      if (!alreadyListed && entry.value > 0) {
        result.add((
          label: entry.key,
          pages: entry.value,
          color: const Color(0xFFE25845),
        ));
      }
    }

    return result;
  }

  Future<void> _openEditProfileDialog() async {
    final nameController = TextEditingController(text: widget.displayName);
    final handleController = TextEditingController(text: widget.handle);
    int selectedAvatar = widget.avatarIndex; 

    final saved = await showDialog<bool>(
      context: context,
      builder: (context) {
        return StatefulBuilder( 
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Edit Profile'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Choose profile picture',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap( 
                      spacing: 10,
                      runSpacing: 10,
                      children: List.generate(profileAvatars.length, (index) {
                        final option = profileAvatars[index];
                        final isSelected = selectedAvatar == index;
                        return GestureDetector(
                          onTap: () =>
                              setDialogState(() => selectedAvatar = index),
                          child: Container(
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: isSelected
                                    ? const Color(0xFFE25845)
                                    : Colors.transparent,
                                width: 2.5,
                              ),
                            ),
                            child: CircleAvatar(
                              radius: 22,
                              backgroundColor: option.bgColor,
                              child: Icon(
                                option.icon,
                                color: option.iconColor,
                                size: 22,
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 16),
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
      },
    );

    if (saved == true) {
      final newName = nameController.text.trim().isEmpty
          ? widget.displayName
          : nameController.text.trim();
      final rawHandle = handleController.text.trim();
      final newHandle = rawHandle.isEmpty
          ? widget.handle
          : (rawHandle.startsWith('@') ? rawHandle : '@$rawHandle');

      await widget.onProfileSaved(newName, newHandle, selectedAvatar); 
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

    final genreStats = _buildGenreBreakdown();
    final maxGenrePages = genreStats.fold<int>(
      0,
      (maxVal, item) => item.pages > maxVal ? item.pages : maxVal,
    );

    final currentAvatar = profileAvatars[
        widget.avatarIndex.clamp(0, profileAvatars.length - 1)]; 

    return Scaffold(
      backgroundColor: const Color(0xFFFAF6F0),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFAF6F0),
        title: const Text(
          'Profile',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Header
            Row(
              children: [
                GestureDetector( 
                  onTap: _openEditProfileDialog,
                  child: Stack(
                    children: [
                      CircleAvatar(
                        radius: 34,
                        backgroundColor: currentAvatar.bgColor,
                        child: Icon(
                          currentAvatar.icon,
                          size: 36,
                          color: currentAvatar.iconColor,
                        ),
                      ),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Color(0xFFE25845),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.camera_alt_rounded,
                            size: 12,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.displayName,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        widget.handle,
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
                  'Dec 2026',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Reading Statistics Card
            Card(
              color: const Color(0xFFFFFDFA),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: const BorderSide(color: Color(0xFFE8DDD0), width: 1.2),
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

            // Genre Distribution Header
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Genre distribution',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Pages by genre',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF7A746E),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Genre Distribution Card
            Card(
              color: const Color(0xFFFFFDFA),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: const BorderSide(color: Color(0xFFE8DDD0), width: 1.2),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: List.generate(genreStats.length, (index) {
                    final item = genreStats[index];
                    final ratio =
                        maxGenrePages == 0 ? 0.0 : item.pages / maxGenrePages;

                    return Padding(
                      padding: EdgeInsets.only(
                        bottom: index == genreStats.length - 1 ? 0 : 16,
                      ),
                      child: _GenreProgressRow(
                        genre: item.label,
                        pages: item.pages,
                        progress: ratio,
                        barColor: item.color,
                      ),
                    );
                  }),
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

class _GenreProgressRow extends StatelessWidget {
  final String genre;
  final int pages;
  final double progress;
  final Color barColor;

  const _GenreProgressRow({
    required this.genre,
    required this.pages,
    required this.progress,
    required this.barColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              genre,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Color(0xFF2D2A26),
              ),
            ),
            Text(
              '$pages pages',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Color(0xFF7A746E),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        LayoutBuilder(
          builder: (context, constraints) {
            const minDotWidth = 10.0;
            final fillWidth = progress <= 0
                ? minDotWidth
                : (constraints.maxWidth * progress)
                    .clamp(minDotWidth, constraints.maxWidth);

            return Stack(
              children: [
                Container(
                  height: 8,
                  width: constraints.maxWidth,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEDE6DC),
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  height: 8,
                  width: fillWidth,
                  decoration: BoxDecoration(
                    color: barColor,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ],
            );
          },
        ),
      ],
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