import 'package:flutter/material.dart';
import '../theme.dart';
import '../utils/currency.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.primary,
        title: const Text('About MH Fashions', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Brand header
            Container(
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 30),
              child: Column(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: AppTheme.primary,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Center(
                      child: Text('MH', style: TextStyle(fontSize: 34, fontWeight: FontWeight.w900, color: Colors.white)),
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text('MH FASHIONS', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AppTheme.primary, letterSpacing: 2)),
                  const SizedBox(height: 4),
                  Text('Shop Smart, Live Better', style: TextStyle(fontSize: 13, color: Colors.grey.shade500)),
                  const SizedBox(height: 4),
                  Text('Version 1.0.0', style: TextStyle(fontSize: 11, color: Colors.grey.shade400)),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // Stats
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Row(
                children: [
                  _buildStat('50K+', 'Customers'),
                  _buildVerticalDivider(),
                  _buildStat('500+', 'Products'),
                  _buildVerticalDivider(),
                  _buildStat('25+', 'Countries'),
                  _buildVerticalDivider(),
                  _buildStat('4.8', 'Rating'),
                ],
              ),
            ),

            const SizedBox(height: 8),

            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('About Us', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text(
                    'MH Fashions was founded in 2022 with a mission to make premium fashion accessible to everyone. We curate the best styles from around the world, offering quality clothing for Women, Men, and Kids at affordable prices.',
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade600, height: 1.6),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Every piece in our collection is thoughtfully designed, blending contemporary trends with classic sophistication. We believe in the power of well-crafted clothing to transform not just your look, but your confidence.',
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade600, height: 1.6),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // Why choose 
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Why Choose Us?', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  _buildFeature(Icons.verified, AppTheme.primary, '100% Authentic', 'All products are genuine and hand-picked'),
                  _buildFeature(Icons.local_shipping, AppTheme.freeShipGreen, 'Free Shipping', 'Free delivery on orders above ${formatLkrFromUsd(50)}'),
                  _buildFeature(Icons.replay, Colors.blue, 'Easy Returns', '15-Day hassle-free return policy'),
                  _buildFeature(Icons.headset_mic, Colors.purple, '24/7 Support', 'Always here to help you'),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // Contact Info
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Contact Us', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  _buildContactRow(Icons.email_outlined, 'support@mhfashions.com'),
                  _buildContactRow(Icons.phone_outlined, '+1 (555) 123-4567'),
                  _buildContactRow(Icons.location_on_outlined, '123 Fashion Avenue, NY 10001'),
                  _buildContactRow(Icons.access_time, 'Mon - Sat: 9AM - 9PM'),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // Social
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Follow Us', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildSocialItem(Icons.camera_alt, 'Instagram', Colors.pink),
                      _buildSocialItem(Icons.play_circle, 'YouTube', const Color(0xFFF85606)),
                      _buildSocialItem(Icons.chat, 'Twitter', Colors.blue),
                      _buildSocialItem(Icons.thumb_up, 'Facebook', Colors.indigo),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  static Widget _buildStat(String value, String label) {
    return Expanded(
      child: Column(
        children: [
          Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppTheme.primary)),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
        ],
      ),
    );
  }

  static Widget _buildVerticalDivider() {
    return Container(width: 1, height: 30, color: Colors.grey.shade200);
  }

  Widget _buildFeature(IconData icon, Color color, String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                Text(subtitle, style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, color: AppTheme.primary, size: 20),
          const SizedBox(width: 12),
          Text(text, style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
        ],
      ),
    );
  }

  Widget _buildSocialItem(IconData icon, String label, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
          child: Icon(icon, color: color, size: 22),
        ),
        const SizedBox(height: 6),
        Text(label, style: TextStyle(fontSize: 10, color: Colors.grey.shade600)),
      ],
    );
  }
}
