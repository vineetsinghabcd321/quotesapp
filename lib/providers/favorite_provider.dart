import 'package:flutter/material.dart';

class FavoriteProvider extends ChangeNotifier {
  final Map<String, Map<String, String>> _favoriteQuotes = {};

  Map<String, Map<String, String>> get favoriteQuotes => _favoriteQuotes;

  bool isFavorite(String quoteText) => _favoriteQuotes.containsKey(quoteText);

  void toggleFavorite(
    String quoteText, {
    String? author,
    String? category,
  }) {
    if (_favoriteQuotes.containsKey(quoteText)) {
      _favoriteQuotes.remove(quoteText);
    } else {
      _favoriteQuotes[quoteText] = {
        'quote': quoteText,
        'author': author ?? 'Unknown',
        'category': category ?? 'Unknown',
      };
    }
    notifyListeners();
  }

  List<Map<String, String>> getFavoriteList() {
    return _favoriteQuotes.values.toList();
  }
}
