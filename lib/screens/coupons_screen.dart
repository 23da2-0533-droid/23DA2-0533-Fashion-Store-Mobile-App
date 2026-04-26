import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme.dart';
import '../utils/currency.dart';

class CouponsScreen extends StatefulWidget {
  const CouponsScreen({super.key});

  @override
  State<CouponsScreen> createState() => _CouponsScreenState();
}

class _CouponsScreenState extends State<CouponsScreen> {
  final _codeController = TextEditingController();

  final List<_Coupon> _coupons = [
    _Coupon('SUMMER40', '40% OFF', 'On entire Summer Collection', 'Min. order LKR 6,000.00', 'Apr 30, 2026', AppTheme.primary, true),
    _Coupon('MHGOLD25', '25% OFF', 'Gold Member exclusive discount', 'Min. order LKR 3,600.00', 'May 15, 2026', Colors.amber.shade700, true),
    _Coupon('NEWUSER50', '50% OFF', 'Welcome offer for first order', 'Min. order LKR 2,400.00', 'Dec 31, 2026', AppTheme.freeShipGreen, true),
    _Coupon('FREESHIP', 'FREE SHIPPING', 'Free delivery on all orders', 'Min. order LKR 9,000.00', 'Jun 30, 2026', Colors.blue, true),
    _Coupon('KIDS30', '30% OFF', 'All Kids wear this month', 'Min. order LKR 3,000.00', 'Apr 30, 2026', Colors.pink, true),
    _Coupon('WINTER25', '25% OFF', 'Winter clearance - Expired', 'Min. order LKR 4,800.00', 'Mar 31, 2026', Colors.grey, false),
  ];

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final active = _coupons.where((c) => c.isActive).toList();
    final expired = _coupons.where((c) => !c.isActive).toList();

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.primary,
        title: const Text('Coupons & Offers', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          // Enter code
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _codeController,
                    decoration: InputDecoration(
                      hintText: 'Enter voucher code',
                      hintStyle: TextStyle(fontSize: 13, color: Colors.grey.shade400),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(6), borderSide: BorderSide(color: Colors.grey.shade300)),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Voucher applied!'), backgroundColor: AppTheme.primary, behavior: SnackBarBehavior.floating),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                  ),
                  child: const Text('APPLY', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Active coupons
          Text('Available Coupons (${active.length})', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ...active.map((c) => _buildCouponCard(c)),

          if (expired.isNotEmpty) ...[
            const SizedBox(height: 20),
            const Text('Expired', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppTheme.secondary)),
            const SizedBox(height: 10),
            ...expired.map((c) => _buildCouponCard(c)),
          ],
        ],
      ),
    );
  }

  Widget _buildCouponCard(_Coupon coupon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: coupon.isActive ? coupon.color.withValues(alpha: 0.3) : Colors.grey.shade200),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            // Left badge
            Container(
              width: 85,
              decoration: BoxDecoration(
                color: coupon.color.withValues(alpha: coupon.isActive ? 1 : 0.3),
                borderRadius: const BorderRadius.horizontal(left: Radius.circular(10)),
              ),
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        coupon.discount,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w900),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Right details
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(coupon.description, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: coupon.isActive ? AppTheme.onBackground : Colors.grey)),
                    const SizedBox(height: 4),
                    Text('${coupon.minOrder} • Valid until ${coupon.validUntil}',
                        style: TextStyle(fontSize: 10, color: Colors.grey.shade500)),
                    const SizedBox(height: 8),
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(4),
                        onTap: coupon.isActive
                            ? () {
                                Clipboard.setData(ClipboardData(text: coupon.code));
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Row(
                                      children: [
                                        const Icon(Icons.check_circle, color: Colors.white),
                                        const SizedBox(width: 8),
                                        Text('Code "${coupon.code}" copied!'),
                                      ],
                                    ),
                                    backgroundColor: coupon.color,
                                    behavior: SnackBarBehavior.floating,
                                    duration: const Duration(seconds: 2),
                                  ),
                                );
                              }
                            : null,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: coupon.isActive ? coupon.color.withValues(alpha: 0.1) : Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: coupon.isActive ? coupon.color.withValues(alpha: 0.3) : Colors.grey.shade300, style: BorderStyle.solid),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              coupon.code,
                              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1, color: coupon.isActive ? coupon.color : Colors.grey),
                            ),
                            const SizedBox(width: 6),
                            Icon(coupon.isActive ? Icons.copy : Icons.block, size: 14, color: coupon.isActive ? coupon.color : Colors.grey),
                          ],
                        ),
                      ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Coupon {
  final String code, discount, description, minOrder, validUntil;
  final Color color;
  final bool isActive;
  _Coupon(this.code, this.discount, this.description, this.minOrder, this.validUntil, this.color, this.isActive);
}
