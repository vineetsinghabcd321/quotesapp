import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:quotesapp/features/quotes/viewmodels/quote_viewmodel.dart';
import 'package:quotesapp/providers/favorite_provider.dart';
import 'package:quotesapp/providers/quotes_provider.dart';
import 'package:quotesapp/providers/theme_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:quotesapp/routes/app_pages.dart';
import 'package:quotesapp/routes/app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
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
        ChangeNotifierProvider(
          create: (_) => QuoteViewModel()..loadCategories(),
        ),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: ScreenUtilInit(
        designSize: const Size(390, 844),
        minTextAdapt: true,
        builder: (context, child) {
          return Consumer<ThemeProvider>(
            builder: (context, themeProvider, _) {
              return GetMaterialApp(
                debugShowCheckedModeBanner: false,
                color: Colors.black,
                initialRoute: AppRoutes.splash,
                getPages: AppPages.pages,
                theme: ThemeData.light().copyWith(
                  scaffoldBackgroundColor: Colors.transparent,
                ),
                darkTheme: ThemeData.dark().copyWith(
                  scaffoldBackgroundColor: Colors.transparent,
                ),
                themeMode: themeProvider.themeMode,
              );
            },
          );
        },
      ),
    );
  }
}
