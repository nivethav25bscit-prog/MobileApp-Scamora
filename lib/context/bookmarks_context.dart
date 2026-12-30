import 'dart:convert';
import 'package:material_ui/material_ui.dart';
import 'auth_context.dart';

/// Type of item saved in Scamora bookmarks.
enum BookmarkType {
  category('Scam Category'),
  tip('Safety Tip'),
  article('Educational Article');

  const BookmarkType(this.label);

  final String label;
}

/// Persisted bookmark entry.
class BookmarkItem {
  const BookmarkItem({
    required this.id,
    required this.type,
    required this.title,
    required this.subtitle,
  });

  final String id;
  final BookmarkType type;
  final String title;
  final String subtitle;

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type.name,
        'title': title,
        'subtitle': subtitle,
      };

  factory BookmarkItem.fromJson(Map<String, dynamic> json) {
    final typeName = json['type'] as String? ?? BookmarkType.article.name;
    final parsedType = BookmarkType.values.firstWhere(
      (value) => value.name == typeName,
      orElse: () => BookmarkType.article,
    );
    return BookmarkItem(
      id: json['id'] as String? ?? '',
      type: parsedType,
      title: json['title'] as String? ?? '',
      subtitle: json['subtitle'] as String? ?? '',
    );
  }
}

/// Local bookmark controller persisting saved categories, safety tips,
/// and educational articles via AuthStorage.
class BookmarksContext extends ChangeNotifier {
  BookmarksContext({AuthStorage? storage})
      : _storage = storage ?? InMemoryAuthStorage();

  static const String _bookmarksKey = 'scamora_bookmarks';

  final AuthStorage _storage;
  final List<BookmarkItem> _items = [];

  List<BookmarkItem> get items => List.unmodifiable(_items);

  bool isBookmarked(String id) => _items.any((item) => item.id == id);

  /// Loads persisted bookmarks from storage.
  Future<void> loadBookmarks() async {
    final raw = await _storage.read(_bookmarksKey);
    if (raw == null || raw.isEmpty) return;

    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      _items
        ..clear()
        ..addAll(
          decoded
              .whereType<Map<String, dynamic>>()
              .map(BookmarkItem.fromJson),
        );
      notifyListeners();
    } catch (_) {
      await _storage.delete(_bookmarksKey);
    }
  }

  /// Toggles a bookmark and persists the updated list.
  Future<void> toggleBookmark(BookmarkItem item) async {
    final existingIndex = _items.indexWhere((e) => e.id == item.id);
    if (existingIndex >= 0) {
      _items.removeAt(existingIndex);
    } else {
      _items.insert(0, item);
    }
    await _persist();
    notifyListeners();
  }

  /// Removes a bookmark by ID and persists the updated list.
  Future<void> removeBookmark(String id) async {
    _items.removeWhere((e) => e.id == id);
    await _persist();
    notifyListeners();
  }

  Future<void> _persist() async {
    final encoded = jsonEncode(_items.map((e) => e.toJson()).toList());
    await _storage.write(_bookmarksKey, encoded);
  }
}
