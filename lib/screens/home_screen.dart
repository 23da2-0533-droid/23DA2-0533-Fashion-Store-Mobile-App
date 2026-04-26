import 'package:flutter/material.dart';
import 'dart:async';
import '../theme.dart';
import '../models/product_service.dart';
import '../models/product.dart';
import '../utils/mobile_responsive.dart';
import 'product_screen.dart';
import 'root_screen.dart';

// Format LKR currency function
String formatLkrFromUsd(double usdAmount) {
  // Convert USD to LKR at current exchange rate (example: 1 USD = 320 LKR)
  final lkrAmount = usdAmount * 320;
  
  // Format with LKR currency symbol
  final formatted = lkrAmount.toStringAsFixed(2);
  
  return 'LKR $formatted';
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController _bannerController = PageController();
  int _currentBannerPage = 0;
  Timer? _bannerTimer;
  Timer? _offerTimer;
  int _offerDots = 0;

  final List<Map<String, dynamic>> _banners = [
    {
      'title': 'MEGA SALE',
      'subtitle': 'Up to 70% OFF',
      'desc': 'On Fashion & Accessories',
      'gradient': [const Color(0xFFF85606), const Color(0xFFFF7A2E)],
      'icon': Icons.local_fire_department,
    },
    {
      'title': 'FREE SHIPPING',
      'subtitle': 'Orders Above ${formatLkrFromUsd(50)}',
      'desc': 'Limited Time Offer',
      'gradient': [const Color(0xFF4CAF50), const Color(0xFF66BB6A)],
      'icon': Icons.local_shipping,
    },
    {
      'title': 'NEW ARRIVALS',
      'subtitle': 'Summer Collection 2024',
      'desc': 'Shop the Latest Trends',
      'gradient': [const Color(0xFF7B1FA2), const Color(0xFFAB47BC)],
      'icon': Icons.star,
    },
  ];

  @override
  void initState() {
    super.initState();
    _startBannerTimer();
    _startOfferRun();
  }

  void _startOfferRun() {
    _offerTimer?.cancel();
    _offerTimer = Timer.periodic(const Duration(milliseconds: 450), (_) {
      if (!mounted) return;
      setState(() => _offerDots = (_offerDots + 1) % 4);
    });
  }

  void _startBannerTimer() {
    _bannerTimer?.cancel();
    _bannerTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (!mounted) return;
      
      if (_currentBannerPage < _banners.length - 1) {
        _currentBannerPage++;
      } else {
        _currentBannerPage = 0;
      }
      
      if (_bannerController.hasClients) {
        _bannerController.animateToPage(
          _currentBannerPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _bannerTimer?.cancel();
    _offerTimer?.cancel();
    _bannerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.primary,
        elevation: 0,
        title: Container(
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(6),
          ),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search for amazing products...',
              hintStyle: const TextStyle(fontSize: 14, color: Colors.grey),
              prefixIcon: const Icon(Icons.search, color: AppTheme.primary, size: 22),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 10),
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined, color: Colors.white),
            onPressed: () => RootScreen.of(context)?.navigateToShop(),
          ),
          IconButton(
            icon: const Icon(Icons.chat_bubble_outline, color: Colors.white, size: 22),
            onPressed: () => Navigator.pushNamed(context, '/notifications'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildBannerSlider(),
            _buildCategoryGrid(context),
            _buildFlashSale(context),
            _buildJustForYou(context),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildBannerSlider() {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          SizedBox(
            height: 196,
            child: PageView.builder(
              controller: _bannerController,
              onPageChanged: (index) {
                setState(() => _currentBannerPage = index);
              },
              itemCount: _banners.length,
              itemBuilder: (context, index) {
                final banner = _banners[index];
                return Container(
                  margin: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: banner['gradient'] as List<Color>,
                    ),
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: (banner['gradient'] as List<Color>).first.withValues(alpha: 0.25),
                        blurRadius: 18,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Stack(
                    children: [
                      // Soft highlight layer (premium look)
                      Positioned.fill(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.white.withValues(alpha: 0.10),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        right: 10,
                        top: 10,
                        bottom: 10,
                        child: Icon(
                          banner['icon'] as IconData,
                          size: 96,
                          color: Colors.white.withValues(alpha: 0.16),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.18),
                                borderRadius: BorderRadius.circular(999),
                                border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
                              ),
                              child: Text(
                                banner['title'] as String,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              banner['subtitle'] as String,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w900,
                                height: 1.05,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              (banner['desc'] as String) == 'Limited Time Offer'
                                  ? 'Limited Time Offer${'.' * _offerDots}'
                                  : (banner['desc'] as String),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.88),
                                fontSize: 12.5,
                                height: 1.25,
                              ),
                            ),
                            const Spacer(),
                            SizedBox(
                              height: 36,
                              child: ElevatedButton(
                                onPressed: () => RootScreen.of(context)?.navigateToShop(),
                                style: ElevatedButton.styleFrom(
                                  elevation: 0,
                                  backgroundColor: Colors.white,
                                  foregroundColor: (banner['gradient'] as List<Color>).first,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                  padding: const EdgeInsets.symmetric(horizontal: 14),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Text('SHOP NOW', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w900, letterSpacing: 0.8)),
                                    const SizedBox(width: 6),
                                    Icon(Icons.arrow_forward, size: 16, color: (banner['gradient'] as List<Color>).first),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(_banners.length, (index) {
              return Container(
                width: index == _currentBannerPage ? 20 : 6,
                height: 6,
                margin: const EdgeInsets.only(right: 4, bottom: 12),
                decoration: BoxDecoration(
                  color: index == _currentBannerPage ? AppTheme.primary : Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(3),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryGrid(BuildContext context) {
    final categories = [
      {'name': 'Women', 'icon': Icons.woman, 'color': const Color(0xFFFF7A2E)},
      {'name': 'Men', 'icon': Icons.man, 'color': const Color(0xFF42A5F5)},
      {'name': 'Kids', 'icon': Icons.child_care, 'color': const Color(0xFF66BB6A)},
      {'name': 'Accessories', 'icon': Icons.watch, 'color': const Color(0xFFAB47BC)},
      {'name': 'Couple', 'icon': Icons.favorite, 'color': const Color(0xFFE91E63)},
      {'name': 'Footwear', 'icon': Icons.hiking, 'color': const Color(0xFF26C6DA)},
      {'name': 'Sale', 'icon': Icons.local_offer, 'color': const Color(0xFFFF7A2E)},
      {'name': 'New', 'icon': Icons.fiber_new, 'color': const Color(0xFFF85606)},
    ];

    return Container(
      color: Colors.white,
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Text(
                    'Categories',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.onBackground,
                    ),
                  ),
                  SizedBox(width: 8),
                  Icon(Icons.category_outlined, color: AppTheme.primary, size: 18),
                  Spacer(),
                  Text(
                    'Explore all',
                    style: TextStyle(fontSize: 12, color: AppTheme.primary),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              childAspectRatio: 0.9,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
            ),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final cat = categories[index];
              return GestureDetector(
                onTap: () {
                  final catName = cat['name'] as String;
                  if (catName == 'Sale' || catName == 'New') {
                    RootScreen.of(context)?.navigateToShop();
                  } else {
                    RootScreen.of(context)?.navigateToShop(category: catName);
                  }
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: (cat['color'] as Color).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        cat['icon'] as IconData,
                        color: cat['color'] as Color,
                        size: 26,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      cat['name'] as String,
                      style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFlashSale(BuildContext context) {
    final flashProducts = ProductService.allProducts.take(6).toList();
    return Container(
      color: Colors.white,
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                const Icon(Icons.flash_on, color: AppTheme.primary, size: 22),
                const SizedBox(width: 6),
                const Text(
                  'Flash Sale',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.onBackground,
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppTheme.saleRed,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    'ENDING SOON',
                    style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold),
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () => RootScreen.of(context)?.navigateToShop(),
                  child: const Row(
                    children: [
                      Text(
                        'HURRY! SHOP MORE',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primary,
                        ),
                      ),
                      SizedBox(width: 2),
                      Icon(Icons.arrow_forward_ios, size: 11, color: AppTheme.primary),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 225,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: flashProducts.length,
              itemBuilder: (context, index) {
                return _buildFlashProductCard(context, flashProducts[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFlashProductCard(BuildContext context, Product product) {
    final discount = (15 + (product.price.toInt() % 40));
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => ProductScreen(product: product)));
      },
      child: Container(
        width: 140,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
                  child: SizedBox(
                    height: 140,
                    width: double.infinity,
                    child: product.imageUrl.startsWith('http')
                        ? Image.network(product.imageUrl, fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => Container(
                              color: Colors.grey.shade100,
                              child: const Icon(Icons.image, size: 40, color: Colors.grey),
                            ))
                        : Image.asset(product.imageUrl, fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => Container(
                              color: Colors.grey.shade100,
                              child: const Icon(Icons.image, size: 40, color: Colors.grey),
                            )),
                  ),
                ),
                Positioned(
                  top: 6,
                  left: 6,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppTheme.saleRed,
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: Text(
                      '-$discount%',
                      style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    formatLkrFromUsd(product.price),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    formatLkrFromUsd(product.price * 1.5),
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey.shade500,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Sold progress bar
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: 0.3 + (product.price.toInt() % 7) * 0.1,
                      backgroundColor: Colors.grey.shade200,
                      valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primary),
                      minHeight: 4,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${30 + product.price.toInt() % 70} sold',
                    style: TextStyle(fontSize: 9, color: Colors.grey.shade500),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildJustForYou(BuildContext context) {
    final products = ProductService.allProducts;
    return Container(
      margin: const EdgeInsets.only(top: 8),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Text(
                  'Just For You',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.onBackground,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.recommend, color: AppTheme.primary, size: 20),
                const Spacer(),
                Text(
                  'Curated for you',
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
              ],
            ),
          ),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.62,
              crossAxisSpacing: 4,
              mainAxisSpacing: 4,
            ),
            itemCount: products.length > 10 ? 10 : products.length,
            itemBuilder: (context, index) {
              return _buildProductCard(context, products[index]);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(BuildContext context, Product product) {
    final discount = (10 + (product.price.toInt() % 35));
    final rating = 3.5 + (product.price.toInt() % 15) / 10;
    final reviews = 20 + product.price.toInt() % 200;

    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => ProductScreen(product: product)));
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                    child: product.imageUrl.startsWith('http')
                        ? Image.network(product.imageUrl, fit: BoxFit.contain,
                            errorBuilder: (_, _, _) => Container(
                              color: Colors.grey.shade100,
                              child: const Icon(Icons.image, size: 40, color: Colors.grey),
                            ))
                        : Image.asset(product.imageUrl, fit: BoxFit.contain,
                            errorBuilder: (_, _, _) => Container(
                              color: Colors.grey.shade100,
                              child: const Icon(Icons.image, size: 40, color: Colors.grey),
                            )),
                  ),
                  if (discount > 20)
                    Positioned(
                      top: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                        decoration: const BoxDecoration(
                          color: AppTheme.saleRed,
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(4),
                            bottomLeft: Radius.circular(8),
                          ),
                        ),
                        child: Text(
                          '-$discount%',
                          style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  Positioned(
                    bottom: 6,
                    left: 6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppTheme.freeShipGreen,
                        borderRadius: BorderRadius.circular(3),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.local_shipping, color: Colors.white, size: 10),
                          SizedBox(width: 3),
                          Text(
                            'Free Shipping',
                            style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      style: const TextStyle(fontSize: 12, color: AppTheme.onBackground),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    Text(
                      formatLkrFromUsd(product.price),
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        Text(
                          formatLkrFromUsd(product.price * 1.4),
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey.shade400,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '-$discount%',
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppTheme.saleRed,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        ...List.generate(5, (i) {
                          return Icon(
                            i < rating.floor() ? Icons.star : (i < rating.ceil() ? Icons.star_half : Icons.star_border),
                            color: AppTheme.starYellow,
                            size: 12,
                          );
                        }),
                        const SizedBox(width: 4),
                        Text(
                          '($reviews)',
                          style: TextStyle(fontSize: 9, color: Colors.grey.shade500),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
