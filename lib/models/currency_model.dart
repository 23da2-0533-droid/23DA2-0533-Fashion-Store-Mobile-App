import 'package:flutter/material.dart';

class CurrencyModel extends ChangeNotifier {
  String _selectedCurrency = 'LKR';
  String _selectedCurrencySymbol = 'Rs';
  String _selectedCurrencyName = 'Sri Lankan Rupee';

  final List<Map<String, String>> _currencies = [
    {'code': 'LKR', 'symbol': 'Rs', 'name': 'Sri Lankan Rupee', 'country': 'Sri Lanka'},
    {'code': 'USD', 'symbol': '\$', 'name': 'US Dollar', 'country': 'United States'},
    {'code': 'EUR', 'symbol': '£', 'name': 'Euro', 'country': 'European Union'},
    {'code': 'GBP', 'symbol': '£', 'name': 'British Pound', 'country': 'United Kingdom'},
    {'code': 'INR', 'symbol': '£', 'name': 'Indian Rupee', 'country': 'India'},
    {'code': 'AED', 'symbol': 'AED', 'name': 'UAE Dirham', 'country': 'United Arab Emirates'},
    {'code': 'SAR', 'symbol': 'SAR', 'name': 'Saudi Riyal', 'country': 'Saudi Arabia'},
    {'code': 'SGD', 'symbol': 'S\$', 'name': 'Singapore Dollar', 'country': 'Singapore'},
    {'code': 'MYR', 'symbol': 'RM', 'name': 'Malaysian Ringgit', 'country': 'Malaysia'},
    {'code': 'AUD', 'symbol': 'A\$', 'name': 'Australian Dollar', 'country': 'Australia'},
    {'code': 'CAD', 'symbol': 'C\$', 'name': 'Canadian Dollar', 'country': 'Canada'},
    {'code': 'JPY', 'symbol': '¥', 'name': 'Japanese Yen', 'country': 'Japan'},
    {'code': 'CNY', 'symbol': '¥', 'name': 'Chinese Yuan', 'country': 'China'},
    {'code': 'THB', 'symbol': '£', 'name': 'Thai Baht', 'country': 'Thailand'},
  ];

  String get selectedCurrency => _selectedCurrency;
  String get selectedCurrencySymbol => _selectedCurrencySymbol;
  String get selectedCurrencyName => _selectedCurrencyName;
  List<Map<String, String>> get currencies => _currencies;

  void setCurrency(String currencyCode) {
    final currency = _currencies.firstWhere((c) => c['code'] == currencyCode);
    _selectedCurrency = currency['code']!;
    _selectedCurrencySymbol = currency['symbol']!;
    _selectedCurrencyName = currency['name']!;
    notifyListeners();
  }

  String formatPrice(double price) {
    return '$_selectedCurrencySymbol${price.toStringAsFixed(2)}';
  }

  Map<String, String> getCurrentCurrency() {
    return _currencies.firstWhere((c) => c['code'] == _selectedCurrency);
  }
}
