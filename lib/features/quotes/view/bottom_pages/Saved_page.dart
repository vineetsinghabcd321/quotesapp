import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:quotesapp/custom_widget/custom_back_button.dart';
import 'package:quotesapp/providers/favorite_provider.dart';

class SavedPage extends StatelessWidget {
  const SavedPage({super.key});

  @override
  Widget build(BuildContext context) {
    final Color textColor = Colors.white;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleSpacing: 0,
        leading: const CustomBackButton(iconColor: Colors.white),
        title: Text(
          'Favorites',
          style: TextStyle(
            color: textColor,
            fontSize: 22.sp,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.3,
          ),
        ),
      ),
      body: Consumer<FavoriteProvider>(
        builder: (context, favoriteProvider, _) {
          final favQuotes = favoriteProvider.getFavoriteList();

          if (favQuotes.isEmpty) {
            return Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 40.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.all(24.w),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.04),
                      ),
                      child: Icon(
                        Icons.favorite_border_rounded,
                        color: Colors.white.withOpacity(0.24),
                        size: 64.sp,
                      ),
                    ),
                    SizedBox(height: 24.h),
                    Text(
                      'No favorites yet',
                      style: TextStyle(
                        color: textColor,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      'Tap the heart icon on any quote to save it here for quick inspiration.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.45),
                        fontSize: 14.sp,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            physics: const BouncingScrollPhysics(),
            itemCount: favQuotes.length,
            itemBuilder: (context, index) {
              final quote = favQuotes[index];
              final qText = quote['quote']!;
              final qAuthor = quote['author'] ?? 'Unknown';
              final qCat = quote['category'] ?? 'General';

              final List<LinearGradient> gradients = [
                const LinearGradient(
                  colors: [Color(0xFF2E0854), Color(0xFF1E053A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                const LinearGradient(
                  colors: [Color(0xFF0F3E2C), Color(0xFF072116)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                const LinearGradient(
                  colors: [Color(0xFF5E2D07), Color(0xFF381A02)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                const LinearGradient(
                  colors: [Color(0xFF1C2C5E), Color(0xFF0C1430)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ];

              return Padding(
                padding: EdgeInsets.only(bottom: 16.h),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: gradients[index % gradients.length],
                    borderRadius: BorderRadius.circular(24.r),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.06),
                      width: 1.w,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 12.r,
                        offset: Offset(0, 6.h),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(20.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 10.w,
                                vertical: 4.h,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.08),
                                borderRadius: BorderRadius.circular(12.r),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.05),
                                ),
                              ),
                              child: Text(
                                qCat.toUpperCase(),
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 9.sp,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                favoriteProvider.toggleFavorite(
                                  qText,
                                  author: qAuthor,
                                  category: qCat,
                                );
                              },
                              child: Container(
                                padding: EdgeInsets.all(8.w),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.black.withOpacity(0.24),
                                ),
                                child: Icon(
                                  Icons.favorite,
                                  color: Colors.redAccent,
                                  size: 20.sp,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 14.h),
                        Icon(
                          Icons.format_quote_rounded,
                          color: Colors.white24,
                          size: 32.sp,
                        ),
                        Text(
                          qText,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                            height: 1.45,
                          ),
                        ),
                        SizedBox(height: 16.h),
                        Text(
                          '— $qAuthor',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.65),
                            fontSize: 14.sp,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
