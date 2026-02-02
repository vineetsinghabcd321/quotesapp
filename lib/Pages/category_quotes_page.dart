import 'package:flutter/material.dart';
import 'package:quotesapp/data/quotes_data.dart';
import 'package:quotesapp/providers/favorite_provider.dart';
import 'package:provider/provider.dart';

class CategoryQuotesPage extends StatefulWidget {
  final String categoryName;

  const CategoryQuotesPage({
    super.key,
    required this.categoryName,
  });

  @override
  State<CategoryQuotesPage> createState() => _CategoryQuotesPageState();
}

class _CategoryQuotesPageState extends State<CategoryQuotesPage> {
  late List<Map<String, String>> categoryQuotes;
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    categoryQuotes = QuotesData.quotes
        .where((quote) => quote['category'] == widget.categoryName)
        .toList();
  }

  void _showNextQuote() {
    setState(() {
      currentIndex = (currentIndex + 1) % categoryQuotes.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (categoryQuotes.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: Text(
            '${widget.categoryName} Quotes',
            style: const TextStyle(fontFamily: 'Pacifico', fontSize: 24),
          ),
          backgroundColor: const Color(0xFF4A90E2),
          elevation: 0,
          centerTitle: true,
        ),
        body: const Center(
          child: Text(
            'No quotes found for this category',
            style: TextStyle(fontSize: 18, color: Colors.white),
          ),
        ),
      );
    }

    final quote = categoryQuotes[currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${widget.categoryName} Quotes',
          style: const TextStyle(fontFamily: 'Pacifico', fontSize: 24),
        ),
        backgroundColor: const Color(0xFF4A90E2),
        elevation: 0,
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF4A90E2), Color(0xFF9013FE)],
          ),
        ),
        child: SafeArea(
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
                      elevation: 8,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Colors.white,
                              Colors.grey[50]!,
                            ],
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Align(
                                alignment: Alignment.topRight,
                                child: Consumer<FavoriteProvider>(
                                  builder: (context, favoriteProvider, _) {
                                    final quoteText = quote['quote']!;
                                    final isFav =
                                        favoriteProvider.isFavorite(quoteText);
                                    return IconButton(
                                      icon: Icon(
                                        isFav
                                            ? Icons.favorite
                                            : Icons.favorite_border,
                                        color: isFav ? Colors.red : Colors.grey,
                                        size: 28,
                                      ),
                                      onPressed: () {
                                        favoriteProvider.toggleFavorite(quoteText);
                                      },
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(height: 10),
                              LayoutBuilder(
                                builder: (context, constraints) {
                                  return ConstrainedBox(
                                    constraints: BoxConstraints(
                                      maxHeight:
                                          MediaQuery.of(context).size.height *
                                              0.4,
                                    ),
                                    child: SingleChildScrollView(
                                      child: Text(
                                        quote['quote']!,
                                        style: const TextStyle(
                                          fontFamily: 'Pacifico',
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold,
                                          height: 1.5,
                                          color: Colors.black87,
                                        ),
                                        softWrap: true,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  );
                                },
                              ),
                              const SizedBox(height: 20),
                              Container(
                                height: 1,
                                color: Colors.grey[300],
                              ),
                              const SizedBox(height: 15),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text(
                                      "-${quote['author']}",
                                      style: const TextStyle(fontSize: 16),
                                    ),
                                  ),
                                  const Spacer(),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF4A90E2),
                                        borderRadius:
                                            BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        quote['category']!,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white,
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
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton.icon(
                    onPressed: _showNextQuote,
                    icon: const Icon(Icons.refresh, size: 26),
                    label: const Text("Next Quote",
                        style: TextStyle(fontSize: 20)),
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
  }
}
