import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:quotesapp/providers/quotes_provider.dart';
import 'package:quotesapp/providers/favorite_provider.dart';
import 'package:quotesapp/data/quotes_data.dart';
import 'package:quotesapp/routes/app_routes.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late PageController _pageController;
  late Timer _timer;
  int _currentPage = 0;
  List<Map<String, String>> _trendingQuotes = [];

  final List<String> _carouselBackgrounds = [
    "https://images.unsplash.com/photo-1507525428034-b723cf961d3c?w=800&q=80",
    "https://images.unsplash.com/photo-1470071459604-3b5ec3a7fe05?w=800&q=80",
    "https://images.unsplash.com/photo-1447752875215-b2761acb3c5d?w=800&q=80",
    "https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=800&q=80",
    "https://images.unsplash.com/photo-1472214222541-d510753a8707?w=800&q=80",
  ];

  final List<Map<String, String>> _popularAuthors = [
    {"name": "Steve Jobs", "avatar": "SJ", "gradient": "0xFF8A5CFF,0xFF33A1FD"},
    {
      "name": "Albert Einstein",
      "avatar": "AE",
      "gradient": "0xFFFF5252,0xFFFF7A00",
    },
    {"name": "Dalai Lama", "avatar": "DL", "gradient": "0xFF00E676,0xFF00B0FF"},
    {
      "name": "Oscar Wilde",
      "avatar": "OW",
      "gradient": "0xFFD500F9,0xFFF50057",
    },
    {"name": "Buddha", "avatar": "BD", "gradient": "0xFFFFD600,0xFFFF6D00"},
    {"name": "Socrates", "avatar": "SC", "gradient": "0xFF607D8B,0xFF9E9E9E"},
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.9);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<QuotesProvider>(context, listen: false);
      provider.fetchQuotes(category: 'motivation');
    });

    _loadTrendingQuotes();

    _timer = Timer.periodic(const Duration(seconds: 2), (_) {
      final provider = Provider.of<QuotesProvider>(context, listen: false);
      if (provider.quotes.isNotEmpty) {
        if (_currentPage < provider.quotes.length - 1) {
          _currentPage++;
        } else {
          _currentPage = 0;
        }
        if (_pageController.hasClients) {
          _pageController.animateToPage(
            _currentPage,
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeInOutCubic,
          );
        }
      }
    });
  }

  void _loadTrendingQuotes() {
    final source = quotesData.where((q) {
      final cat = q['category']?.toLowerCase();
      return cat == 'wisdom' ||
          cat == 'success' ||
          cat == 'inspirational' ||
          cat == 'courage';
    }).toList();

    source.shuffle();
    setState(() {
      _trendingQuotes = source.take(4).toList();
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Color cardColor = const Color(0xFF1E1C2A);

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Quotes',
          style: TextStyle(
            fontFamily: 'Pacifico',
            fontSize: 28.sp,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 12.h),
              _buildHeroCarouselSection(cardColor),
              SizedBox(height: 28.h),
              _buildCategoriesHeader(),
              SizedBox(height: 16.h),
              _buildHorizontalCategoriesList(),
              SizedBox(height: 28.h),
              _buildTrendingQuotesSection(cardColor),
              SizedBox(height: 28.h),
              _buildPopularAuthorsSection(),
              SizedBox(height: 32.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeroCarouselSection(Color cardColor) {
    return Consumer2<QuotesProvider, FavoriteProvider>(
      builder: (context, quotesProvider, favoriteProvider, _) {
        if (quotesProvider.loading) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: ShimmerWidget.rectangular(height: 240.h),
          );
        }

        final quotes = quotesProvider.quotes;
        if (quotes.isEmpty) {
          return Container(
            height: 240.h,
            margin: EdgeInsets.symmetric(horizontal: 20.w),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(24.r),
              border: Border.all(color: Colors.white.withOpacity(0.08)),
            ),
            child: Center(
              child: Text(
                'No quotes available right now',
                style: TextStyle(color: Colors.white70, fontSize: 16.sp),
              ),
            ),
          );
        }

        return Column(
          children: [
            SizedBox(
              height: 240.h,
              child: PageView.builder(
                controller: _pageController,
                itemCount: quotes.length,
                onPageChanged: (int index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  final quote = quotes[index];
                  final isFav = favoriteProvider.isFavorite(quote.quote);
                  final bgImage =
                      _carouselBackgrounds[index % _carouselBackgrounds.length];

                  return AnimatedBuilder(
                    animation: _pageController,
                    builder: (context, child) {
                      double value = 1.0;
                      if (_pageController.hasClients &&
                          _pageController.position.haveDimensions) {
                        value = _pageController.page! - index;
                        value = (1 - (value.abs() * 0.08)).clamp(0.0, 1.0);
                      }
                      return Center(
                        child: SizedBox(
                          height: Curves.easeOut.transform(value) * 240.h,
                          width: double.infinity,
                          child: child,
                        ),
                      );
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.w),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24.r),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.35),
                              blurRadius: 16.r,
                              offset: Offset(0, 8.h),
                            ),
                          ],
                          image: DecorationImage(
                            image: NetworkImage(bgImage),
                            fit: BoxFit.cover,
                            colorFilter: ColorFilter.mode(
                              Colors.black.withOpacity(0.48),
                              BlendMode.darken,
                            ),
                          ),
                        ),
                        child: Stack(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(24.r),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.12),
                                  width: 1.2,
                                ),
                              ),
                            ),
                            Positioned(
                              top: 14.h,
                              right: 14.w,
                              child: GestureDetector(
                                onTap: () {
                                  favoriteProvider.toggleFavorite(
                                    quote.quote,
                                    author: quote.author,
                                    category: quote.category,
                                  );
                                },
                                child: Container(
                                  padding: EdgeInsets.all(8.w),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.black.withOpacity(0.35),
                                  ),
                                  child: Icon(
                                    isFav
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: isFav
                                        ? Colors.redAccent
                                        : Colors.white,
                                    size: 20.sp,
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.fromLTRB(
                                20.w,
                                48.h,
                                20.w,
                                20.h,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(
                                    Icons.format_quote_rounded,
                                    color: Colors.white.withOpacity(0.55),
                                    size: 36.sp,
                                  ),
                                  SizedBox(height: 2.h),
                                  Expanded(
                                    child: SingleChildScrollView(
                                      physics: const BouncingScrollPhysics(),
                                      child: Text(
                                        quote.quote,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 18.sp,
                                          fontWeight: FontWeight.bold,
                                          height: 1.45,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 12.h),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          quote.author != null &&
                                                  quote.author!.isNotEmpty
                                              ? '— ${quote.author}'
                                              : '— Unknown',
                                          style: TextStyle(
                                            color: Colors.white.withOpacity(
                                              0.85,
                                            ),
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w600,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      if (quote.category != null &&
                                          quote.category!.isNotEmpty)
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 10.w,
                                            vertical: 4.h,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.white.withOpacity(
                                              0.15,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              12.r,
                                            ),
                                            border: Border.all(
                                              color: Colors.white.withOpacity(
                                                0.1,
                                              ),
                                            ),
                                          ),
                                          child: Text(
                                            quote.category!.toUpperCase(),
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 9.sp,
                                              fontWeight: FontWeight.w800,
                                              letterSpacing: 0.8,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 12.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(quotes.length, (i) {
                return Container(
                  margin: EdgeInsets.symmetric(horizontal: 4.w),
                  width: _currentPage == i ? 22.w : 8.w,
                  height: 6.h,
                  decoration: BoxDecoration(
                    color: _currentPage == i ? Colors.white : Colors.white24,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                );
              }),
            ),
          ],
        );
      },
    );
  }

  Widget _buildCategoriesHeader() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Categories',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20.sp,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.3,
            ),
          ),
          GestureDetector(
            onTap: () => Get.toNamed(AppRoutes.categories),
            child: Row(
              children: [
                Text(
                  'See All',
                  style: TextStyle(
                    color: Color(0xFF8A5CFF),
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(width: 4.w),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: Color(0xFF8A5CFF),
                  size: 13.sp,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHorizontalCategoriesList() {
    return Consumer<QuotesProvider>(
      builder: (context, quotesProvider, _) {
        if (quotesProvider.loading) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: ShimmerWidget.rectangular(height: 120.h),
          );
        }

        final categories = <String>[
          'Motivation',
          'Wisdom',
          'Success',
          'Love',
          'Life',
        ];

        return SizedBox(
          height: 90.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            itemCount: categories.length,
            separatorBuilder: (_, __) => SizedBox(width: 12.w),
            itemBuilder: (context, index) {
              final cat = categories[index];
              return GestureDetector(
                onTap: () => Get.toNamed(
                  AppRoutes.categoryQuotes,
                  arguments: {'category': cat},
                ),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 12.h,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.03),
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: Colors.white.withOpacity(0.06)),
                  ),
                  child: Center(
                    child: Text(
                      cat,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildTrendingQuotesSection(Color cardColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Text(
            'Trending Quotes',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20.sp,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        SizedBox(height: 16.h),
        if (_trendingQuotes.isEmpty)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: ShimmerWidget.rectangular(height: 130.h),
          )
        else
          Consumer<FavoriteProvider>(
            builder: (context, favoriteProvider, _) {
              return ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                itemCount: _trendingQuotes.length,
                itemBuilder: (context, index) {
                  final quoteItem = _trendingQuotes[index];
                  final qText = quoteItem['quote']!;
                  final qAuthor = quoteItem['author'] ?? 'Unknown';
                  final qCat = quoteItem['category'] ?? 'Trending';
                  final isFav = favoriteProvider.isFavorite(qText);

                  final gradients = [
                    LinearGradient(
                      colors: [Color(0xFF2E0854), Color(0xFF1E053A)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    LinearGradient(
                      colors: [Color(0xFF0F3E2C), Color(0xFF072116)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    LinearGradient(
                      colors: [Color(0xFF5E2D07), Color(0xFF381A02)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    LinearGradient(
                      colors: [Color(0xFF1C2C5E), Color(0xFF0C1430)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ];

                  return Padding(
                    padding: EdgeInsets.only(bottom: 14.h),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: gradients[index % gradients.length],
                        borderRadius: BorderRadius.circular(22.r),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.06),
                          width: 1.w,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.18),
                            blurRadius: 10.r,
                            offset: Offset(0, 5.h),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(18.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 8.w,
                                    vertical: 4.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.08),
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                  child: Text(
                                    qCat.toUpperCase(),
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.7),
                                      fontSize: 9.sp,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () => favoriteProvider.toggleFavorite(
                                    qText,
                                    author: qAuthor,
                                    category: qCat,
                                  ),
                                  child: Icon(
                                    isFav
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: isFav
                                        ? Colors.redAccent
                                        : Colors.white60,
                                    size: 20.sp,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10.h),
                            Text(
                              '"$qText"',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w600,
                                height: 1.45,
                              ),
                            ),
                            SizedBox(height: 12.h),
                            Text(
                              '— $qAuthor',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.65),
                                fontSize: 13.sp,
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
      ],
    );
  }

  Widget _buildPopularAuthorsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Text(
            'Popular Authors',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20.sp,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        SizedBox(height: 16.h),
        SizedBox(
          height: 90.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            itemCount: _popularAuthors.length,
            itemBuilder: (context, index) {
              final author = _popularAuthors[index];
              final colors = author['gradient']!.split(',');
              final color1 = Color(int.parse(colors[0]));
              final color2 = Color(int.parse(colors[1]));

              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: () => _showAuthorQuotesDialog(author['name']!),
                      child: Container(
                        width: 54.w,
                        height: 54.h,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [color1, color2],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: color1.withOpacity(0.35),
                              blurRadius: 10.r,
                              offset: Offset(0, 4.h),
                            ),
                          ],
                          border: Border.all(
                            color: Colors.white.withOpacity(0.18),
                            width: 1.5.w,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            author['avatar']!,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      author['name']!.split(' ').last,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.72),
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  void _showAuthorQuotesDialog(String authorName) {
    final authorQuotes = quotesData
        .where((q) => q['author']?.toLowerCase() == authorName.toLowerCase())
        .toList();
    if (authorQuotes.isEmpty) return;
    authorQuotes.shuffle();
    final quote = authorQuotes.first;

    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'AuthorQuote',
      barrierColor: Colors.black.withOpacity(0.75),
      transitionDuration: const Duration(milliseconds: 350),
      pageBuilder: (context, anim1, anim2) => const SizedBox.shrink(),
      transitionBuilder: (context, anim1, anim2, child) {
        return Transform.scale(
          scale: CurvedAnimation(
            parent: anim1,
            curve: Curves.easeOutBack,
          ).value,
          child: FadeTransition(
            opacity: anim1,
            child: AlertDialog(
              backgroundColor: const Color(0xFF1E1C2A),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
                side: BorderSide(color: Colors.white.withAlpha(26)),
              ),
              title: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(6.w),
                    decoration: BoxDecoration(
                      color: const Color(0xFF8A5CFF).withOpacity(0.18),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.star_rounded,
                      color: const Color(0xFF8A5CFF),
                      size: 20.sp,
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Text(
                    authorName,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.format_quote_rounded,
                    color: Colors.white24,
                    size: 28.sp,
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    quote['quote']!,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                      height: 1.45,
                    ),
                  ),
                  SizedBox(height: 14.h),
                  Align(
                    alignment: Alignment.bottomRight,
                    child: Text(
                      '— $authorName',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.55),
                        fontSize: 12.sp,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    'Close',
                    style: TextStyle(
                      color: Color(0xFF8A5CFF),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// PREMIUM GRADIENT SHIMMER WIDGET
class ShimmerWidget extends StatefulWidget {
  final double width;
  final double height;
  final ShapeBorder shapeBorder;

  const ShimmerWidget.rectangular({
    super.key,
    this.width = double.infinity,
    required this.height,
  }) : shapeBorder = const RoundedRectangleBorder(
         borderRadius: BorderRadius.all(Radius.circular(22)),
       );

  const ShimmerWidget.circular({
    super.key,
    required this.width,
    required this.height,
  }) : shapeBorder = const CircleBorder();

  @override
  State<ShimmerWidget> createState() => _ShimmerWidgetState();
}

class _ShimmerWidgetState extends State<ShimmerWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();
    _animation = Tween<double>(begin: -2.0, end: 2.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOutSine),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: ShapeDecoration(
            shape: widget.shapeBorder,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: const [
                Color(0xFF1E1C2A),
                Color(0xFF2E2C3F),
                Color(0xFF1E1C2A),
              ],
              stops: [0.0, 0.5, 1.0],
            ),
          ),
        );
      },
    );
  }
}
