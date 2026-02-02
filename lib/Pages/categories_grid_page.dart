import 'package:flutter/material.dart';
import 'category_quotes_page.dart';

class CategoriesGridPage extends StatefulWidget {
  const CategoriesGridPage({super.key});

  @override
  State<CategoriesGridPage> createState() => _CategoriesGridPageState();
}

class _CategoriesGridPageState extends State<CategoriesGridPage> {
  final List<Map<String, dynamic>> _allCategories = [
    {
      'name': 'Motivational',
      'icon': Icons.local_fire_department,
      'color': Colors.red,
    },
    {
      'name': 'Health',
      'icon': Icons.favorite,
      'color': Colors.pink,
    },
    {
      'name': 'Life',
      'icon': Icons.lightbulb,
      'color': Colors.amber,
    },
    {
      'name': 'Romantic',
      'icon': Icons.favorite_border,
      'color': Colors.deepPurple,
    },
    {
      'name': 'Love',
      'icon': Icons.heart_broken,
      'color': Colors.red,
    },
    {
      'name': 'Business',
      'icon': Icons.business_center,
      'color': Colors.blueAccent,
    },
    {
      'name': 'Success',
      'icon': Icons.emoji_events,
      'color': Colors.amber,
    },
    {
      'name': 'Friendship',
      'icon': Icons.people,
      'color': Colors.teal,
    },
    {
      'name': 'Wisdom',
      'icon': Icons.school,
      'color': Colors.indigo,
    },
    {
      'name': 'Courage',
      'icon': Icons.shield,
      'color': Colors.orange,
    },
    {
      'name': 'Faith',
      'icon': Icons.self_improvement,
      'color': Colors.lightBlue,
    },
    {
      'name': 'Happiness',
      'icon': Icons.sentiment_very_satisfied,
      'color': Colors.lime,
    },
  ];

  late List<Map<String, dynamic>> _filteredCategories;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _filteredCategories = List<Map<String, dynamic>>.from(_allCategories);
  }

  void _filterCategories(String query) {
    final q = query.trim().toLowerCase();
    setState(() {
      if (q.isEmpty) {
        _filteredCategories = List<Map<String, dynamic>>.from(_allCategories);
      } else {
        _filteredCategories = _allCategories.where((cat) {
          final name = (cat['name'] as String).toLowerCase();
          return name.contains(q);
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Quote Categories',
          style: TextStyle(fontFamily: 'Pacifico', fontSize: 24),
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
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
              child: TextField(
                controller: _searchController,
                onChanged: _filterCategories,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: 'Search categories',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _searchController.clear();
                            _filterCategories('');
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.15),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                style: const TextStyle(color: Colors.white),
                cursorColor: Colors.white,
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1.0,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
                itemCount: _filteredCategories.length,
                itemBuilder: (context, index) {
                  final category = _filteredCategories[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CategoryQuotesPage(
                      categoryName: category['name'],
                    ),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      category['color'].withOpacity(0.8),
                      category['color'].withOpacity(0.5),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: category['color'].withOpacity(0.4),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      category['icon'],
                      size: 50,
                      color: Colors.white,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      category['name'],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
          ],







        ),
      ),
    );
  }
}
