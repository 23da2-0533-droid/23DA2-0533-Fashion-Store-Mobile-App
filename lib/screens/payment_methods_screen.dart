import 'package:flutter/material.dart';
import '../theme.dart';
import '../utils/currency.dart';

class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({super.key});

  @override
  State<PaymentMethodsScreen> createState() => _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  int _selectedIndex = 0;

  final List<Map<String, dynamic>> _methods = [
    {'type': 'COD', 'title': 'Cash on Delivery', 'subtitle': 'Pay when you receive', 'icon': Icons.money, 'color': AppTheme.freeShipGreen},
    {'type': 'Visa', 'title': 'Visa •••• 4532', 'subtitle': 'Expires 08/27', 'icon': Icons.credit_card, 'color': Colors.blue},
    {'type': 'Master', 'title': 'Mastercard •••• 8901', 'subtitle': 'Expires 12/26', 'icon': Icons.credit_card, 'color': Color(0xFFF85606)},
    {'type': 'Wallet', 'title': 'MH Wallet', 'subtitle': 'Balance: ${formatLkrFromUsd(45)}', 'icon': Icons.account_balance_wallet, 'color': AppTheme.primary},
  ];

  void _setDefaultMethod(int index) {
    setState(() => _selectedIndex = index);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${_methods[index]['title']} set as default'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _deleteMethod(int index) {
    if (_methods[index]['type'] == 'COD') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Cash on Delivery cannot be removed'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final removedTitle = _methods[index]['title'] as String;
    setState(() {
      _methods.removeAt(index);
      if (_methods.isEmpty) {
        _selectedIndex = 0;
      } else if (_selectedIndex >= _methods.length) {
        _selectedIndex = _methods.length - 1;
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$removedTitle removed'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _addPaymentMethod() {
    setState(() {
      _methods.add({
        'type': 'Visa',
        'title': 'Visa •••• 1024',
        'subtitle': 'Expires 09/29',
        'icon': Icons.credit_card,
        'color': Colors.blue,
      });
      _selectedIndex = _methods.length - 1;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('New payment method added'),
        backgroundColor: AppTheme.primary,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.primary,
        title: const Text('Payment Methods', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          const SizedBox(height: 4),
          ...List.generate(_methods.length, (index) {
            final m = _methods[index];
            final selected = _selectedIndex == index;
            return GestureDetector(
              onTap: () => setState(() => _selectedIndex = index),
              child: Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: selected ? AppTheme.primary : Colors.grey.shade200,
                    width: selected ? 2 : 1,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: (m['color'] as Color).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(m['icon'] as IconData, color: m['color'] as Color, size: 24),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(m['title'] as String, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                          const SizedBox(height: 2),
                          Text(m['subtitle'] as String, style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
                        ],
                      ),
                    ),
                    if (selected)
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: AppTheme.primary,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.check, color: Colors.white, size: 16),
                      )
                    else
                      const SizedBox(width: 24),
                    PopupMenuButton<String>(
                      onSelected: (value) {
                        if (value == 'default') {
                          _setDefaultMethod(index);
                        } else if (value == 'delete') {
                          _deleteMethod(index);
                        }
                      },
                      itemBuilder: (context) => const [
                        PopupMenuItem<String>(
                          value: 'default',
                          child: Text('Set as default'),
                        ),
                        PopupMenuItem<String>(
                          value: 'delete',
                          child: Text('Delete'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }),

          const SizedBox(height: 16),

          // Add new method
          OutlinedButton.icon(
            onPressed: _addPaymentMethod,
            icon: const Icon(Icons.add, color: AppTheme.primary),
            label: const Text('Add New Payment Method', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold)),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              side: BorderSide(color: AppTheme.primary.withOpacity(0.5), style: BorderStyle.solid),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 48,
            child: ElevatedButton(
              onPressed: () {
                final selectedMethod = _methods[_selectedIndex];
                Navigator.pop(context, selectedMethod);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: const Text('USE THIS PAYMENT METHOD', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}
