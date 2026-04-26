import 'package:flutter/material.dart';
import '../theme.dart';

class TermsOfServiceScreen extends StatelessWidget {
  const TermsOfServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.primary,
        title: const Text('Terms of Service', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppTheme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppTheme.primary.withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.description_outlined, color: AppTheme.primary, size: 28),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'MH Fashions Terms of Service',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppTheme.primary),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Last Updated: April 16, 2026',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Acceptance of Terms
            _buildSection('Acceptance of Terms', [
              'By downloading, installing, or using MH Fashions mobile application, you agree to be bound by these Terms of Service. If you do not agree to these terms, please do not use our application.',
            ]),
            
            // Services Description
            _buildSection('Services Description', [
              'MH Fashions is a mobile e-commerce platform that allows users to:',
              '',
              'Browse and purchase fashion products',
              'Create and manage personal accounts',
              'Track orders and delivery status',
              'Save items to wishlist',
              'Receive personalized recommendations',
              'Access customer support services',
            ]),
            
            // User Account
            _buildSection('User Account', [
              'To use certain features of our app, you must create an account. You agree to:',
              '',
              'Provide accurate and complete information',
              'Keep your account credentials secure',
              'Update your information when necessary',
              'Be responsible for all activities under your account',
              'Notify us immediately of unauthorized use',
            ]),
            
            // Products and Pricing
            _buildSection('Products and Pricing', [
              'All products are subject to availability and price changes. We reserve the right to:',
              '',
              'Modify product descriptions and prices',
              'Limit quantities of products purchased',
              'Discontinue products without notice',
              'Reject orders at our discretion',
              '',
              'Prices are displayed in your selected currency and may include applicable taxes.',
            ]),
            
            // Payment Terms
            _buildSection('Payment Terms', [
              'Payment for orders must be made through our approved payment methods. You agree to:',
              '',
              'Provide valid payment information',
              'Authorize payment for your orders',
              'Pay all applicable fees and taxes',
              'Comply with payment processor terms',
              '',
              'All payment processing is handled by secure third-party payment gateways.',
            ]),
            
            // Shipping and Delivery
            _buildSection('Shipping and Delivery', [
              'We strive to deliver orders in a timely manner. However, we are not liable for:',
              '',
              'Delays caused by shipping carriers',
              'Customs or import duties',
              'Incorrect delivery addresses',
              'Force majeure events',
              '',
              'Delivery times are estimates and not guaranteed.',
            ]),
            
            // Returns and Refunds
            _buildSection('Returns and Refunds', [
              'Our return policy allows you to return eligible items within 30 days of delivery. Items must be:',
              '',
              'Unused and in original condition',
              'With all tags and packaging intact',
              'Accompanied by proof of purchase',
              '',
              'Refunds will be processed according to our refund policy and payment method limitations.',
            ]),
            
            // Intellectual Property
            _buildSection('Intellectual Property', [
              'All content in the MH Fashions app, including logos, images, text, and software, is owned by MH Fashions or our licensors and is protected by intellectual property laws. You may not:',
              '',
              'Copy, modify, or distribute our content',
              'Use our trademarks without permission',
              'Reverse engineer our application',
              'Create derivative works',
            ]),
            
            // User Conduct
            _buildSection('User Conduct', [
              'You agree not to use our app for any unlawful or prohibited purposes. Prohibited activities include:',
              '',
              'Posting false or misleading information',
              'Harassing or abusing other users',
              'Attempting to gain unauthorized access',
              'Interfering with app functionality',
              'Violating applicable laws or regulations',
            ]),
            
            // Privacy and Data
            _buildSection('Privacy and Data', [
              'Your privacy is important to us. Our collection and use of your personal information is governed by our Privacy Policy. By using our app, you consent to the collection and use of your information as described in our Privacy Policy.',
            ]),
            
            // Limitation of Liability
            _buildSection('Limitation of Liability', [
              'To the fullest extent permitted by law, MH Fashions shall not be liable for any indirect, incidental, special, or consequential damages arising from your use of our app, including but not limited to:',
              '',
              'Loss of profits or data',
              'Business interruption',
              'Personal injury or property damage',
              'Errors or inaccuracies in content',
            ]),
            
            // Indemnification
            _buildSection('Indemnification', [
              'You agree to indemnify and hold MH Fashions harmless from any claims, damages, or expenses arising from your use of our app or violation of these terms.',
            ]),
            
            // Termination
            _buildSection('Termination', [
              'We may terminate or suspend your account and access to our app at any time, with or without cause, without prior notice. Upon termination, all rights granted to you under these terms will cease.',
            ]),
            
            // Changes to Terms
            _buildSection('Changes to Terms', [
              'We reserve the right to modify these Terms of Service at any time. Changes will be effective immediately upon posting in the app. Your continued use of our app constitutes acceptance of the modified terms.',
            ]),
            
            // Contact Information
            _buildSection('Contact Information', [
              'If you have questions about these Terms of Service, please contact us at:',
              '',
              'Email: legal@mhfashions.com',
              'Phone: +1 (555) 123-4567',
              'Address: MH Fashions, 123 Fashion Street, NY 10001',
            ]),
            
            const SizedBox(height: 32),
            
            // Accept Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: const Text('I Agree', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
            
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, List<String> content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 24),
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primary),
        ),
        const SizedBox(height: 12),
        ...content.map((text) {
          if (text.isEmpty) {
            return const SizedBox(height: 8);
          }
          if (text.endsWith(':')) {
            return Padding(
              padding: const EdgeInsets.only(top: 8, bottom: 4),
              child: Text(
                text,
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppTheme.primary),
              ),
            );
          }
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              text,
              style: const TextStyle(fontSize: 14, height: 1.5, color: Colors.black87),
            ),
          );
        }),
      ],
    );
  }
}
