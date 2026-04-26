import 'package:flutter/material.dart';
import '../theme.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.primary,
        title: const Text('Privacy Policy', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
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
                      const Icon(Icons.privacy_tip_outlined, color: AppTheme.primary, size: 28),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'MH Fashions Privacy Policy',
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
            
            // Introduction
            _buildSection('Introduction', [
              'Welcome to MH Fashions. We respect your privacy and are committed to protecting your personal information. This Privacy Policy explains how we collect, use, and safeguard your information when you use our mobile application and services.',
            ]),
            
            // Information We Collect
            _buildSection('Information We Collect', [
              'When you use MH Fashions, we may collect the following types of information:',
              '',
              'Personal Information:',
              'Name, email address, phone number, and delivery address',
              'Payment information (processed securely through third-party payment gateways)',
              'Profile information and preferences',
              '',
              'Usage Information:',
              'App usage patterns and interactions',
              'Device information and technical data',
              'Location data (with your consent)',
              'Shopping history and wishlist items',
            ]),
            
            // How We Use Your Information
            _buildSection('How We Use Your Information', [
              'We use your information to:',
              '',
              'Provide and maintain our services',
              'Process transactions and deliver orders',
              'Personalize your shopping experience',
              'Send order updates and promotional communications',
              'Improve our app functionality and user experience',
              'Detect and prevent fraud or security issues',
              'Comply with legal obligations',
            ]),
            
            // Information Sharing
            _buildSection('Information Sharing', [
              'We do not sell your personal information. We may share your information only in the following circumstances:',
              '',
              'With service providers who help us operate our business',
              'With payment processors to complete transactions',
              'With delivery partners for order fulfillment',
              'When required by law or to protect our rights',
              'With your explicit consent',
            ]),
            
            // Data Security
            _buildSection('Data Security', [
              'We implement appropriate technical and organizational measures to protect your personal information, including:',
              '',
              'SSL encryption for data transmission',
              'Secure storage of sensitive information',
              'Regular security audits and updates',
              'Employee training on data protection',
              'Limited access to personal data',
            ]),
            
            // Your Rights
            _buildSection('Your Rights', [
              'You have the right to:',
              '',
              'Access and review your personal information',
              'Update or correct your information',
              'Delete your account and associated data',
              'Opt-out of marketing communications',
              'Request a copy of your data',
              'Withdraw consent where applicable',
            ]),
            
            // Cookies and Tracking
            _buildSection('Cookies and Tracking', [
              'Our app may use cookies and similar technologies to:',
              '',
              'Remember your preferences and settings',
              'Analyze app usage and performance',
              'Provide personalized recommendations',
              'Ensure security and prevent fraud',
            ]),
            
            // Children\'s Privacy
            _buildSection('Children\'s Privacy', [
              'Our services are not intended for children under 13. We do not knowingly collect personal information from children under 13. If we become aware that we have collected such information, we will take steps to delete it promptly.',
            ]),
            
            // International Data Transfers
            _buildSection('International Data Transfers', [
              'Your information may be transferred to and processed in countries other than your own. We ensure appropriate safeguards are in place to protect your data in accordance with applicable data protection laws.',
            ]),
            
            // Changes to This Policy
            _buildSection('Changes to This Policy', [
              'We may update this Privacy Policy from time to time. We will notify you of any changes by posting the new policy in the app and updating the "Last Updated" date. Your continued use of the app after such changes constitutes acceptance of the updated policy.',
            ]),
            
            // Contact Information
            _buildSection('Contact Information', [
              'If you have any questions about this Privacy Policy or our data practices, please contact us at:',
              '',
              'Email: privacy@mhfashions.com',
              'Phone: +1 (555) 123-4567',
              'Address: MH Fashions, 123 Fashion Street, NY 10001',
              '',
              'We will respond to your inquiries within 30 days.',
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
                child: const Text('I Understand', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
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
