import 'package:flutter/material.dart';

import '../data/mock_books.dart';
import '../models/book.dart';

class BooksStore extends ChangeNotifier {
  bool _hasSeenSplash = false;
  bool _isLoggedIn = false;
  String _userName = 'Reader';
  final Set<String> _favoriteIds = <String>{};

  bool get hasSeenSplash => _hasSeenSplash;
  bool get isLoggedIn => _isLoggedIn;
  String get userName => _userName;
  List<Book> get books => List<Book>.unmodifiable(mockBooks);

  List<String> get categories {
    final items = mockBooks.map((book) => book.category).toSet().toList()..sort();
    return <String>['All', ...items];
  }

  List<Book> get featuredBooks => mockBooks.take(4).toList();

  List<Book> get spotlightBooks => mockBooks.skip(4).toList();

  List<Book> get favoriteBooks =>
      mockBooks.where((book) => _favoriteIds.contains(book.id)).toList();

  void finishSplash() {
    _hasSeenSplash = true;
    notifyListeners();
  }

  void login({
    required String userName,
    required String password,
  }) {
    _userName = userName.trim().isEmpty ? 'Reader' : userName.trim();
    _isLoggedIn = password.trim().isNotEmpty;
    notifyListeners();
  }

  void logout() {
    _isLoggedIn = false;
    notifyListeners();
  }

  bool isFavorite(String bookId) => _favoriteIds.contains(bookId);

  void toggleFavorite(String bookId) {
    if (_favoriteIds.contains(bookId)) {
      _favoriteIds.remove(bookId);
    } else {
      _favoriteIds.add(bookId);
    }
    notifyListeners();
  }

  List<Book> searchBooks(String query, {String category = 'All'}) {
    final normalizedQuery = query.trim().toLowerCase();

    return mockBooks.where((book) {
      final matchesCategory = category == 'All' || book.category == category;
      final matchesQuery = normalizedQuery.isEmpty ||
          book.title.toLowerCase().contains(normalizedQuery) ||
          book.author.toLowerCase().contains(normalizedQuery) ||
          book.category.toLowerCase().contains(normalizedQuery);

      return matchesCategory && matchesQuery;
    }).toList();
  }
}

class BooksStoreScope extends InheritedNotifier<BooksStore> {
  const BooksStoreScope({
    super.key,
    required BooksStore store,
    required super.child,
  }) : super(notifier: store);

  static BooksStore of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<BooksStoreScope>();
    assert(scope != null, 'BooksStoreScope not found in widget tree.');
    return scope!.notifier!;
  }
}
