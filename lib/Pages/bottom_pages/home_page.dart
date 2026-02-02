import 'package:flutter/material.dart';
import 'package:quotesapp/providers/quotes_provider.dart';
import 'package:provider/provider.dart';
import 'package:quotesapp/providers/favorite_provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    Provider.of<QuotesProvider>(context, listen: false).fetchNewQuote();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<QuotesProvider>(
      builder: (context, quotesProvider, _) {
        final quote = quotesProvider.currentQuote;
        final loading = quotesProvider.loading;
        return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            backgroundColor: const Color(0xFF4A90E2),
            title: Center(
              child: Padding(
                padding: const EdgeInsets.only(left: 4.0, right: 40),
                child: const Text(
                  "Quotes",
                  style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
          body: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF4A90E2), Color(0xFF9013FE)],
              ),
            ),
            child: loading
                ? const Center(child: CircularProgressIndicator())
                : quote == null
                    ? Center(
                        child: Text(
                          "No quotes available",
                          style: TextStyle(fontSize: 22, color: Colors.white),
                        ),
                      )
                    : SafeArea(
                        child: Center(
                          child: SingleChildScrollView(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20.0,
                                    vertical: 40,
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
                                            child: Consumer<FavoriteProvider>(
                                              builder: (context, favoriteProvider, _) {
                                                final quoteText = quote.quote;
                                                final isFav = favoriteProvider.isFavorite(quoteText);
                                                return IconButton(
                                                  icon: Icon(
                                                    isFav ? Icons.favorite : Icons.favorite_border,
                                                    color: isFav ? Colors.red : Colors.grey,
                                                  ),
                                                  onPressed: () {
                                                    favoriteProvider.toggleFavorite(
                                                      quoteText,
                                                      author: quote.author,
                                                      category: quote.category,
                                                    );
                                                  },
                                                );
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
                                                    style: TextStyle(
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
                                          SizedBox(height: 15),
                                          Container(
                                            height: 1,
                                            color: Colors.grey[300],
                                          ),
                                          const SizedBox(height: 15),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                child: Padding(
                                                  padding: const EdgeInsets.all(8.0),
                                                  child: Text(
                                                    "-${quote.author}",
                                                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                ),
                                              ),
                                              const Spacer(),
                                              Expanded(
                                                child: Padding(
                                                  padding: const EdgeInsets.all(8.0),
                                                  child: Container(
                                                    padding: const EdgeInsets.symmetric(
                                                      horizontal: 12,
                                                      vertical: 6,
                                                    ),
                                                    decoration: BoxDecoration(
                                                      color: const Color(0xFF4A90E2),
                                                      borderRadius: BorderRadius.circular(20),
                                                    ),
                                                    child: Text(
                                                      quote.category != null && quote.category!.isNotEmpty
                                                          ? quote.category!
                                                          : 'Unknown',
                                                      style: const TextStyle(
                                                        fontSize: 14,
                                                        fontWeight: FontWeight.w600,
                                                        color: Colors.white,
                                                      ),
                                                      textAlign: TextAlign.center,
                                                      overflow: TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 30),
                                ElevatedButton.icon(
                                  onPressed: () {
                                    Provider.of<QuotesProvider>(context, listen: false).fetchNewQuote();
                                  },
                                  icon: const Icon(Icons.refresh, size: 26),
                                  label: const Text("New Quote", style: TextStyle(fontSize: 22)),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.brown,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 30,
                                      vertical: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
          ),
        );

      },
    );
  }
}
