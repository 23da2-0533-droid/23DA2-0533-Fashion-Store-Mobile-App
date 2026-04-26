import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/theme_model.dart';
import '../models/currency_model.dart';
import '../theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _pushNotifications = true;
  bool _emailNotifications = false;
  bool _smsNotifications = true;
  String _language = 'English';

  @override
  Widget build(BuildContext context) {
    final themeModel = Provider.of<ThemeModel>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final tileColor = isDark ? Theme.of(context).cardColor : Colors.white;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.primary,
        title: const Text('Settings', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        children: [
          const SizedBox(height: 8),

          // Account
          _buildSectionHeader('Profile'),
          _buildTile('Edit Profile', Icons.person_outline, onTap: () => Navigator.pushNamed(context, '/edit-profile')),
          _buildTile('Change Password', Icons.lock_outline, onTap: () => Navigator.pushNamed(context, '/change-password')),
          _buildTile('Phone Number', Icons.phone_outlined, subtitle: '+1 (555) 123-4567', onTap: () => Navigator.pushNamed(context, '/phone-number')),
          _buildTile('Log Out', Icons.logout, onTap: () {
            showDialog(
              context: context,
              builder: (ctx) => AlertDialog(
                title: const Text('Log Out'),
                content: const Text('Are you sure you want to log out?'),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(ctx).pop();
                      Navigator.pushReplacementNamed(context, '/login');
                    },
                    child: const Text('Yes'),
                  ),
                  TextButton(
                    onPressed: () => Navigator.of(ctx).pop(),
                    child: const Text('Cancel'),
                  ),
                ],
              ),
            );
          }),

          const SizedBox(height: 8),

          // Notifications
          _buildSectionHeader('Notifications'),
          _buildSwitchTile('Push Notifications', Icons.notifications_outlined, _pushNotifications, (v) => setState(() => _pushNotifications = v)),
          _buildSwitchTile('Email Notifications', Icons.email_outlined, _emailNotifications, (v) => setState(() => _emailNotifications = v)),
          _buildSwitchTile('SMS Notifications', Icons.sms_outlined, _smsNotifications, (v) => setState(() => _smsNotifications = v)),

          const SizedBox(height: 8),

          // Preferences
          _buildSectionHeader('Preferences'),
          _buildTile('Language', Icons.language, subtitle: _language, onTap: () {
            showDialog(
              context: context,
              builder: (ctx) => SimpleDialog(
                title: const Text('Select Language'),
                children: ['English', 'Tamil', 'Hindi', 'Arabic'].map((lang) {
                  return SimpleDialogOption(
                    child: Text(lang, style: TextStyle(fontWeight: _language == lang ? FontWeight.bold : FontWeight.normal)),
                    onPressed: () {
                      setState(() => _language = lang);
                      Navigator.pop(ctx);
                    },
                  );
                }).toList(),
              ),
            );
          }),
          _buildSwitchTile('Dark Mode', Icons.dark_mode_outlined, themeModel.isDarkMode, (v) => themeModel.setDarkMode(v)),
          Consumer<CurrencyModel>(
                builder: (context, currencyModel, _) {
                  return _buildTile(
                    'Currency', 
                    Icons.attach_money, 
                    subtitle: '${currencyModel.selectedCurrency} (${currencyModel.selectedCurrencySymbol})',
                    onTap: () => Navigator.pushNamed(context, '/currency'),
                  );
                },
              ),

          const SizedBox(height: 8),

          // Legal
          _buildSectionHeader('Legal'),
          _buildTile('Terms of Service', Icons.description_outlined, onTap: () => Navigator.pushNamed(context, '/terms-of-service')),
          _buildTile('Privacy Policy', Icons.privacy_tip_outlined, onTap: () => Navigator.pushNamed(context, '/privacy-policy')),
          _buildTile('Licenses', Icons.info_outline, onTap: () => Navigator.pushNamed(context, '/licenses')),

          const SizedBox(height: 8),

          // App info
          Container(
            color: tileColor,
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Text('MH Fashions v1.0.0', style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
                const SizedBox(height: 4),
                Text('© 2026 MH Fashions. All rights reserved.', style: TextStyle(fontSize: 11, color: Colors.grey.shade400)),
              ],
            ),
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    final tileColor = Theme.of(context).brightness == Brightness.dark ? Theme.of(context).cardColor : Colors.white;
    return Container(
      color: tileColor,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
      child: Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildTile(String title, IconData icon, {String? subtitle, VoidCallback? onTap}) {
    final tileColor = Theme.of(context).brightness == Brightness.dark ? Theme.of(context).cardColor : Colors.white;
    return Container(
      color: tileColor,
      child: ListTile(
        leading: Icon(icon, color: AppTheme.primary, size: 22),
        title: Text(title, style: const TextStyle(fontSize: 14)),
        subtitle: subtitle != null ? Text(subtitle, style: TextStyle(fontSize: 12, color: Colors.grey.shade500)) : null,
        trailing: const Icon(Icons.chevron_right, color: AppTheme.secondary, size: 20),
        onTap: onTap,
      ),
    );
  }

  Widget _buildSwitchTile(String title, IconData icon, bool value, ValueChanged<bool> onChanged) {
    final tileColor = Theme.of(context).brightness == Brightness.dark ? Theme.of(context).cardColor : Colors.white;
    return Container(
      color: tileColor,
      child: ListTile(
        leading: Icon(icon, color: AppTheme.primary, size: 22),
        title: Text(title, style: const TextStyle(fontSize: 14)),
        trailing: Switch(
          value: value,
          onChanged: onChanged,
          activeThumbColor: AppTheme.primary,
        ),
      ),
    );
  }
}
