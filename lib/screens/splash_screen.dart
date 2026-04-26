import 'package:flutter/material.dart';

import '../state/books_store.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = BooksStoreScope.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF131B4D), Color(0xFF0EA5E9), Color(0xFFF97316)],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: -70,
              left: -40,
              child: _ShapeBlock(
                size: 200,
                color: Colors.white.withOpacity(0.10),
                radius: 64,
              ),
            ),
            Positioned(
              top: 90,
              right: -45,
              child: _ShapeBlock(
                size: 170,
                color: const Color(0xFFFFE0B2).withOpacity(0.24),
                radius: 170,
              ),
            ),
            Positioned(
              bottom: -30,
              left: 30,
              child: Transform.rotate(
                angle: 0.52,
                child: _ShapeBlock(
                  size: 150,
                  color: Colors.white.withOpacity(0.08),
                  radius: 36,
                ),
              ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.16),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'Flutter Books App',
                        style: textTheme.labelLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      'BookNest',
                      style: textTheme.headlineLarge?.copyWith(
                        color: Colors.white,
                        fontSize: 54,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'A lively bookshelf for browsing, searching, opening details, and saving favorite covers from your own collection.',
                      style: textTheme.bodyLarge?.copyWith(
                        color: Colors.white.withOpacity(0.90),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: const [
                        _FeatureChip(label: '7 Screens'),
                        _FeatureChip(label: 'Search'),
                        _FeatureChip(label: 'Favorites'),
                        _FeatureChip(label: 'Details'),
                      ],
                    ),
                    const Spacer(),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: store.finishSplash,
                        child: const Text('Start Reading'),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Built in Flutter with local assets and colorful UI blocks.',
                      style: textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withOpacity(0.78),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureChip extends StatelessWidget {
  const _FeatureChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.16),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.20)),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w800,
            ),
      ),
    );
  }
}

class _ShapeBlock extends StatelessWidget {
  const _ShapeBlock({
    required this.size,
    required this.color,
    required this.radius,
  });

  final double size;
  final Color color;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}

