import 'package:flutter/material.dart';

import '../app.dart';
import '../state/books_store.dart';
import '../widgets/book_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({
    super.key,
    required this.onBrowsePressed,
  });

  final VoidCallback onBrowsePressed;

  @override
  Widget build(BuildContext context) {
    final store = BooksStoreScope.of(context);
    final favorites = store.favoriteBooks;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF7C2D12), Color(0xFFF97316), Color(0xFFFBBF24)],
            ),
            borderRadius: BorderRadius.circular(32),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Favorites',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Colors.white,
                    ),
              ),
              const SizedBox(height: 6),
              Text(
                'Save the books you want to discuss in your presentation.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withOpacity(0.86),
                    ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        if (favorites.isEmpty)
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFEDD5),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Icon(Icons.favorite_border, color: Color(0xFFEA580C)),
                ),
                const SizedBox(height: 14),
                Text(
                  'No favorites yet',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 10),
                Text(
                  'Open a book from home or search, then save it here.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 18),
                FilledButton(
                  onPressed: onBrowsePressed,
                  child: const Text('Browse catalog'),
                ),
              ],
            ),
          )
        else
          ...favorites.map(
            (book) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: BookListTileCard(
                book: book,
                isFavorite: true,
                onTap: () => openBookDetails(context, book),
                onFavoriteTap: () => store.toggleFavorite(book.id),
              ),
            ),
          ),
      ],
    );
  }
}
