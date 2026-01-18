import 'package:flutter/material.dart';
import 'package:quotesapp/Pages/home_page.dart';
import 'package:quotesapp/Pages/whitelist_page.dart';
import 'package:provider/provider.dart';
import 'package:quotesapp/providers/quotes_provider.dart';
import 'package:quotesapp/Pages/settings_page.dart';


class MainSelectionPage extends StatefulWidget {
  const MainSelectionPage({Key? key}) : super(key: key);

  @override
  State<MainSelectionPage> createState() => _MainSelectionPageState();
}

class _MainSelectionPageState extends State<MainSelectionPage> {
  @override
  void initState() {
    super.initState();
    final provider = Provider.of<QuotesProvider>(context, listen: false);
    provider.fetchQuotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Quotes App'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.pushNamed(context, '/settings');
            },
          ),
        ],
      ),
      body: Consumer<QuotesProvider>(
        builder: (context, quotesProvider, _) {
          final quotes = quotesProvider.quotes;
          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Card(
                elevation: 4,
                child: ListTile(
                  leading: const Icon(Icons.format_quote, size: 32, color: Colors.blue),
                  title: const Text('Quotes', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  subtitle: const Text('Browse all quotes'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const HomePage()),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
              Card(
                elevation: 4,
                child: ListTile(
                  leading: const Icon(Icons.favorite, size: 32, color: Colors.red),
                  title: const Text('Favorites', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  subtitle: const Text('View your favorite quotes'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const WhitelistPage()),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
