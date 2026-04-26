import 'package:flutter/material.dart';
import '../theme.dart';

class LicensesScreen extends StatelessWidget {
  const LicensesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.primary,
        title: const Text('Licenses', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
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
                      const Icon(Icons.info_outline, color: AppTheme.primary, size: 28),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'Open Source Licenses',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppTheme.primary),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'MH Fashions uses open source software and libraries. We are grateful to the developers who maintain these projects.',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Flutter Framework
            _buildLicenseItem(
              'Flutter',
              'BSD 3-Clause License',
              'Flutter is Google\'s UI toolkit for building beautiful, natively compiled applications for mobile, web, and desktop from a single codebase.',
              '© 2014 Google Inc.',
              'https://flutter.dev',
            ),
            
            // Provider
            _buildLicenseItem(
              'Provider',
              'MIT License',
              'A mixture between dependency injection and state management, built with widgets for widgets.',
              '© 2019 Remi Rousselet',
              'https://pub.dev/packages/provider',
            ),
            
            // HTTP
            _buildLicenseItem(
              'HTTP',
              'BSD 3-Clause License',
              'A composable, Future-based library for making HTTP requests.',
              '© 2014 Google Inc.',
              'https://pub.dev/packages/http',
            ),
            
            // Shared Preferences
            _buildLicenseItem(
              'Shared Preferences',
              'BSD 3-Clause License',
              'Flutter plugin for reading and writing simple key-value pairs.',
              '© 2017 Flutter Authors',
              'https://pub.dev/packages/shared_preferences',
            ),
            
            // Image Picker
            _buildLicenseItem(
              'Image Picker',
              'BSD 3-Clause License',
              'Flutter plugin for selecting images from the Android and iOS image library.',
              '© 2018 Flutter Authors',
              'https://pub.dev/packages/image_picker',
            ),
            
            // Path Provider
            _buildLicenseItem(
              'Path Provider',
              'BSD 3-Clause License',
              'Flutter plugin for commonly used locations on the filesystem.',
              '© 2017 Flutter Authors',
              'https://pub.dev/packages/path_provider',
            ),
            
            // URL Launcher
            _buildLicenseItem(
              'URL Launcher',
              'BSD 3-Clause License',
              'Flutter plugin for launching a URL in the mobile platform.',
              '© 2017 Flutter Authors',
              'https://pub.dev/packages/url_launcher',
            ),
            
            // Cached Network Image
            _buildLicenseItem(
              'Cached Network Image',
              'MIT License',
              'Flutter library to show images from the internet and keep them in the cache directory.',
              '© 2017 Baseflow',
              'https://pub.dev/packages/cached_network_image',
            ),
            
            // Flutter SVG
            _buildLicenseItem(
              'Flutter SVG',
              'MIT License',
              'Flutter package to render SVG images.',
              '© 2017 Dan Field',
              'https://pub.dev/packages/flutter_svg',
            ),
            
            // Google Fonts
            _buildLicenseItem(
              'Google Fonts',
              'Apache License 2.0',
              'Flutter package to use fonts from fonts.google.com.',
              '© 2019 Google Inc.',
              'https://pub.dev/packages/google_fonts',
            ),
            
            // Material Icons
            _buildLicenseItem(
              'Material Icons',
              'Apache License 2.0',
              'Material Design icons are delightful, beautifully crafted icons for common actions and items.',
              '© 2014 Google Inc.',
              'https://fonts.google.com/icons',
            ),
            
            // Cupertino Icons
            _buildLicenseItem(
              'Cupertino Icons',
              'MIT License',
              'Cupertino icons for Flutter applications.',
              '© 2018 Flutter Authors',
              'https://pub.dev/packages/cupertino_icons',
            ),
            
            // Intl
            _buildLicenseItem(
              'Intl',
              'BSD 3-Clause License',
              'Internationalization and localization facilities.',
              '© 2014 Google Inc.',
              'https://pub.dev/packages/intl',
            ),
            
            // JSON Annotation
            _buildLicenseItem(
              'JSON Annotation',
              'BSD 3-Clause License',
              'Annotations for the json_serializable package that allow customizing how a class is serialized.',
              '© 2018 Google Inc.',
              'https://pub.dev/packages/json_annotation',
            ),
            
            const SizedBox(height: 24),
            
            // License Summary
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue.withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'License Summary',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blue),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'This application uses open source software under various licenses, primarily MIT, BSD, and Apache 2.0 licenses. These licenses allow us to use, modify, and distribute the software while respecting the original developers\' work.',
                    style: TextStyle(fontSize: 14, color: Colors.blue),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Third-Party Notice
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.orange.withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Third-Party Notice',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.orange),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'The software listed above is provided by third parties and is subject to their respective license terms. MH Fashions is not responsible for the content or functionality of third-party software.',
                    style: TextStyle(fontSize: 14, color: Colors.orange),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 32),
            
            // Close Button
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
                child: const Text('Close', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
            
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildLicenseItem(
    String name,
    String license,
    String description,
    String copyright,
    String url,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.secondary.withOpacity(0.3)),
      ),
      child: ExpansionTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppTheme.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.code, color: AppTheme.primary, size: 20),
        ),
        title: Text(
          name,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          license,
          style: const TextStyle(fontSize: 12, color: AppTheme.primary, fontWeight: FontWeight.w600),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  description,
                  style: const TextStyle(fontSize: 14, height: 1.5),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.copyright, size: 16, color: Colors.grey),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        copyright,
                        style: const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.link, size: 16, color: Colors.grey),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        url,
                        style: const TextStyle(fontSize: 12, color: Colors.blue),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
