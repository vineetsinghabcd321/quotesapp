import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoriteProvider extends ChangeNotifier {
  final Map<String, Map<String, String>> _favoriteQuotes = {};

  FavoriteProvider() {
    _loadFavorites();
  }

  Map<String, Map<String, String>> get favoriteQuotes => _favoriteQuotes;

  List<Map<String, String>> get favoriteList => _favoriteQuotes.values.toList();

  List<Map<String, String>> getFavoriteList() => favoriteList;

  bool isFavorite(String quoteText) => _favoriteQuotes.containsKey(quoteText);

  Future<void> _loadFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? favsJson = prefs.getString('favorite_quotes');
      if (favsJson != null) {
        final Map<String, dynamic> decoded = jsonDecode(favsJson);
        decoded.forEach((key, value) {
          _favoriteQuotes[key] = Map<String, String>.from(value as Map);
        });
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error loading favorites: $e');
    }
  }

  Future<void> _saveFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('favorite_quotes', jsonEncode(_favoriteQuotes));
    } catch (e) {
      debugPrint('Error saving favorites: $e');
    }
  }

  Future<void> addFavorite(
    String quoteText, {
    String? author,
    String? category,
  }) async {
    _favoriteQuotes[quoteText] = {
      'quote': quoteText,
      'author': author ?? 'Unknown',
      'category': category ?? 'Unknown',
    };
    notifyListeners();
    await _saveFavorites();
  }

  Future<void> removeFavorite(String quoteText) async {
    if (!_favoriteQuotes.containsKey(quoteText)) {
      return;
    }

    _favoriteQuotes.remove(quoteText);
    notifyListeners();
    await _saveFavorites();
  }

  Future<void> toggleFavorite(
    String quoteText, {
    String? author,
    String? category,
  }) async {
    if (_favoriteQuotes.containsKey(quoteText)) {
      await removeFavorite(quoteText);
    } else {
      await addFavorite(quoteText, author: author, category: category);
    }
  }
}
