import 'package:flutter/foundation.dart';

class Quote {
  final String quote;
  final String? author;
  final String? category;

  Quote({required this.quote, this.author, this.category});

  //this is used to convert JSON to Dart model
  factory Quote.fromJson(Map<String, dynamic> json) {
    return Quote(
      quote: json['quote'] as String? ?? '',
      author: json['author'] as String?,
      category: json['category'] as String?,
    );
  }

  // this is used to convert dart model to json
  Map<String, dynamic> toJson() => {
    'quote': quote,
    'author': author,
    'category': category,
  };
}
