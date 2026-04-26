import 'package:flutter/material.dart';

import '../app.dart';
import '../state/books_store.dart';
import '../widgets/book_card.dart';
import '../widgets/section_header.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onSearchPressed,
  });

  final VoidCallback onSearchPressed;

  @override
  Widget build(BuildContext context) {
    final store = BooksStoreScope.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Stack(
      children: [
        const _HomeBackdrop(),
        ListView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Hello, ${store.userName}', style: textTheme.headlineMedium),
                      const SizedBox(height: 6),
                      Text(
                        'A colorful books space with saved picks and a searchable shelf.',
                        style: textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                CircleAvatar(
                  radius: 26,
                  backgroundColor: const Color(0xFF0E7490),
                  child: Text(
                    store.userName.isEmpty ? 'R' : store.userName[0].toUpperCase(),
                    style: textTheme.titleLarge?.copyWith(color: Colors.white),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF112A46), Color(0xFF0E7490), Color(0xFFF97316)],
                ),
                borderRadius: BorderRadius.circular(34),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF112A46).withOpacity(0.18),
                    blurRadius: 28,
                    offset: const Offset(0, 14),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _StatBubble(
                        label: 'Books',
                        value: '${store.books.length}',
                      ),
                      const SizedBox(width: 10),
                      _StatBubble(
                        label: 'Saved',
                        value: '${store.favoriteBooks.length}',
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Your digital reading corner',
                    style: textTheme.headlineMedium?.copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Use the home, search, favorites, and details flow to present a richer Flutter books app.',
                    style: textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withOpacity(0.84),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton.tonalIcon(
                          onPressed: onSearchPressed,
                          icon: const Icon(Icons.search),
                          label: const Text('Search books'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      IconButton.filled(
                        onPressed: store.logout,
                        icon: const Icon(Icons.logout),
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.white.withOpacity(0.18),
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            const SectionHeader(
              title: 'Categories',
              subtitle: 'Bright tags keep the catalog easy to browse.',
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: store.categories
                  .skip(1)
                  .map(
                    (category) => Chip(
                      label: Text(category),
                      avatar: const Icon(Icons.local_library_outlined, size: 18),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 28),
            const SectionHeader(
              title: 'Featured Picks',
              subtitle: 'A strong visual carousel for the main books you want to show.',
            ),
            const SizedBox(height: 14),
            SizedBox(
              height: 290,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: store.featuredBooks.length,
                separatorBuilder: (_, __) => const SizedBox(width: 16),
                itemBuilder: (context, index) {
                  final book = store.featuredBooks[index];
                  return BookCard(
                    book: book,
                    onTap: () => openBookDetails(context, book),
                  );
                },
              ),
            ),
            const SizedBox(height: 28),
            const SectionHeader(
              title: 'Full Catalog',
              subtitle: 'Tap any title for details or save it to favorites.',
            ),
            const SizedBox(height: 14),
            ...store.spotlightBooks.map(
              (book) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: BookListTileCard(
                  book: book,
                  isFavorite: store.isFavorite(book.id),
                  onTap: () => openBookDetails(context, book),
                  onFavoriteTap: () => store.toggleFavorite(book.id),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _HomeBackdrop extends StatelessWidget {
  const _HomeBackdrop();

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Stack(
        children: [
          Positioned(
            top: -90,
            right: -30,
            child: Container(
              width: 210,
              height: 210,
              decoration: BoxDecoration(
                color: const Color(0xFFF7A072).withOpacity(0.18),
                borderRadius: BorderRadius.circular(80),
              ),
            ),
          ),
          Positioned(
            top: 170,
            left: -50,
            child: Transform.rotate(
              angle: 0.35,
              child: Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF0EA5E9).withOpacity(0.16),
                      const Color(0xFF2563EB).withOpacity(0.04),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(36),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatBubble extends StatelessWidget {
  const _StatBubble({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.14),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white.withOpacity(0.14)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: textTheme.titleLarge?.copyWith(
                color: Colors.white,
                fontSize: 26,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: textTheme.bodyMedium?.copyWith(
                color: Colors.white.withOpacity(0.82),
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
