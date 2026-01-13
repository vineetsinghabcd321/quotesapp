import 'dart:math';

import 'package:flutter/material.dart';
import 'package:quotesapp/Pages/loading_page.dart';
import 'package:quotesapp/models/quote_model.dart';
import 'package:quotesapp/services/data_fetch.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Quote> quotes = [];
  bool _loading = true;
  int currentindex = 0;

  @override
  void initState() {
    super.initState();
    fetchQuotes();
  }

  Quote? currentQuote;

  Future<void> fetchQuote() async {
    setState(() => _loading = true);
    currentQuote = await QuoteService().getQuotes(category: "love");
    setState(() => _loading = false);
  }

  void fetchQuotes() async {
    try {
      QuoteService service = QuoteService();
      await service.getQuotes(category: "love");

      setState(() {
        quotes = service.quotes;
        _loading = false;
      });
    } catch (e) {
      print("Error fetching quotes: $e");
      setState(() {
        _loading = false;
        currentindex = 0;
      });
    }
  }

  void showNextQuote() async {
    setState(() {
      _loading = true;
    });
    fetchQuotes(); // refetch quotes from API
    setState(() {
      if (quotes.isNotEmpty) {
        currentindex = Random().nextInt(quotes.length);
      } else {
        currentindex = 0;
      }
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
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
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : quotes.isEmpty
          ? Center(
              child: Text(
                "No quotes available",
                style: TextStyle(fontSize: 22, color: Colors.blueGrey),
              ),
            )
          : Column(
              children: [
                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(
                      left: 20.0,
                      top: 40,
                      right: 20,
                      bottom: 40,
                    ),
                    child: Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(20),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(15.0),
                            child: Text(
                              quotes[currentindex].quote,
                              style: TextStyle(
                                fontFamily: 'Pacifico',
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          SizedBox(height: 15),
                          Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  "-${quotes[currentindex].author}",
                                  style: TextStyle(fontSize: 19),
                                ),
                              ),
                              Spacer(),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  "- ${quotes[currentindex].category}",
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
                  onPressed: showNextQuote,
                  icon: Icon(Icons.refresh, size: 26),
                  label: Text("New Quote", style: TextStyle(fontSize: 22)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.brown,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
    );
  }
}
