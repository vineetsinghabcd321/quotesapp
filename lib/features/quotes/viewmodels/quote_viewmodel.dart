import 'package:flutter/material.dart';
import 'package:quotesapp/data/repositories/quote_repository.dart';
import 'package:quotesapp/models/quote_image_model.dart';

class QuoteViewModel extends ChangeNotifier {
  final QuoteRepository _repository = QuoteRepository();

  List<Category> _categories = [];
  List<Category> get categories => _categories;

  Category? _selectedCategory;
  Category? get selectedCategory => _selectedCategory;

  void loadCategories() {
    _categories = _repository.getCategories();
    notifyListeners();
  }

  void selectCategory(Category category) {
    _selectedCategory = category;
    notifyListeners();
  }
}
