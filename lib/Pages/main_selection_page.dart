import 'package:flutter/material.dart';
import 'package:quotesapp/Pages/categories_grid_page.dart';
import 'package:quotesapp/Pages/bottom_pages/home_page.dart';
import 'package:quotesapp/Pages/whitelist_page.dart';
import 'package:provider/provider.dart';
import 'package:quotesapp/providers/quotes_provider.dart';
import 'package:quotesapp/Pages/settings_page.dart';
import 'package:quotesapp/Pages/bottom_pages/search_page.dart';
import 'package:quotesapp/Pages/bottom_pages/upload_page.dart';
import 'package:quotesapp/Pages/bottom_pages/notifications_page.dart';
import 'package:quotesapp/Pages/bottom_pages/profile_page.dart';


class MainSelectionPage extends StatefulWidget {
  const MainSelectionPage({Key? key}) : super(key: key);

  @override
  State<MainSelectionPage> createState() => _MainSelectionPageState();
}

class _MainSelectionPageState extends State<MainSelectionPage> {
  int _currentIndex = 0;

  void _onNavItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });

    switch (index) {
      case 0:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const HomePage()),
        );
        break;
      case 1:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const SearchPage()),
        );
        break;
      case 2:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const UploadPage()),
        );
        break;
      case 3:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const NotificationsPage()),
        );
        break;
      case 4:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ProfilePage()),
        );
        break;
    }
  }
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
        backgroundColor: const Color(0xFF4A90E2),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.pushNamed(context, '/settings');
            },
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF4A90E2), Color(0xFF9013FE)],
          ),
        ),
        child: Consumer<QuotesProvider>(
          builder: (context, quotesProvider, _) {
            final quotes = quotesProvider.quotes;
            return ListView(
              padding: const EdgeInsets.all(24),
              children: [
                Card(
                  elevation: 4,
                  child: SizedBox(
                    height: 110,
                    child: Center(
                      child: ListTile(
                        leading: const Icon(Icons.format_quote, size: 36, color: Colors.blue),
                        title: const Text('Quotes', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                        subtitle: const Text('All quotes'),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const HomePage()),
                          );
                        },
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Card(
                  elevation: 4,
                  child: SizedBox(
                    height: 110,
                    child: Center(
                      child: ListTile(
                        leading: const Icon(Icons.favorite, size: 36, color: Colors.red),
                        title: const Text('Favorites', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                        subtitle: const Text('View your favorite quotes'),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const WhitelistPage()),
                          );
                        },
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Card(
                  elevation: 4,
                  child: SizedBox(
                    height: 110,
                    child: Center(
                      child: ListTile(
                        leading: const Icon(Icons.grid_view_outlined, size: 36, color: Colors.blue),
                        title: const Text('Category', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                        subtitle: const Text('Browse all quotes'),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const CategoriesGridPage()),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        onTap: _onNavItemTapped,
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        selectedIconTheme: IconThemeData(color: Colors.white),
        unselectedIconTheme: IconThemeData(color: Colors.white70),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.cloud_upload),
            label: 'Upload',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Alerts',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
