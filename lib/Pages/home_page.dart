import 'package:flutter/material.dart';
import 'package:quotesapp/Pages/loading_page.dart';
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
          backgroundColor: Colors.blueGrey,
          appBar: AppBar(
            backgroundColor: const Color.fromARGB(17, 96, 120, 139),
            title: Center(
              child: Padding(
                padding: const EdgeInsets.only(left: 4.0, right: 40),
                child: const Text(
                  "Quotes",
                  style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            leading: IconButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => SplashScreen()),
                );
              },
              icon: Icon(Icons.arrow_back),
            ),
          ),
          body: loading
              ? const Center(child: CircularProgressIndicator())
              : quote == null
                  ? Center(
                      child: Text(
                        "No quotes available",
                        style: TextStyle(fontSize: 22, color: Colors.blueGrey),
                      ),
                    )
                  : SafeArea(
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                left: 20.0,
                                top: 40,
                                right: 20,
                                bottom: 40,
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
                                                favoriteProvider.toggleFavorite(quoteText);
                                              },
                                            );
                                          },
                                        ),
                                      ),
                                      LayoutBuilder(
                                        builder: (context, constraints) {
                                          return ConstrainedBox(
                                            constraints: BoxConstraints(
                                              maxHeight:
                                                  MediaQuery.of(context).size.height *
                                                      0.6,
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
                                      Row(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Text(
                                              "-${quote.author}",
                                              style: TextStyle(fontSize: 19),
                                            ),
                                          ),
                                          Spacer(),
                                          Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Text(
                                              "- ${quote.category != null && quote.category!.length > 6 
                                                  ? quote.category?.substring(0, 6) 
                                                  : quote.category ?? ''}",
                                              style: TextStyle(fontSize: 19),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            ElevatedButton.icon(
                              onPressed: () {
                                Provider.of<QuotesProvider>(context, listen: false).fetchNewQuote();
                              },
                              icon: Icon(Icons.refresh, size: 26),
                              label: Text("New Quote", style: TextStyle(fontSize: 22)),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.brown,
                                foregroundColor: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
        );
      },
    );
  }
}

