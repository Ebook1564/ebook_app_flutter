// File: lib/models/book.dart

import 'package:cloud_firestore/cloud_firestore.dart';

class Book {
  final String id;
  final String title;
  final String author;
  final String coverImageUrl;
  final String description;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.coverImageUrl,
    required this.description,
  });

  factory Book.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    String authorName = '';
    if (data['author'] is List && data['author'].isNotEmpty) {
      authorName = data['author'][0]['contributor'] ?? '';
    } else if (data['author'] is String) {
      authorName = data['author'];
    }

    return Book(
      id: doc.id,
      title: data['title'] ?? '',
      author: authorName,
      coverImageUrl: data['coverImageUrl'] ?? 'https://via.placeholder.com/150',
      description: data['description'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'author': author,
      'coverImageUrl': coverImageUrl,
      'description': description,
    };
  }
}
