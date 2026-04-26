import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme.dart';
import '../models/wishlist_model.dart';
import '../models/product.dart';
import '../models/product_service.dart';
import '../utils/currency.dart';
import 'product_screen.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.primary,
        title: Consumer<WishlistModel>(
          builder: (context, wishlist, _) {
            return Text('My Wishlist (${wishlist.count})', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold));
          },
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Consumer<WishlistModel>(
        builder: (context, wishlist, _) {
          if (wishlist.count == 0) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_border, size: 80, color: Colors.grey.shade300),
                  const SizedBox(height: 16),
                  const Text('Your wishlist is empty', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text('Save items you love here', style: TextStyle(color: Colors.grey.shade500)),
                ],
              ),
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(4),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.65,
              crossAxisSpacing: 4,
              mainAxisSpacing: 4,
            ),
            itemCount: wishlist.items.length,
            itemBuilder: (context, index) {
              final wishItem = wishlist.items[index];
              final discount = (10 + (wishItem.price.toInt() % 35));

              // Try to find the full product for navigation
              Product? fullProduct;
              try {
                fullProduct = ProductService.allProducts.firstWhere((p) => p.id == wishItem.id);
              } catch (_) {
                fullProduct = null;
              }

              return GestureDetector(
                onTap: fullProduct != null
                    ? () => Navigator.push(context, MaterialPageRoute(builder: (_) => ProductScreen(product: fullProduct!)))
                    : null,
                child: Container(
                  color: Colors.white,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 3,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            wishItem.imageUrl.startsWith('http')
                                ? Image.network(wishItem.imageUrl, fit: BoxFit.contain,
                                    errorBuilder: (_, _, _) => Container(color: Colors.grey.shade100, child: const Icon(Icons.image, color: Colors.grey)))
                                : Image.asset(wishItem.imageUrl, fit: BoxFit.contain,
                                    errorBuilder: (_, _, _) => Container(color: Colors.grey.shade100, child: const Icon(Icons.image, color: Colors.grey))),
                            Positioned(
                              top: 6,
                              right: 6,
                              child: GestureDetector(
                                onTap: () => wishlist.removeItem(wishItem.id),
                                child: Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                                  child: const Icon(Icons.favorite, color: AppTheme.saleRed, size: 18),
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
                              Text(wishItem.name, style: const TextStyle(fontSize: 12), maxLines: 2, overflow: TextOverflow.ellipsis),
                              const Spacer(),
                              Text(formatLkrFromUsd(wishItem.price), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primary)),
                              Row(
                                children: [
                                  Text(formatLkrFromUsd(wishItem.price * 1.4),
                                      style: TextStyle(fontSize: 11, color: Colors.grey.shade400, decoration: TextDecoration.lineThrough)),
                                  const SizedBox(width: 6),
                                  Text('-$discount%', style: const TextStyle(fontSize: 11, color: AppTheme.saleRed, fontWeight: FontWeight.bold)),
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
            },
          );
        },
      ),
    );
  }
}
