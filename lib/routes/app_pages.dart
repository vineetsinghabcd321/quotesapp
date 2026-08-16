import 'package:get/get.dart';
import 'package:quotesapp/authentication/signin_page.dart';
import 'package:quotesapp/features/quotes/view/bottom_navigation_bar_items.dart';
import 'package:quotesapp/features/quotes/view/bottom_pages/Saved_page.dart';
import 'package:quotesapp/features/quotes/view/bottom_pages/home_page.dart';
import 'package:quotesapp/features/quotes/view/bottom_pages/profile_page.dart';
import 'package:quotesapp/features/quotes/view/bottom_pages/search_page.dart';
import 'package:quotesapp/features/quotes/view/bottom_pages/upload_page.dart';
import 'package:quotesapp/features/quotes/view/categories_grid_page.dart';
import 'package:quotesapp/features/quotes/view/category_quotes_list_page.dart';
import 'package:quotesapp/features/quotes/view/loading_page.dart';
import 'package:quotesapp/features/quotes/view/settings_page.dart';
import 'package:quotesapp/models/random_screen.dart';
import 'package:quotesapp/models/quote_image_model.dart';

import 'app_routes.dart';

class AppPages {
  static final List<GetPage<dynamic>> pages = <GetPage<dynamic>>[
    GetPage(name: AppRoutes.splash, page: () => const SplashScreen()),
    GetPage(name: AppRoutes.signin, page: () => const SignInPage()),
    GetPage(name: AppRoutes.main, page: () => const BottomNavigationBarItems()),
    GetPage(name: AppRoutes.home, page: () => const HomePage()),
    GetPage(name: AppRoutes.search, page: () => const SearchPage()),
    GetPage(name: AppRoutes.upload, page: () => const UploadPage()),
    GetPage(name: AppRoutes.saved, page: () => const SavedPage()),
    GetPage(name: AppRoutes.profile, page: () => const ProfilePage()),
    GetPage(name: AppRoutes.settings, page: () => SettingsPage()),
    GetPage(name: AppRoutes.categories, page: () => const CategoriesGridPage()),
    GetPage(
      name: AppRoutes.categoryQuotes,
      page: () => CategoryQuotesListPage(category: Get.arguments as Category),
    ),
    GetPage(name: AppRoutes.selection, page: () => const RandomScreen()),
  ];
}
