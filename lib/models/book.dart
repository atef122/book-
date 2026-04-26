import 'package:flutter/material.dart';

class Book {
  const Book({
    required this.id,
    required this.title,
    required this.author,
    required this.category,
    required this.summary,
    required this.coverAssetPath,
    required this.rating,
    required this.pages,
    required this.publishYear,
    required this.coverColors,
  });

  final String id;
  final String title;
  final String author;
  final String category;
  final String summary;
  final String coverAssetPath;
  final double rating;
  final int pages;
  final int publishYear;
  final List<Color> coverColors;

  String get shortLabel {
    final parts = title.split(' ');
    if (parts.length == 1) {
      final end = parts.first.length < 2 ? parts.first.length : 2;
      return parts.first.substring(0, end).toUpperCase();
    }

    return '${parts.first[0]}${parts[1][0]}'.toUpperCase();
  }
}
