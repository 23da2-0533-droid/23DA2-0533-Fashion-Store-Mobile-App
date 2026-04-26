import 'product.dart';

class ProductService {
  static final List<Product> _allProducts = [
    Product(
      id: '3',
      name: 'Relaxed Linen Shirt',
      subtitle: 'Optic White',
      price: 89.00,
      imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuDZikRiDlJNFGu94WAQlAqzRsQgWX6wgirtnrjVYCzBfKOVg3OY-u1dhsy-H2SC-3p9OV7XsUGMUjBQV0DWeT3iguXK-s3Cr0HMDxV35wui5jiAGgiCGxJlMrlmhXyV_jcAFmpPE7Hp3qsnTuHarHTVK43jZflO6ZzDlCsrEQ-5RpBC2OKqHWt488XG41DqRJd2HG_XEJm1cEtN4aqxacFs8EdnO_eTjh1FYuxCIU_BexToi2wMDt3uW82iv45psZ8OiiZCwCcvXwk',
      category: 'Men',
      colors: const ['#111827', '#FFFFFF', '#6B7280', '#0F766E'],
    ),
    ..._assetProducts(),
  ];

  static List<Product> _assetProducts() {
    final products = <Product>[];
    var nextId = 1000;

    List<String> colorsFor(String category, int index) {
      final c = category.toLowerCase();
      if (c == 'kids') {
        const palettes = [
          ['#FF3D00', '#FFEA00', '#00C853', '#2962FF'],
          ['#D500F9', '#00B0FF', '#FFAB00', '#00E676'],
          ['#FF1744', '#1DE9B6', '#651FFF', '#76FF03'],
        ];
        return palettes[index % palettes.length];
      }
      if (c == 'women') {
        const palettes = [
          ['#111827', '#FFFFFF', '#E91E63', '#8B5CF6'],
          ['#0F172A', '#F5F5F5', '#C2185B', '#D4AF37'],
          ['#1F2937', '#FFF7ED', '#EF4444', '#2563EB'],
        ];
        return palettes[index % palettes.length];
      }
      if (c == 'men') {
        const palettes = [
          ['#111827', '#FFFFFF', '#6B7280', '#0F766E'],
          ['#0B1320', '#F3F4F6', '#1F2937', '#B45309'],
          ['#111827', '#E5E7EB', '#374151', '#1D4ED8'],
        ];
        return palettes[index % palettes.length];
      }
      if (c == 'footwear') {
        const palettes = [
          ['#111827', '#FFFFFF', '#DC2626', '#1D4ED8'],
          ['#0F172A', '#F3F4F6', '#16A34A', '#F59E0B'],
          ['#111827', '#E5E7EB', '#9333EA', '#0EA5E9'],
        ];
        return palettes[index % palettes.length];
      }
      if (c == 'couple') {
        const palettes = [
          ['#111827', '#FFFFFF', '#E11D48', '#F97316'],
          ['#1F2937', '#FFF7ED', '#DB2777', '#7C3AED'],
          ['#0F172A', '#FDF2F8', '#BE123C', '#2563EB'],
        ];
        return palettes[index % palettes.length];
      }
      // Accessories + default
      const palettes = [
        ['#111827', '#FFFFFF', '#D4AF37', '#8B5CF6'],
        ['#0F172A', '#F3F4F6', '#C2410C', '#0EA5E9'],
        ['#111827', '#FFF7ED', '#B45309', '#16A34A'],
      ];
      return palettes[index % palettes.length];
    }

    Product add({
      required String name,
      required String subtitle,
      required double price,
      required String imageUrl,
      required String category,
    }) {
      final p = Product(
        id: (nextId++).toString(),
        name: name,
        subtitle: subtitle,
        price: price,
        imageUrl: imageUrl,
        category: category,
        colors: colorsFor(category, nextId),
      );
      products.add(p);
      return p;
    }

    const allAssetPaths = <String>[
      // assets
      'assets/21.jpg',
      'assets/ASS 1.webp',
      'assets/ASS 10.jpeg',
      'assets/ASS 11.jpeg',
      'assets/ASS 12.jpeg',
      'assets/ASS 13.jpg',
      'assets/ASS 15.jpg',
      'assets/ASS 16.jpg',
      'assets/ASS 17.jpg',
      'assets/ASS 18.png',
      'assets/ASS 19.png',
      'assets/Ass 2.jpg',
      'assets/ASS 2.webp',
      'assets/ASS 20.jpg',
      'assets/ASS 21.jpg',
      'assets/ASS 22.jpg',
      'assets/ASS 23.jpg',
      'assets/ASS 24.jpg',
      'assets/ASS 3.jpeg',
      'assets/ASS 4.jpeg',
      'assets/ASS 5.webp',
      'assets/ASS 6.jpg',
      'assets/ASS 7.webp',
      'assets/ASS 8.jpeg',
      'assets/ASS 9.jpg',
      'assets/Ass13.jpg',
      'assets/B Shoes 1.jpg',
      'assets/B Shoes 10.jpg',
      'assets/B Shoes 2.jpg',
      'assets/B Shoes 3.jpg',
      'assets/B Shoes 4.jpg',
      'assets/B Shoes 5.jpg',
      'assets/B Shoes 6.jpg',
      'assets/B Shoes 7.jpg',
      'assets/B Shoes 8.jpg',
      'assets/B Shoes 9.jpg',
      'assets/Boy 1.jpeg',
      'assets/Boy 12.jpeg',
      'assets/Copel 1.jpg',
      'assets/Copel 10.jpg',
      'assets/Copel 11.jpg',
      'assets/Copel 2.jpg',
      'assets/Copel 3.png',
      'assets/Copel 4.jpg',
      'assets/Copel 5.jpg',
      'assets/Copel 6.jpg',
      'assets/Copel 7.jpg',
      'assets/Copel 8.jpg',
      'assets/Copel 9.jpg',
      'assets/Cople 3.jpg',
      'assets/G Bag 1.jpeg',
      'assets/G Shoes 1.jpg',
      'assets/G Shoes 10.jpg',
      'assets/G Shoes 11.jpg',
      'assets/G Shoes 2.jpg',
      'assets/G Shoes 3.jpg',
      'assets/G Shoes 4.jpg',
      'assets/G Shoes 5.jpg',
      'assets/G Shoes 6.jpg',
      'assets/G Shoes 7.jpg',
      'assets/G Shoes 8.jpg',
      'assets/G Shoes 9.jpg',
      'assets/G Shoes7.jpg',
      'assets/Girl 1.jpg',
      'assets/Girl 10.jpg',
      'assets/Girl 11.jpg',
      'assets/Girl 12.jpg',
      'assets/Girl 13.jpg',
      'assets/Girl 14.jpg',
      'assets/Girl 15.jpg',
      'assets/Girl 16.jpg',
      'assets/Girl 17.jpg',
      'assets/Girl 18.jpg',
      'assets/Girl 19.jpg',
      'assets/Girl 2.jpg',
      'assets/Girl 20.jpg',
      'assets/Girl 21.jpg',
      'assets/Girl 22.jpg',
      'assets/Girl 23.jpg',
      'assets/Girl 24.jpg',
      'assets/Girl 25.jpg',
      'assets/Girl 3.jpg',
      'assets/Girl 4.jpg',
      'assets/Girl 5.jpg',
      'assets/Girl 6.jpg',
      'assets/Girl 7.jpg',
      'assets/Girl 8.jpg',
      'assets/Girl 9.jpg',
      'assets/Kids 1.jpg',
      'assets/Kids 10.jpg',
      'assets/Kids 11.jpg',
      'assets/Kids 12.jpeg',
      'assets/Kids 13.jpeg',
      'assets/Kids 14.jpg',
      'assets/Kids 15.jpg',
      'assets/Kids 16.jpg',
      'assets/Kids 17.jpg',
      'assets/Kids 18.webp',
      'assets/Kids 19.jpg',
      'assets/Kids 2.jpg',
      'assets/Kids 20.jpg',
      'assets/Kids 21.jpg',
      'assets/Kids 22.jpg',
      'assets/Kids 23.jpg',
      'assets/Kids 24.jpg',
      'assets/Kids 25.jpg',
      'assets/Kids 26.jpg',
      'assets/Kids 27.jpg',
      'assets/Kids 28.jpg',
      'assets/Kids 29.jpg',
      'assets/Kids 3.jpg',
      'assets/Kids 30.jpg',
      'assets/Kids 31.jpg',
      'assets/Kids 32.jpg',
      'assets/Kids 33.jpg',
      'assets/Kids 34.jpg',
      'assets/Kids 35.jpg',
      'assets/Kids 36.jpg',
      'assets/Kids 37.jpg',
      'assets/Kids 4.jpg',
      'assets/Kids 5.jpg',
      'assets/Kids 6.jpg',
      'assets/Kids 7.jpg',
      'assets/Kids 8.jpg',
      'assets/Kids 9.jpg',
      'assets/Copel 11.png',
      'assets/Man 1.jpg',
      'assets/Man 10.jpg',
      'assets/Man 11.png',
      'assets/Man 12.jpg',
      'assets/Man 14.jpg',
      'assets/Man 15.jpg',
      'assets/Man 16.jpg',
      'assets/Man 17.jpg',
      'assets/Man 18.jpg',
      'assets/Man 19.jpg',
      'assets/Man 2.jpg',
      'assets/Man 3.jpg',
      'assets/Man 4.jpg',
      'assets/Man 5.jpg',
      'assets/Man 6.jpg',
      'assets/Man 7.jpg',
      'assets/Man 8.jpg',
      'assets/Man 9.jpg',
      'assets/Weeding 1.jpg',
      'assets/Weeding 2.jpg',
      'assets/Weeding 3.jpg',
      'assets/Weeding 4.jpg',
      'assets/Weeding 5.jpg',
      'assets/Weeding 6.png',
      'assets/Women 1.jpg',

      'assets/images/editorial1.jpg',
      'assets/images/hero3.jpg',
      'assets/images/kids.jpg',
      'assets/images/Man 11.avif',
      'assets/images/men.jpg',
    ];

    String categoryFor(String path) {
      final p = path.toLowerCase();
      if (p.contains('/g shoes') || p.contains('/b shoes') || p.contains('g shoes7')) return 'Footwear';
      if (p.contains('/copel') || p.contains('/cople') || p.contains('/weeding')) return 'Couple';
      if (p.contains('/kids') || p.contains('/assets/images/kids')) return 'Kids';
      if (p.contains('/girl') || p.contains('/women')) return 'Women';
      if (p.contains('/man') || p.contains('/boy') || p.contains('/assets/images/men')) return 'Men';
      if (p.contains('/ass') || p.contains('/g bag') || p.endsWith('/logo.png')) return 'Accessories';
      return 'Accessories';
    }

    double basePriceForCategory(String category) {
      return switch (category) {
        'Kids' => 35,
        'Footwear' => 45,
        'Accessories' => 25,
        'Couple' => 80,
        'Men' => 55,
        'Women' => 60,
        _ => 50,
      };
    }

    int idx = 0;
    for (final path in allAssetPaths) {
      final category = categoryFor(path);
      final base = basePriceForCategory(category);
      final price = base + (idx % 10) * 7.0;
      add(
        name: '$category Item ${idx + 1}',
        subtitle: 'New Arrival',
        price: price,
        imageUrl: path,
        category: category,
      );
      idx++;
    }

    return products;
  }

  static List<Product> get allProducts => _allProducts;

  static List<Product> searchProducts(String query) {
    if (query.isEmpty) return _allProducts;
    return _allProducts.where((p) => 
      p.name.toLowerCase().contains(query.toLowerCase()) || 
      p.subtitle.toLowerCase().contains(query.toLowerCase())
    ).toList();
  }

  static List<Product> getProductsByCategory(String category) {
    if (category.toUpperCase() == 'ALL') return _allProducts;
    return _allProducts.where((p) => p.category.toUpperCase() == category.toUpperCase()).toList();
  }

  // Delete product 
  static bool deleteProduct(String productId) {
    try {
      final index = _allProducts.indexWhere((product) => product.id == productId);
      if (index >= 0) {
        _allProducts.removeAt(index);
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  // product exists
  static bool productExists(String productId) {
    return _allProducts.any((product) => product.id == productId);
  }

  // Get productbyID
  static Product? getProductById(String productId) {
    try {
      return _allProducts.firstWhere((product) => product.id == productId);
    } catch (e) {
      return null;
    }
  }

  // Get suitable products 
  static List<Product> getSuitableProducts(String productId, {int limit = 6}) {
    final currentProduct = getProductById(productId);
    if (currentProduct == null) return [];
    
    final suitableProducts = _allProducts
        .where((product) => 
            product.id != productId && 
            product.category == currentProduct.category)
        .toList();
    
    // Shuffle 
    suitableProducts.shuffle();
    return suitableProducts.take(limit).toList();
  }

  // Get recommended products 
  static List<Product> getRecommendedProducts(String productId, {int limit = 8}) {
    final currentProduct = getProductById(productId);
    if (currentProduct == null) return [];
    
    List<Product> recommendations = [];
    
    // 1. Same category 
    final sameCategory = _allProducts
        .where((product) => 
            product.id != productId && 
            product.category == currentProduct.category)
        .toList();
    recommendations.addAll(sameCategory);
    
    // Similar price 
    final priceRange = currentProduct.price * 0.2;
    final similarPrice = _allProducts
        .where((product) => 
            product.id != productId &&
            product.category != currentProduct.category &&
            (product.price >= currentProduct.price - priceRange) &&
            (product.price <= currentProduct.price + priceRange))
        .toList();
    recommendations.addAll(similarPrice);
    
    // popular 
    final popular = _allProducts
        .where((product) => 
            product.id != productId &&
            !recommendations.any((rec) => rec.id == product.id))
        .toList();
    popular.shuffle();
    recommendations.addAll(popular);
    
    final uniqueRecommendations = <Product>{};
    for (final product in recommendations) {
      uniqueRecommendations.add(product);
      if (uniqueRecommendations.length >= limit) break;
    }
    
    return uniqueRecommendations.toList();
  }

  // Get trending products
  static List<Product> getTrendingProducts({int limit = 10}) {
    final trending = List<Product>.from(_allProducts);
    trending.shuffle();
    return trending.take(limit).toList();
  }

  // Get best sellers
  static List<Product> getBestSellers({int limit = 8}) {
    final bestSellers = List<Product>.from(_allProducts);
    bestSellers.shuffle();
    return bestSellers.take(limit).toList();
  }
}
