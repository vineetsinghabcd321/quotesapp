import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quotesapp/providers/favorite_provider.dart';
import 'package:quotesapp/Pages/bottom_pages/home_page.dart';
import 'package:quotesapp/Pages/loading_page.dart';
import 'package:quotesapp/Pages/main_selection_page.dart';
import 'package:quotesapp/models/quote_model.dart';
import 'package:quotesapp/providers/quotes_provider.dart';
import 'package:quotesapp/authentication/signin_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:quotesapp/Pages/settings_page.dart';
import 'package:firebase_auth/firebase_auth.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const QuotesApp());
}

class QuotesApp extends StatefulWidget {
  const QuotesApp({super.key});

  @override
  State<QuotesApp> createState() => _QuotesAppState();
}

class _QuotesAppState extends State<QuotesApp> {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FavoriteProvider()),
        ChangeNotifierProvider(create: (_) => QuotesProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        color: Colors.black,
        home: SplashScreen(),
        routes: {
          '/main': (context) => MainSelectionPage(),
          '/home': (context) => const HomePage(),
          '/signin': (context) => const SignInPage(),
          '/settings': (context) => SettingsPage(),
        },
      ),
    );
  }
}

// SplashScreen is provided by lib/Pages/loading_page.dart

