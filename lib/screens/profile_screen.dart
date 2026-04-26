import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme.dart';
import '../models/wishlist_model.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile Header
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFFF85606), Color(0xFFFF7A2E)],
                ),
              ),
              padding: const EdgeInsets.fromLTRB(16, 50, 16, 20),
              child: Column(
                children: [
                  Row(
                    children: [
                      // Avatar
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: const CircleAvatar(
                          backgroundColor: Colors.white24,
                          child: Icon(Icons.person, color: Colors.white, size: 30),
                        ),
                      ),
                      const SizedBox(width: 14),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'MH Fashions',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 4),
                            Row(
                              children: [
                                Icon(Icons.workspace_premium, color: Colors.amber, size: 16),
                                SizedBox(width: 4),
                                Text(
                                  'Gold Member',
                                  style: TextStyle(fontSize: 12, color: Colors.white70),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.settings_outlined, color: Colors.white),
                        onPressed: () => Navigator.pushNamed(context, '/settings'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Stats row
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        _buildStatItem('250', 'MH Points', onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('MH Points: Coming Soon!')),
                      );
                    }),
                        _buildDivider(),
                        Consumer<WishlistModel>(
                          builder: (context, wishlist, _) {
                            return _buildStatItem('${wishlist.count}', 'Wishlist', onTap: () {
                              Navigator.pushNamed(context, '/wishlist');
                            });
                          },
                        ),
                        _buildDivider(),
                        _buildStatItem('5', 'Coupons', onTap: () {
                      Navigator.pushNamed(context, '/coupons');
                    }),
                        _buildDivider(),
                        _buildStatItem('12', 'Orders', onTap: () {
                      Navigator.pushNamed(context, '/orders');
                    }),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // My Orders Section
            Container(
              color: Colors.white,
              margin: const EdgeInsets.only(top: 8),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('My Orders', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        GestureDetector(
                          onTap: () => Navigator.pushNamed(context, '/orders'),
                          child: const Row(
                            children: [
                              Text('View All', style: TextStyle(fontSize: 13, color: AppTheme.secondary)),
                              SizedBox(width: 2),
                              Icon(Icons.chevron_right, size: 18, color: AppTheme.secondary),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildOrderAction(Icons.payment_outlined, 'To Pay', context),
                        _buildOrderAction(Icons.local_shipping_outlined, 'To Ship', context),
                        _buildOrderAction(Icons.inventory_2_outlined, 'To Receive', context),
                        _buildOrderAction(Icons.rate_review_outlined, 'To Review', context),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),

            // My Services
            Container(
              color: Colors.white,
              margin: const EdgeInsets.only(top: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.fromLTRB(16, 14, 16, 4),
                    child: Text('My Services', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                  _buildMenuItem(context, Icons.favorite_outline, 'Wishlist', const Color(0xFFF85606), '/wishlist'),
                  _buildMenuItem(context, Icons.local_offer_outlined, 'Coupons & Offers', const Color(0xFFF85606), '/coupons'),
                  _buildMenuItem(context, Icons.notifications_outlined, 'Notifications', Colors.blue, '/notifications'),
                  _buildMenuItem(context, Icons.payment_outlined, 'Payment Methods', Colors.green, '/payment-methods'),
                  _buildMenuItem(context, Icons.location_on_outlined, 'My Addresses', const Color(0xFFF85606), '/addresses'),
                ],
              ),
            ),

            // General
            Container(
              color: Colors.white,
              margin: const EdgeInsets.only(top: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.fromLTRB(16, 14, 16, 4),
                    child: Text('General', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                  _buildMenuItem(context, Icons.help_outline, 'Help Center', Colors.indigo, null, onTap: () => _showHelpCenter(context)),
                  _buildMenuItem(context, Icons.info_outline, 'About MH Fashions', Colors.blueGrey, '/about'),
                  _buildMenuItem(context, Icons.settings_outlined, 'Settings', Colors.grey, '/settings'),
                ],
              ),
            ),

            // Logout Button
            Container(
              color: Colors.white,
              margin: const EdgeInsets.only(top: 8),
              child: ListTile(
                leading: const Icon(Icons.logout, color: AppTheme.saleRed),
                title: const Text('Log Out', style: TextStyle(color: AppTheme.saleRed, fontWeight: FontWeight.w600)),
                onTap: () {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
                },
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  static Widget _buildStatItem(String value, String label, {VoidCallback? onTap}) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(fontSize: 11, color: Colors.white.withValues(alpha: 0.8)),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _buildDivider() {
    return Container(width: 1, height: 30, color: Colors.white.withValues(alpha: 0.3));
  }

  Widget _buildOrderAction(IconData icon, String label, BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/orders'),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppTheme.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppTheme.primary, size: 24),
          ),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(fontSize: 11, color: AppTheme.onBackground)),
        ],
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context, IconData icon, String title, Color color, String? route, {VoidCallback? onTap}) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: color, size: 20),
      ),
      title: Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.chevron_right, color: AppTheme.secondary, size: 20),
      onTap: onTap ?? (route != null ? () => Navigator.pushNamed(context, route) : null),
    );
  }

  void _showHelpCenter(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Help Center'),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('FAQ', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primary)),
              SizedBox(height: 8),
              Text('• How do I track my order?'),
              SizedBox(height: 4),
              Text('• What is the return policy?'),
              SizedBox(height: 4),
              Text('• How do I contact support?'),
              SizedBox(height: 16),
              Text('Email Support', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primary)),
              SizedBox(height: 8),
              Text('support@mhfashions.com'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
