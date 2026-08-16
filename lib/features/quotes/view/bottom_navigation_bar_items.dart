import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'bottom_pages/home_page.dart';
import 'package:quotesapp/routes/app_routes.dart';

class BottomNavigationBarItems extends StatefulWidget {
  const BottomNavigationBarItems({Key? key}) : super(key: key);

  @override
  State<BottomNavigationBarItems> createState() =>
      _BottomNavigationBarItemsState();
}

class _BottomNavigationBarItemsState extends State<BottomNavigationBarItems> {
  int _currentIndex = 0;

  void _onNavItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });

    if (index == 0) {
      return;
    }

    switch (index) {
      case 1:
        Get.toNamed(AppRoutes.search);
        break;
      case 2:
        Get.toNamed(AppRoutes.upload);
        break;
      case 3:
        Get.toNamed(AppRoutes.saved);
        break;
      case 4:
        Get.toNamed(AppRoutes.profile);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: const HomePage(),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: Colors.white.withOpacity(0.06), width: 1),
          ),
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: _currentIndex,
          onTap: _onNavItemTapped,
          backgroundColor: Colors.transparent,
          selectedItemColor: const Color(0xFF8A5CFF),
          unselectedItemColor: Colors.white38,
          selectedIconTheme: const IconThemeData(
            color: Color(0xFF8A5CFF),
            size: 24,
          ),
          unselectedIconTheme: const IconThemeData(
            color: Colors.white38,
            size: 24,
          ),
          selectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 11,
          ),
          unselectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.normal,
            fontSize: 11,
          ),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search_rounded),
              label: 'Search',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.cloud_upload_rounded),
              label: 'Upload',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border),
              label: 'Saved',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_rounded),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
