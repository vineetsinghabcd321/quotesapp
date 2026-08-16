import 'package:quotesapp/data/quotes_data.dart';
import 'package:quotesapp/models/quote_image_model.dart';

class QuoteRepository {
  List<Category> getCategories() {
    // `quotesData[0]['categories']` was null because `quotesData` holds
    // a flat list of quote maps. The categories are provided in the
    // top-level `categories` Map in `quotes_data.dart` under the
    // 'categories' key.
    final raw = categories['categories'];
    if (raw is List) {
      return raw
          .map((c) => Category.fromMap(Map<String, dynamic>.from(c)))
          .toList();
    }
    return <Category>[];
  }
}
