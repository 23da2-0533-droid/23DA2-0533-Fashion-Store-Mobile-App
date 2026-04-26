import 'package:flutter/material.dart';
import 'dart:async';
import '../theme.dart';
import '../models/product_service.dart';
import '../models/product.dart';
import '../utils/currency.dart';
import 'product_screen.dart';
import 'root_screen.dart';
import 'shop_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  String _selectedTrend = 'All';

  final PageController _collectionsPageController = PageController(viewportFraction: 0.88);
  Timer? _collectionsTimer;
  int _collectionsIndex = 0;

  final List<Map<String, dynamic>> _trendingTopics = [
    {'label': 'All', 'icon': Icons.explore},
    {'label': 'Summer', 'icon': Icons.wb_sunny},
    {'label': 'Formal', 'icon': Icons.business_center},
    {'label': 'Casual', 'icon': Icons.weekend},
    {'label': 'Sports', 'icon': Icons.fitness_center},
    {'label': 'Party', 'icon': Icons.celebration},
  ];

  final List<Map<String, dynamic>> _collections = [
    {
      'title': 'Summer Vibes',
      'subtitle': '45 Products',
      'gradient': [const Color(0xFFFF6B6B), const Color(0xFFFFE66D)],
      'icon': Icons.beach_access,
    },
    {
      'title': 'Office Ready',
      'subtitle': '32 Products',
      'gradient': [const Color(0xFF4ECDC4), const Color(0xFF44A08D)],
      'icon': Icons.work,
    },
    {
      'title': 'Street Style',
      'subtitle': '58 Products',
      'gradient': [const Color(0xFFA18CD1), const Color(0xFFFBC2EB)],
      'icon': Icons.skateboarding,
    },
    {
      'title': 'Festive Wear',
      'subtitle': '28 Products',
      'gradient': [const Color(0xFFF85606), const Color(0xFFFF7A2E)],
      'icon': Icons.auto_awesome,
    },
  ];

  final List<Map<String, dynamic>> _stories = [
    {'label': 'New In', 'color': Color(0xFFF85606), 'icon': Icons.fiber_new},
    {'label': 'Trending', 'color': Color(0xFFF85606), 'icon': Icons.trending_up},
    {'label': 'Sale', 'color': Colors.green, 'icon': Icons.local_offer},
    {'label': 'Luxury', 'color': Colors.purple, 'icon': Icons.diamond},
    {'label': 'Budget', 'color': Colors.blue, 'icon': Icons.savings},
    {'label': 'Eco', 'color': Colors.teal, 'icon': Icons.eco},
  ];

  @override
  void initState() {
    super.initState();
    _startCollectionsAutoScroll();
  }

  void _startCollectionsAutoScroll() {
    _collectionsTimer?.cancel();
    _collectionsTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!_collectionsPageController.hasClients) return;
      if (_collections.isEmpty) return;

      _collectionsIndex = (_collectionsIndex + 1) % _collections.length;
      _collectionsPageController.animateToPage(
        _collectionsIndex,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _collectionsTimer?.cancel();
    _collectionsPageController.dispose();
    super.dispose();
  }

  List<Product> _getTrendingProducts() {
    final all = ProductService.allProducts;
    if (_selectedTrend == 'All') return all;

    final keywordMap = <String, List<String>>{
      'Summer': ['summer', 'floral', 'beach', 'light'],
      'Formal': ['formal', 'office', 'shirt', 'blazer', 'coat'],
      'Casual': ['casual', 'denim', 'polo', 'everyday', 'weekend'],
      'Sports': ['sport', 'active', 'sneaker', 'running', 'gym'],
      'Party': ['party', 'evening', 'dress', 'glam', 'night'],
    };

    final keywords = keywordMap[_selectedTrend] ?? <String>[];
    final filtered = all.where((p) {
      final text = '${p.name} ${p.subtitle} ${p.category}'.toLowerCase();
      return keywords.any(text.contains);
    }).toList();

    return filtered.isEmpty ? all : filtered;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.primary,
        title: Container(
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(6),
          ),
          child: const TextField(
            decoration: InputDecoration(
              hintText: 'Search trends, styles, brands...',
              hintStyle: TextStyle(fontSize: 13, color: Colors.grey),
              prefixIcon: Icon(Icons.search, color: AppTheme.primary, size: 22),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(vertical: 10),
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.qr_code_scanner, color: Colors.white),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('QR scanner coming soon'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Stories row
            _buildStories(),

            // Featured Collections
            _buildFeaturedCollections(),

            // Popular Searches
            _buildPopularSearches(),

            // Trending Products
            _buildTrendingProducts(),

            // Style Inspiration
            _buildStyleInspiration(),

            // Brands
            _buildTopBrands(),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildStories() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: SizedBox(
        height: 85,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          itemCount: _stories.length,
          itemBuilder: (context, index) {
            final story = _stories[index];
            return GestureDetector(
              onTap: () {
                final label = story['label'] as String;
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ShopScreen(
                      initialCategory: 'ALL',
                      initialSearchQuery: label,
                    ),
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Column(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [
                            (story['color'] as Color),
                            (story['color'] as Color).withOpacity(0.6),
                          ],
                        ),
                        border: Border.all(color: Colors.white, width: 2),
                        boxShadow: [
                          BoxShadow(
                            color: (story['color'] as Color).withOpacity(0.3),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Icon(story['icon'] as IconData, color: Colors.white, size: 24),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      story['label'] as String,
                      style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // Trending chips removed

  Widget _buildFeaturedCollections() {
    return Container(
      color: Colors.white,
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text('Featured Collections', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 130,
            child: PageView.builder(
              controller: _collectionsPageController,
              padEnds: false,
              pageSnapping: true,
              allowImplicitScrolling: true,
              itemCount: _collections.length,
              itemBuilder: (context, index) {
                final col = _collections[index];
                return GestureDetector(
                  onTap: () => RootScreen.of(context)?.navigateToShop(),
                  child: Container(
                    margin: const EdgeInsets.only(left: 12, right: 8),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: col['gradient'] as List<Color>,
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.08),
                          blurRadius: 14,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          right: 10,
                          bottom: 10,
                          child: Icon(
                            col['icon'] as IconData,
                            size: 56,
                            color: Colors.white.withValues(alpha: 0.22),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                col['title'] as String,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                col['subtitle'] as String,
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.85),
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.22),
                                  borderRadius: BorderRadius.circular(999),
                                  border: Border.all(color: Colors.white.withValues(alpha: 0.20)),
                                ),
                                child: const Text(
                                  'SHOP NOW',
                                  style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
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
    );
  }

  Widget _buildPopularSearches() {
    final searches = [
      'Summer Dress', 'Men Polo', 'Kids Wear', 'Leather Bag',
      'Sneakers', 'Floral Print', 'Denim Jacket', 'Watch',
    ];

    return Container(
      color: Colors.white,
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.search, color: AppTheme.primary, size: 20),
              SizedBox(width: 6),
              Text('Popular Searches', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: searches.map((search) {
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ShopScreen(
                        initialCategory: 'ALL',
                        initialSearchQuery: search,
                      ),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Text(
                    search,
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildTrendingProducts() {
    final products = _getTrendingProducts().take(6).toList();

    return Container(
      margin: const EdgeInsets.only(top: 8),
      child: Column(
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: Row(
              children: [
                const Icon(Icons.trending_up, color: AppTheme.primary, size: 20),
                const SizedBox(width: 6),
                const Text('Trending Products', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const Spacer(),
                GestureDetector(
                  onTap: () => RootScreen.of(context)?.navigateToShop(),
                  child: const Text('See All', style: TextStyle(fontSize: 12, color: AppTheme.primary, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 4),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 0.58,
              crossAxisSpacing: 4,
              mainAxisSpacing: 4,
            ),
            itemCount: products.length,
            itemBuilder: (context, index) {
              return _buildMiniProductCard(context, products[index], index + 1);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMiniProductCard(BuildContext context, Product product, int rank) {
    final discount = (10 + (product.price.toInt() % 35));

    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ProductScreen(product: product))),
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
                        ? Image.network(product.imageUrl, fit: BoxFit.contain, filterQuality: FilterQuality.high,
                            errorBuilder: (_, _, _) => Container(color: Colors.grey.shade100, child: const Icon(Icons.image, color: Colors.grey)))
                        : Image.asset(product.imageUrl, fit: BoxFit.contain, filterQuality: FilterQuality.high,
                            errorBuilder: (_, _, _) => Container(color: Colors.grey.shade100, child: const Icon(Icons.image, color: Colors.grey))),
                  ),
                  Positioned(
                    top: 4,
                    left: 4,
                    child: Container(
                      width: 22,
                      height: 22,
                      decoration: const BoxDecoration(
                        color: AppTheme.primary,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          '$rank',
                          style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      style: const TextStyle(fontSize: 10, color: AppTheme.onBackground),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      formatLkrFromUsd(product.price),
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppTheme.primary),
                    ),
                    Text(
                      '-$discount%',
                      style: const TextStyle(fontSize: 10, color: AppTheme.saleRed, fontWeight: FontWeight.bold),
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

  Widget _buildStyleInspiration() {
    final inspirations = [
      {'title': 'Minimalist Chic', 'desc': 'Less is more — Clean lines, neutral tones', 'icon': Icons.spa, 'color': Colors.brown},
      {'title': 'Bold & Bright', 'desc': 'Stand out with vibrant colors', 'icon': Icons.palette, 'color': Colors.pink},
      {'title': 'Athleisure', 'desc': 'Comfort meets style for active days', 'icon': Icons.directions_run, 'color': Colors.blue},
    ];

    return Container(
      color: Colors.white,
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.lightbulb_outline, color: Colors.amber, size: 20),
              SizedBox(width: 6),
              Text('Style Inspiration', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 12),
          ...inspirations.map((item) {
            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: (item['color'] as Color).withOpacity(0.05),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: (item['color'] as Color).withOpacity(0.15)),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: (item['color'] as Color).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(item['icon'] as IconData, color: item['color'] as Color, size: 22),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item['title'] as String, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 2),
                        Text(item['desc'] as String, style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: AppTheme.secondary, size: 20),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildTopBrands() {
    final brands = [
      {'name': 'MH Premium', 'icon': Icons.verified, 'color': AppTheme.primary},
      {'name': 'UrbanFit', 'icon': Icons.location_city, 'color': Colors.blue},
      {'name': 'NaturePlus', 'icon': Icons.eco, 'color': Colors.green},
      {'name': 'LuxeWear', 'icon': Icons.diamond, 'color': Colors.purple},
      {'name': 'KidZone', 'icon': Icons.child_friendly, 'color': Colors.pink},
      {'name': 'SportMax', 'icon': Icons.sports, 'color': Color(0xFFF85606)},
    ];

    return Container(
      color: Colors.white,
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.storefront, color: AppTheme.primary, size: 20),
              SizedBox(width: 6),
              Text('Top Brands', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 1.1,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: brands.length,
            itemBuilder: (context, index) {
              final brand = brands[index];
              return GestureDetector(
                onTap: () => RootScreen.of(context)?.navigateToShop(),
                child: Container(
                  decoration: BoxDecoration(
                    color: (brand['color'] as Color).withOpacity(0.06),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: (brand['color'] as Color).withOpacity(0.15)),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(brand['icon'] as IconData, color: brand['color'] as Color, size: 28),
                      const SizedBox(height: 8),
                      Text(
                        brand['name'] as String,
                        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
