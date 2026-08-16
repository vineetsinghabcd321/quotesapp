import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:quotesapp/models/quote_model.dart';
import 'dart:math';

class QuoteService {
  List<Quote> quotes = [];
  Future<Quote> getQuotes({String category = "love"}) async {
    final String url = "https://api.api-ninjas.com/v1/quotes?category=$category";
    final response = await http.get(
      Uri.parse(url),
      headers: {"X-Api-Key": "2KOy79BemUfeOSWTvqkc1g==KVVMwxD5ROlKlkVC"},
    );

    print('Status code: ${response.statusCode}');
    print('Response body: ${response.body}');

    if (response.statusCode == 200) {
      final List<dynamic> jsonData = jsonDecode(response.body);

      quotes.clear();
      for (var element in jsonData) {
        quotes.add(Quote.fromJson(element));
      }
      if (quotes.isNotEmpty) {
        final randomIndex = Random().nextInt(quotes.length);
        return quotes[randomIndex];
      }

      return Quote(
        quote: "No quote found",
        author: "Unknown",
        category: category,
      );
    } else {
      throw Exception("Failed to load quotes: ${response.statusCode}");
    }
  }
}
