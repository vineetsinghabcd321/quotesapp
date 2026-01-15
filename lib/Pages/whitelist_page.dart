import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quotesapp/providers/favorite_provider.dart';
import 'package:quotesapp/models/quote_model.dart';
import 'package:quotesapp/providers/quotes_provider.dart';

class WhitelistPage extends StatelessWidget {
  const WhitelistPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite Quotes'),
      ),
      body: Consumer2<FavoriteProvider, QuotesProvider>(
        builder: (context, favoriteProvider, quotesProvider, _) {
          final favTexts = favoriteProvider.favoriteQuotes;
          final allQuotes = quotesProvider.quotes;
          final favQuotes = allQuotes
              .where((quote) => favTexts.contains(quote.quote))
              .toList();

          if (favQuotes.isEmpty) {
            return const Center(child: Text('No favorite quotes yet.'));
          }
          return ListView.builder(
            itemCount: favQuotes.length,
            itemBuilder: (context, index) {
              final quote = favQuotes[index];
              return Card(
                margin: const EdgeInsets.all(12),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        quote.quote,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              '- ${quote.author ?? ''}',
                              style: const TextStyle(fontSize: 16),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Flexible(
                            child: Text(
                              quote.category ?? '',
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.grey,
                              ),
                              textAlign: TextAlign.right,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
