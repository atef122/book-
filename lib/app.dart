import 'package:flutter/material.dart';

import 'models/book.dart';
import 'screens/book_details_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/search_screen.dart';
import 'screens/splash_screen.dart';
import 'state/books_store.dart';
import 'theme/app_theme.dart';

class BooksRoot extends StatefulWidget {
  const BooksRoot({super.key});

  @override
  State<BooksRoot> createState() => _BooksRootState();
}

class _BooksRootState extends State<BooksRoot> {
  late final BooksStore _store;

  @override
  void initState() {
    super.initState();
    _store = BooksStore();
  }

  @override
  Widget build(BuildContext context) {
    return BooksStoreScope(
      store: _store,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'BookNest',
        theme: AppTheme.theme,
        home: const AppView(),
      ),
    );
  }
}

class AppView extends StatelessWidget {
  const AppView({super.key});

  @override
  Widget build(BuildContext context) {
    final store = BooksStoreScope.of(context);

    if (!store.hasSeenSplash) {
      return const SplashScreen();
    }

    if (!store.isLoggedIn) {
      return const LoginScreen();
    }

    return const MainShell();
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      HomeScreen(onSearchPressed: () => setState(() => _currentIndex = 1)),
      const SearchScreen(),
      FavoritesScreen(onBrowsePressed: () => setState(() => _currentIndex = 1)),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: _currentIndex,
          children: pages,
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() => _currentIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.search_outlined),
            selectedIcon: Icon(Icons.search),
            label: 'Search',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          NavigationDestination(
            icon: Icon(Icons.dashboard_customize_outlined),
            selectedIcon: Icon(Icons.dashboard_customize),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

void openBookDetails(BuildContext context, Book book) {
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => BookDetailsScreen(book: book),
    ),
  );
}
