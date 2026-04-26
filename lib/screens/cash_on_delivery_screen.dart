import 'package:flutter/material.dart';
import '../theme.dart';
import '../utils/currency.dart';
import 'check_order_screen.dart';

class CashOnDeliveryScreen extends StatelessWidget {
  const CashOnDeliveryScreen({
    super.key,
    required this.subtotalAmountUsd,
  });

  final double subtotalAmountUsd;

  @override
  Widget build(BuildContext context) {
    final subtotalLkr = lkrFromUsd(subtotalAmountUsd);
    final feeLkr = (subtotalLkr * 0.06).clamp(0, 100);
    final totalLkr = subtotalLkr + feeLkr;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppTheme.onBackground),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Cash on Delivery',
          style: TextStyle(color: AppTheme.onBackground, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            color: AppTheme.primary.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.payments_outlined, color: AppTheme.primary, size: 18),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'You may pay in cash upon receiving your parcel.',
                            style: TextStyle(fontSize: 13, color: Colors.grey.shade800, height: 1.35),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _bullet(
                      'Cash Payment Fee (6%), with a maximum cap of ${formatLkr(100)} applies only to Cash on Delivery payment method.',
                    ),
                    _bullet('There is no extra fee when using other payment methods.'),
                    _bullet(
                      'If you have opted for cash on delivery (doorstep or collection point), keep the exact change amount required for the payment.',
                    ),
                    _bullet(
                      'Before agreeing to receive the parcel, check if your delivery status has been updated to “Out for Delivery”.',
                    ),
                    _bullet(
                      'Before receiving, confirm that the airway bill shows that the parcel is from MH Fashions.',
                    ),
                    _bullet(
                      'Before you make your payment, confirm your order number, sender information, and tracking number on the parcel.',
                    ),
                  ],
                ),
              ),
            ),
          ),
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Subtotal', style: TextStyle(fontSize: 13, color: Colors.grey.shade700)),
                    Text(formatLkr(subtotalLkr), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Handling Fee(6%)', style: TextStyle(fontSize: 13, color: Colors.grey.shade700)),
                    Text(formatLkr(feeLkr), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Total Amount', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                    Text(
                      formatLkr(totalLkr),
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppTheme.primary),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const CheckOrderScreen(paymentLabel: 'Cash on Delivery')),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                    ),
                    child: const Text('Confirm Order', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _bullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 6),
            child: Icon(Icons.circle, size: 6, color: AppTheme.onSurfaceVariant),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 12.5, color: Colors.grey.shade800, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}

