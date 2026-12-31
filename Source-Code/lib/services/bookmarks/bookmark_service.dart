import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class BookmarkItem {
  final String id;
  final String title;
  final String category;
  final String summary;

  const BookmarkItem({
    required this.id,
    required this.title,
    required this.category,
    required this.summary,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'category': category,
        'summary': summary,
      };

  factory BookmarkItem.fromJson(Map<String, dynamic> json) => BookmarkItem(
        id: json['id'] as String? ?? '',
        title: json['title'] as String? ?? '',
        category: json['category'] as String? ?? 'General',
        summary: json['summary'] as String? ?? '',
      );
}

/// Manages saving, loading, and removing bookmarked voter awareness items.
class BookmarkService {
  static const String _bookmarksKey = 'electra_bookmarks';

  static const List<BookmarkItem> _defaultBookmarks = [
    BookmarkItem(
      id: 'b1',
      title: 'Form 6 — New Voter Registration',
      category: 'Registration',
      summary: 'Apply online at voters.eci.gov.in with photo, age proof, and address proof.',
    ),
    BookmarkItem(
      id: 'b2',
      title: 'Voter Eligibility (18+ Years)',
      category: 'Eligibility',
      summary: 'Must be 18+ on the qualifying date, a citizen, and an ordinary resident.',
    ),
  ];

  Future<List<BookmarkItem>> loadBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_bookmarksKey);
    if (raw == null) return List<BookmarkItem>.from(_defaultBookmarks);
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded.map((e) => BookmarkItem.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<void> saveBookmarks(List<BookmarkItem> items) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_bookmarksKey, jsonEncode(items.map((e) => e.toJson()).toList()));
  }

  Future<List<BookmarkItem>> addBookmark(BookmarkItem item) async {
    final current = await loadBookmarks();
    if (!current.any((e) => e.id == item.id)) {
      current.insert(0, item);
      await saveBookmarks(current);
    }
    return current;
  }

  Future<List<BookmarkItem>> removeBookmark(String id) async {
    final current = await loadBookmarks();
    current.removeWhere((e) => e.id == id);
    await saveBookmarks(current);
    return current;
  }

  Future<List<BookmarkItem>> clearAll() async {
    await saveBookmarks([]);
    return [];
  }
}
