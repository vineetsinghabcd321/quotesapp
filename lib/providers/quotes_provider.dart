import 'package:flutter/material.dart';
import 'package:quotesapp/models/quote_model.dart';
import 'package:quotesapp/services/data_fetch.dart';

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
    try {
      final service = QuoteService();
      final fetched = await service.getQuotes(category: category);
      // Keep a history of quotes; add unique by text
      for (final q in service.quotes) {
        if (!_quotes.any((e) => e.quote == q.quote)) {
          _quotes.add(q);
        }
      }
      if (!_quotes.any((e) => e.quote == fetched.quote)) {
        _quotes.add(fetched);
      }
      _currentQuote = fetched;
    } catch (e) {
      _currentQuote = null;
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
      // Append new quotes to history uniquely
      for (final q in service.quotes) {
        if (!_quotes.any((e) => e.quote == q.quote)) {
          _quotes.add(q);
        }
      }
      if (!_quotes.any((e) => e.quote == fetched.quote)) {
        _quotes.add(fetched);
      }
      _currentQuote = fetched;
    } catch (e) {
      _currentQuote = null;
    }
    _loading = false;
    notifyListeners();
  }
}
