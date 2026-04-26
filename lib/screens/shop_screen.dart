import 'package:flutter/material.dart';
import '../theme.dart';
import '../models/product.dart';
import '../models/product_service.dart';
import '../utils/currency.dart';
import '../widgets/product_recommendations.dart';
import 'product_screen.dart';

class ShopScreen extends StatefulWidget {
  final String? initialCategory;
  final String? initialSearchQuery;
  const ShopScreen({super.key, this.initialCategory, this.initialSearchQuery});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  late String _currentCategory;
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();
  String _sortBy = 'Popular';
  String _selectedSize = 'M';
  int _selectedColorIndex = 0;
  int _selectedSizeIndex = 0;
  String _selectedBrand = '';
  int _userRating = 0;
  List<Product> _filteredProducts = [];

  @override
  void initState() {
    super.initState();
    _currentCategory = widget.initialCategory ?? 'ALL';
    _searchQuery = widget.initialSearchQuery ?? '';
    _searchController.text = _searchQuery;
    _updateFilteredProducts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _updateFilteredProducts() {
    _filteredProducts = ProductService.getProductsByCategory(_currentCategory);
    if (_searchQuery.isNotEmpty) {
      _filteredProducts = ProductService.searchProducts(_searchQuery);
    }
    switch (_sortBy) {
      case 'Popular':
        // Sort by name alphabetically for now (can be enhanced with actual popularity data)
        _filteredProducts.sort((a, b) => a.name.compareTo(b.name));
        break;
      case 'Newest':
        _filteredProducts.sort((a, b) => b.id.compareTo(a.id));
        break;
      case 'Price: Low to High':
        _filteredProducts.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'Price: High to Low':
        _filteredProducts.sort((a, b) => b.price.compareTo(a.price));
        break;
      case 'Top Rated':
        // Sort by name alphabetically for now (can be enhanced with actual rating data)
        _filteredProducts.sort((a, b) => a.name.compareTo(b.name));
        break;
      default:
        break;
    }
  }

  bool _isSearching() {
    return _searchQuery.isNotEmpty;
  }

  List<Product> get _searchResults {
    if (_searchQuery.isEmpty) return [];
    
    final allProducts = ProductService.getProductsByCategory(_currentCategory);
    return allProducts.where((p) =>
      p.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
      p.description.toLowerCase().contains(_searchQuery.toLowerCase())
    ).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.primary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Container(
          height: 38,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(6),
          ),
          child: TextField(
            controller: _searchController,
            style: const TextStyle(fontSize: 14),
            decoration: const InputDecoration(
              hintText: 'Search products...',
              hintStyle: TextStyle(fontSize: 13, color: Colors.grey),
              prefixIcon: Icon(Icons.search, color: AppTheme.primary, size: 22),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(vertical: 10),
            ),
            onChanged: (val) {
              setState(() => _searchQuery = val);
            },
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list, color: Colors.white),
            onPressed: () => _showSortSheet(context),
          ),
        ],
      ),
      body: Column(
        children: [
          // Category tabs
          Container(
            color: Colors.white,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
              child: Row(
                children: [
                  _buildCategoryChip('All', _currentCategory.toUpperCase() == 'ALL'),
                  _buildCategoryChip('Women', _currentCategory == 'Women'),
                  _buildCategoryChip('Men', _currentCategory == 'Men'),
                  _buildCategoryChip('Kids', _currentCategory == 'Kids'),
                  _buildCategoryChip('Accessories', _currentCategory == 'Accessories'),
                  _buildCategoryChip('Couple', _currentCategory == 'Couple'),
                  _buildCategoryChip('Footwear', _currentCategory == 'Footwear'),
                  const SizedBox(width: 16),
                  GestureDetector(
                    onTap: () => _showFilterSheet(context),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppTheme.primary,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(Icons.tune, color: Colors.white, size: 16),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Results info bar
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                if (_isSearching())
                  const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primary),
                    ),
                  ),
                if (!_isSearching() && _searchResults.isNotEmpty)
                  Text(
                    '${_searchResults.length} results found',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                if (!_isSearching())
                  const Spacer(),
                  GestureDetector(
                    onTap: () => _showSortSheet(context),
                    child: Row(
                      children: [
                        const Icon(Icons.sort, size: 16, color: AppTheme.onBackground),
                        const SizedBox(width: 4),
                        Text(
                          _sortBy,
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                        ),
                        const Icon(Icons.arrow_drop_down, size: 18),
                      ],
                  ),
                ),
              ],
            ),
          ),

          const Divider(height: 1),

          // Suitable Products Section
          if (_currentCategory.toUpperCase() == 'ALL')
            SuitableProductsSection(
              products: ProductService.getTrendingProducts(limit: 8),
              title: 'Trending Products',
            )
          else
            SuitableProductsSection(
              products: ProductService.getProductsByCategory(_currentCategory).take(6).toList(),
              title: 'Popular ${_currentCategory}',
            ),

          const Divider(height: 1),

          // Product Grid
          Expanded(
            child: _filteredProducts.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.search_off, size: 64, color: Colors.grey.shade300),
                        const SizedBox(height: 12),
                        const Text(
                          'No products found',
                          style: TextStyle(fontSize: 16, color: AppTheme.secondary),
                        ),
                      ],
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(4),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.62,
                      crossAxisSpacing: 4,
                      mainAxisSpacing: 4,
                    ),
                    itemCount: _filteredProducts.length,
                    itemBuilder: (context, index) {
                      return _buildProductCard(context, _filteredProducts[index]);
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _selectAllCategories,
        backgroundColor: AppTheme.primary,
        child: const Icon(Icons.select_all, color: Colors.white),
        tooltip: 'Show All Categories',
      ),
    );
  }

  Widget _buildCategoryChip(String label, bool isActive) {
    return GestureDetector(
      onTap: () {
        setState(() => _currentCategory = label);
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
        decoration: BoxDecoration(
          color: isActive ? AppTheme.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isActive ? AppTheme.primary : Colors.grey.shade300,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
            color: isActive ? Colors.white : AppTheme.onBackground,
          ),
        ),
      ),
    );
  }

  void _selectAllCategories() {
    setState(() => _currentCategory = 'ALL');
  }

  void _showDeleteConfirmation(BuildContext context, Product product) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Product'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Are you sure you want to delete "${product.name}"?'),
            const SizedBox(height: 8),
            Text(
              'This action cannot be undone.',
              style: TextStyle(color: Colors.red.shade600, fontSize: 12),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _deleteProduct(product);
            },
            child: Text(
              'Delete',
              style: TextStyle(color: Colors.red.shade600),
            ),
          ),
        ],
      ),
    );
  }

  void _deleteProduct(Product product) {
    final success = ProductService.deleteProduct(product.id);
    if (success) {
      setState(() {
        _updateFilteredProducts();
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${product.name} deleted successfully'),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to delete ${product.name}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _showFilterSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Filter Products', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              
              // Size Filter
              _buildFilterSection('Size', ['XS', 'S', 'M', 'L', 'XL'], _selectedSizeIndex),
              
              const SizedBox(height: 16),
              
              // Color Filter
              _buildFilterSection('Color', ['Black', 'White', 'Red', 'Blue', 'Green', 'Pink', 'Yellow'], _selectedColorIndex),
              
              const SizedBox(height: 16),
              
              // Brand Filter
              _buildFilterSection('Brand', ['Nike', 'Adidas', 'Puma', 'Reebok', 'New Balance', 'Under Armour'], _selectedBrand.isEmpty ? -1 : 0),
              
              const SizedBox(height: 24),
              
              // Filter Actions
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.grey.shade300,
                      foregroundColor: Colors.black,
                    ),
                    child: const Text('Reset Filters', style: TextStyle(color: Colors.black)),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _selectedSizeIndex = 0;
                        _selectedColorIndex = 0;
                        _selectedBrand = '';
                      });
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primary,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Apply Filters', style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFilterSection(String title, List<String> options, int selectedIndex) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: options.asMap().entries.map((entry) {
            final index = entry.key;
            final option = entry.value;
            final isSelected = index == selectedIndex;
            return GestureDetector(
              onTap: () => setState(() => selectedIndex == index ? 0 : index),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: isSelected ? AppTheme.primary : Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected ? AppTheme.primary : Colors.grey.shade300,
                  ),
                ),
                child: Text(
                  option,
                  style: TextStyle(
                    fontSize: 13,
                    color: isSelected ? Colors.white : Colors.black,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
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
                        ? Image.network(product.imageUrl, fit: BoxFit.cover, filterQuality: FilterQuality.high,
                            errorBuilder: (_, _, _) => Container(
                              color: Colors.grey.shade100,
                              child: const Icon(Icons.image, size: 40, color: Colors.grey),
                            ))
                        : Image.asset(product.imageUrl, fit: BoxFit.cover, filterQuality: FilterQuality.high,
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
                  // Delete button
                  Positioned(
                    top: 8,
                    right: 8,
                    child: GestureDetector(
                      onTap: () => _showDeleteConfirmation(context, product),
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.9),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.delete,
                          color: Colors.white,
                          size: 16,
                        ),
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
                          Text('Free Shipping', style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold)),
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
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primary),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        Text(
                          formatLkrFromUsd(product.price * 1.4),
                          style: TextStyle(fontSize: 11, color: Colors.grey.shade400, decoration: TextDecoration.lineThrough),
                        ),
                        const SizedBox(width: 6),
                        Text('-$discount%', style: const TextStyle(fontSize: 11, color: AppTheme.saleRed, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        ...List.generate(5, (i) => Icon(
                          i < rating.floor() ? Icons.star : (i < rating.ceil() ? Icons.star_half : Icons.star_border),
                          color: AppTheme.starYellow, size: 12,
                        )),
                        const SizedBox(width: 4),
                        Text('($reviews)', style: TextStyle(fontSize: 9, color: Colors.grey.shade500)),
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

  void _showSortSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Sort By', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              ...['Popular', 'Newest', 'Price: Low to High', 'Price: High to Low', 'Top Rated'].map((option) {
                return ListTile(
                  title: Text(option),
                  trailing: _sortBy == option ? const Icon(Icons.check, color: AppTheme.primary) : null,
                  onTap: () {
                    setState(() => _sortBy = option);
                    Navigator.pop(context);
                  },
                );
              }),
            ],
          ),
        );
      },
    );
  }
}
