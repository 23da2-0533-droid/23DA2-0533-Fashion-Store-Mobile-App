import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme.dart';
import '../models/product.dart';
import '../models/cart_model.dart';
import '../models/product_service.dart';
import '../utils/currency.dart';
import '../models/cart_item.dart';
import '../models/wishlist_model.dart';
import '../widgets/product_recommendations.dart';
import 'cart_screen.dart';
import 'checkout_screen.dart';

class Review {
  final String author;
  final String comment;
  final double rating;
  final String date;
  final bool helpful;
  
  Review({
    required this.author,
    required this.comment,
    required this.rating,
    required this.date,
    this.helpful = false,
  });
}

class ProductScreen extends StatefulWidget {
  final Product product;
  const ProductScreen({super.key, required this.product});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  String _selectedSize = 'M';
  int _selectedColorIndex = 0;
  int _quantity = 1;
  final int _selectedImageIndex = 0;
  final _reviewController = TextEditingController();
  final _ratingController = TextEditingController();
  bool _isAddingToCart = false;
  List<Review> reviews = [
    Review(
      author: 'Sarah K.',
      comment: 'Perfect fit and amazing quality! The fabric feels premium.',
      rating: 4.5,
      date: '2024-03-15',
      helpful: true,
    ),
    Review(
      author: 'Mike R.',
      comment: 'Good value for money. Fast shipping!',
      rating: 4.0,
      date: '2024-03-10',
      helpful: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final discount = (10 + (product.price.toInt() % 35));
    final rating = 3.5 + (product.price.toInt() % 15) / 10;
    final reviewsCount = 20 + product.price.toInt() % 200;
    final sold = 100 + product.price.toInt() % 500;
    final wishlist = Provider.of<WishlistModel>(context);
    final isFav = wishlist.isInWishlist(product.id);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppTheme.onBackground),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: isFav ? AppTheme.saleRed : AppTheme.secondary,
            ),
            onPressed: () {
              if (isFav) {
                wishlist.removeItem(product.id);
              } else {
                wishlist.addItem(WishlistItem(
                  id: product.id,
                  name: product.name,
                  imageUrl: product.imageUrl,
                  price: product.price,
                ));
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.share_outlined, color: AppTheme.onBackground),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Share feature coming soon'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined, color: AppTheme.onBackground),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CartScreen()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            Stack(
              children: [
                SizedBox(
                  height: 380,
                  width: double.infinity,
                  child: product.imageUrl.startsWith('http')
                      ? Image.network(product.imageUrl, fit: BoxFit.contain, filterQuality: FilterQuality.high,
                          errorBuilder: (_, _, _) => Container(
                            color: Colors.grey.shade100,
                            child: const Icon(Icons.image, size: 80, color: Colors.grey),
                          ))
                      : Image.asset(product.imageUrl, fit: BoxFit.contain, filterQuality: FilterQuality.high,
                          errorBuilder: (_, _, _) => Container(
                            color: Colors.grey.shade100,
                            child: const Icon(Icons.image, size: 80, color: Colors.grey),
                          )),
                ),
                if (discount > 20)
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: AppTheme.saleRed,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        '-$discount%',
                        style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                Positioned(
                  bottom: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${_selectedImageIndex + 1}/1',
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ),
              ],
            ),

            // Price Section
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        formatLkrFromUsd(product.price),
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primary,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        formatLkrFromUsd(product.price * 1.4),
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey.shade400,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppTheme.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          '-$discount%',
                          style: const TextStyle(fontSize: 12, color: AppTheme.primary, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    product.name,
                    style: const TextStyle(fontSize: 16, color: AppTheme.onBackground, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product.subtitle,
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 12),
                  // Ratings
                  Row(
                    children: [
                      ...List.generate(5, (i) => Icon(
                        i < rating.floor() ? Icons.star : (i < rating.ceil() ? Icons.star_half : Icons.star_border),
                        color: AppTheme.starYellow, size: 16,
                      )),
                      const SizedBox(width: 8),
                      Text(
                        rating.toStringAsFixed(1),
                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppTheme.onBackground),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '(${reviews.length} reviews)',
                        style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        '$sold sold',
                        style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Reviews Section
            Container(
              margin: const EdgeInsets.only(top: 8),
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Customer Reviews', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primary)),
                      TextButton(
                        onPressed: () => _showAddReviewDialog(),
                        child: const Text('Write Review', style: TextStyle(color: AppTheme.primary)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  
                  // Rating Summary
                  Row(
                    children: [
                      const Icon(Icons.star, color: AppTheme.starYellow, size: 20),
                      const Icon(Icons.star, color: AppTheme.starYellow, size: 20),
                      const Icon(Icons.star, color: AppTheme.starYellow, size: 20),
                      const Icon(Icons.star, color: AppTheme.starYellow, size: 20),
                      const Icon(Icons.star_half, color: AppTheme.starYellow, size: 20),
                      const SizedBox(width: 5),
                      Text(
                        '${rating.toStringAsFixed(1)}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Text(
                          '(${reviews.length} reviews)',
                          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Reviews List
                  SizedBox(
                    height: 200,
                    child: reviews.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.rate_review, size: 64, color: Colors.grey.shade300),
                                SizedBox(height: 12),
                                Text(
                                  'No reviews yet',
                                  style: TextStyle(fontSize: 16, color: AppTheme.secondary),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'Be the first to share your experience!',
                                  style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                                ),
                              ],
                            ),
                          )
                        : ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: reviews.length,
                          itemBuilder: (context, index) {
                            final review = reviews[index];
                            return _buildReviewCard(review);
                          },
                        ),
                  ),
                ],
              ),
            ),

            // Voucher & Shipping
            Container(
              margin: const EdgeInsets.only(top: 8),
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppTheme.primary,
                          borderRadius: BorderRadius.circular(3),
                        ),
                        child: const Text('Voucher', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text('Collect Voucher: Up to ${formatLkrFromUsd(5)} off', style: const TextStyle(fontSize: 13)),
                      ),
                      const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Divider(height: 1),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.local_shipping, color: AppTheme.freeShipGreen, size: 18),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Free Shipping', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppTheme.freeShipGreen)),
                            Text('Estimated delivery: 3-5 business days', style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Divider(height: 1),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.verified_user_outlined, color: AppTheme.primary, size: 18),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('100% Authentic', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                            Text('15 Days Easy Return', style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Size Selection
            Container(
              margin: const EdgeInsets.only(top: 8),
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Size', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    children: product.sizes.map((size) {
                      final isSelected = _selectedSize == size;
                      return GestureDetector(
                        onTap: () => setState(() => _selectedSize = size),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                          decoration: BoxDecoration(
                            color: isSelected ? AppTheme.primary : Colors.white,
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color: isSelected ? AppTheme.primary : Colors.grey.shade300,
                            ),
                          ),
                          child: Text(
                            size,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: isSelected ? Colors.white : AppTheme.onBackground,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),

            // Color Selection
            Container(
              margin: const EdgeInsets.only(top: 8),
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Color', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Row(
                    children: List.generate(product.colors.length, (index) {
                      final colorHex = product.colors[index].replaceAll('#', '');
                      final color = Color(int.parse('FF$colorHex', radix: 16));
                      final isSelected = _selectedColorIndex == index;
                      return GestureDetector(
                        onTap: () => setState(() => _selectedColorIndex = index),
                        child: Container(
                          width: 40,
                          height: 40,
                          margin: const EdgeInsets.only(right: 12),
                          decoration: BoxDecoration(
                            color: color,
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color: isSelected ? AppTheme.primary : Colors.grey.shade300,
                              width: isSelected ? 2.5 : 1,
                            ),
                          ),
                          child: isSelected
                              ? Icon(Icons.check, color: color == Colors.white || color.computeLuminance() > 0.5 ? Colors.black : Colors.white, size: 18)
                              : null,
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),

            // Quantity
            Container(
              margin: const EdgeInsets.only(top: 8),
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Text('Quantity', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                  const Spacer(),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove, size: 18),
                          constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
                          padding: EdgeInsets.zero,
                          onPressed: () {
                            if (_quantity > 1) setState(() => _quantity--);
                          },
                        ),
                        Container(
                          width: 40,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            border: Border.symmetric(vertical: BorderSide(color: Colors.grey.shade300)),
                          ),
                          child: Text(
                            '$_quantity',
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.add, size: 18),
                          constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
                          padding: EdgeInsets.zero,
                          onPressed: () => setState(() => _quantity++),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Description
            Container(
              margin: const EdgeInsets.only(top: 8),
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Product Description', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text(
                    product.description,
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade600, height: 1.6),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _buildSpecItem(Icons.straighten, 'Size: $_selectedSize'),
                      const SizedBox(width: 16),
                      _buildSpecItem(Icons.category, 'Category: ${product.category}'),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _buildSpecItem(Icons.verified, '100% Authentic'),
                      const SizedBox(width: 16),
                      _buildSpecItem(Icons.replay, '15 Days Return'),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 80),
            
            // Product Recommendations
            ProductRecommendations(
              productId: widget.product.id,
              title: 'You May Also Like',
              maxItems: 6,
              horizontalScroll: true,
            ),
          ],
        ),
      ),

      // Bottom Buy Bar
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 8, offset: const Offset(0, -2)),
          ],
        ),
        child: SafeArea(
          child: Row(
            children: [
              // Chat
              InkWell(
                borderRadius: BorderRadius.circular(6),
                onTap: () {
                  Navigator.pushNamed(context, '/support-chat');
                },
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.chat_outlined, color: AppTheme.primary, size: 22),
                      Text('Chat', style: TextStyle(fontSize: 9, color: AppTheme.primary)),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Container(width: 1, height: 30, color: Colors.grey.shade300),
              const SizedBox(width: 16),
              // Delete Product
              InkWell(
                borderRadius: BorderRadius.circular(6),
                onTap: () => _showDeleteConfirmation(context),
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.delete, color: Colors.red, size: 22),
                      Text('Delete', style: TextStyle(fontSize: 9, color: Colors.red)),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Container(width: 1, height: 30, color: Colors.grey.shade300),
              const SizedBox(width: 16),
              // Add to Cart
              Expanded(
                child: SizedBox(
                  height: 44,
                  child: OutlinedButton(
                    onPressed: _isAddingToCart ? null : () async {
                      setState(() => _isAddingToCart = true);
                      
                      final cart = Provider.of<CartModel>(context, listen: false);
                      cart.addItem(CartItem(
                        id: product.id,
                        name: product.name,
                        category: product.category,
                        price: product.price,
                        imageUrl: product.imageUrl,
                        color: product.colors[_selectedColorIndex],
                        size: _selectedSize,
                        quantity: _quantity,
                      ));
                      
                      // Reset loading state after a delay
                      await Future.delayed(const Duration(milliseconds: 500));
                      if (mounted) {
                        setState(() => _isAddingToCart = false);
                      }
                      
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const CartScreen()),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppTheme.primary,
                      side: const BorderSide(color: AppTheme.primary, width: 1.5),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                    ),
                    child: const Text('Add to Cart', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              // Buy Now
              Expanded(
                child: SizedBox(
                  height: 44,
                  child: ElevatedButton(
                    onPressed: _isAddingToCart ? null : () async {
                      setState(() => _isAddingToCart = true);
                      
                      final cart = Provider.of<CartModel>(context, listen: false);
                      cart.clearCart();
                      cart.addItem(CartItem(
                        id: product.id,
                        name: product.name,
                        category: product.category,
                        price: product.price,
                        imageUrl: product.imageUrl,
                        color: product.colors[_selectedColorIndex],
                        size: _selectedSize,
                        quantity: _quantity,
                      ));
                      
                      // Reset loading state after a delay
                      await Future.delayed(const Duration(milliseconds: 500));
                      if (mounted) {
                        setState(() => _isAddingToCart = false);
                      }
                      
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const CheckoutScreen(initialStep: 1)),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                    ),
                    child: const Text('Buy Now', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSpecItem(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 14, color: AppTheme.primary),
        const SizedBox(width: 4),
        Text(text, style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
      ],
    );
  }

  void _showAddReviewDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Write a Review'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _reviewController,
              decoration: const InputDecoration(
                labelText: 'Your Review',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _ratingController,
              decoration: const InputDecoration(
                labelText: 'Rating (1-5)',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (_reviewController.text.isNotEmpty && _ratingController.text.isNotEmpty) {
                final rating = double.tryParse(_ratingController.text) ?? 0;
                if (rating >= 1 && rating <= 5) {
                  setState(() {
                    reviews.add(Review(
                      author: 'You',
                      comment: _reviewController.text,
                      rating: rating,
                      date: DateTime.now().toString().substring(0, 10),
                      helpful: false,
                    ));
                  });
                  _reviewController.clear();
                  _ratingController.clear();
                  Navigator.pop(context);
                }
              }
            },
            child: const Text('Submit'),
          ),
        ],
      ),
    );
  }

  Widget _buildReviewCard(Review review) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  review.author,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  review.date,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: List.generate(5, (i) => Icon(
                i < review.rating ? Icons.star : Icons.star_border,
                color: AppTheme.starYellow,
                size: 16,
              )),
            ),
            const SizedBox(height: 8),
            Text(review.comment),
            const SizedBox(height: 8),
            Row(
              children: [
                TextButton(
                  onPressed: () {
                    setState(() {
                      // Toggle helpful status (simplified)
                    });
                  },
                  child: Text('Helpful (${review.helpful ? 1 : 0})'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Product'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Are you sure you want to delete "${widget.product.name}"?'),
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
              _deleteProduct();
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

  void _deleteProduct() {
    final success = ProductService.deleteProduct(widget.product.id);
    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${widget.product.name} deleted successfully'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context); // Go back to shop screen
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to delete ${widget.product.name}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}
