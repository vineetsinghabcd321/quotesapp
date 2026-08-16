import 'package:flutter/material.dart';
import 'package:quotesapp/models/quote_model.dart';
import 'package:quotesapp/services/data_fetch.dart';
import 'package:quotesapp/data/quotes_data.dart';

class QuotesProvider extends ChangeNotifier {
  final List<Quote> _quotes = [];
  Quote? _currentQuote;
  bool _loading = false;

  List<Quote> get quotes => _quotes;
  Quote? get currentQuote => _currentQuote;
  bool get loading => _loading;

  Future<void> fetchQuotes({String category = "love"}) async {
    _loading = true;
    notifyListeners();
    
    // Clear history when switching or initializing to ensure relevant quotes
    _quotes.clear();
    
    try {
      final service = QuoteService();
      // Try to fetch 5 quotes from the API
      for (int i = 0; i < 5; i++) {
        final fetched = await service.getQuotes(category: category);
        if (!_quotes.any((e) => e.quote == fetched.quote)) {
          _quotes.add(fetched);
        }
        if (i == 0) {
          _currentQuote = fetched;
        }
      }
    } catch (e) {
      debugPrint("Error fetching quotes from API: $e");
    }

    // Fallback: Populate with high-quality local quotes if the API failed or was offline
    if (_quotes.isEmpty) {
      final localQuotes = quotesData
          .where((q) => q['category']?.toLowerCase() == category.toLowerCase())
          .toList();
      final sourceList = localQuotes.isNotEmpty ? localQuotes : quotesData;
      
      // Shuffle and pick 5 local quotes
      final shuffled = List<Map<String, String>>.from(sourceList)..shuffle();
      final count = shuffled.length > 5 ? 5 : shuffled.length;
      for (int i = 0; i < count; i++) {
        final qMap = shuffled[i];
        final q = Quote(
          quote: qMap['quote']!,
          author: qMap['author'] ?? 'Unknown',
          category: qMap['category'] ?? category,
        );
        _quotes.add(q);
      }
      if (_quotes.isNotEmpty) {
        _currentQuote = _quotes.first;
      }
    }

    _loading = false;
    notifyListeners();
  }

  Future<void> fetchNewQuote({String category = "love"}) async {
    _loading = true;
    notifyListeners();
    try {
      final service = QuoteService();
      final fetched = await service.getQuotes(category: category);
      if (!_quotes.any((e) => e.quote == fetched.quote)) {
        _quotes.add(fetched);
      }
      _currentQuote = fetched;
    } catch (e) {
      debugPrint("Error fetching new quote: $e");
      // Fallback: select a random local quote
      final localQuotes = quotesData
          .where((q) => q['category']?.toLowerCase() == category.toLowerCase())
          .toList();
      final sourceList = localQuotes.isNotEmpty ? localQuotes : quotesData;
      final shuffled = List<Map<String, String>>.from(sourceList)..shuffle();
      if (shuffled.isNotEmpty) {
        final qMap = shuffled.first;
        final q = Quote(
          quote: qMap['quote']!,
          author: qMap['author'] ?? 'Unknown',
          category: qMap['category'] ?? category,
        );
        if (!_quotes.any((e) => e.quote == q.quote)) {
          _quotes.add(q);
        }
        _currentQuote = q;
      }
    }
    _loading = false;
    notifyListeners();
  }
}

