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
        automaticallyImplyLeading: false,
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
              return Padding(
                padding: const EdgeInsets.only(
                  left: 20.0,
                  top: 20,
                  right: 20,
                  bottom: 20,
                ),
                child: Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Align(
                          alignment: Alignment.topRight,
                          child: IconButton(
                            icon: const Icon(Icons.favorite, color: Colors.red),
                            onPressed: () {
                              favoriteProvider.toggleFavorite(quote.quote);
                            },
                          ),
                        ),
                        LayoutBuilder(
                          builder: (context, constraints) {
                            return ConstrainedBox(
                              constraints: BoxConstraints(
                                maxHeight: MediaQuery.of(context).size.height * 0.6,
                              ),
                              child: SingleChildScrollView(
                                child: Text(
                                  quote.quote,
                                  style: const TextStyle(
                                    fontFamily: 'Pacifico',
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  softWrap: true,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 15),
                        Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                '-${quote.author ?? ''}',
                                style: const TextStyle(fontSize: 19),
                              ),
                            ),
                            const Spacer(),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                '- ${quote.category != null && quote.category!.length > 6 ? quote.category!.substring(0, 6) : quote.category ?? ''}',
                                style: const TextStyle(fontSize: 19),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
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
