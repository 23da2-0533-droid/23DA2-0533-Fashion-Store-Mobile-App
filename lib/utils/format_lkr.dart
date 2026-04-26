import '../models/product.dart';

class CurrencyFormatter {
  static String formatLkrFromUsd(double usdAmount) {
    // Convert USD to LKR at current exchange rate (example: 1 USD = 320 LKR)
    final lkrAmount = usdAmount * 320;
    
    // Format with LKR currency symbol
    final formatted = lkrAmount.toStringAsFixed(2);
    
    return 'LKR $formatted';
  }
}
