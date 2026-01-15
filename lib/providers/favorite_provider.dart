import 'package:flutter/material.dart';

class FavoriteProvider extends ChangeNotifier {
  final Set<String> _favoriteQuotes = {};

  Set<String> get favoriteQuotes => _favoriteQuotes;

  bool isFavorite(String quoteText) => _favoriteQuotes.contains(quoteText);

  void toggleFavorite(String quoteText) {
    if (_favoriteQuotes.contains(quoteText)) {
      _favoriteQuotes.remove(quoteText);
    } else {
      _favoriteQuotes.add(quoteText);
    }
    notifyListeners();
  }
}
