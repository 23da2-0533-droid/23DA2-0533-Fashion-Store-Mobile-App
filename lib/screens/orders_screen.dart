import 'package:flutter/material.dart';
import '../theme.dart';
import 'order_details_screen.dart';
import '../utils/currency.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  List<_OrderItem> get _orders => const [
        _OrderItem(
          id: '#INV-20365',
          date: 'Mar 28, 2025',
          items: 2,
          status: _OrderStatus.delivered,
          totalLkr: 4200,
        ),
        _OrderItem(
          id: '#INV-20201',
          date: 'Mar 10, 2025',
          items: 1,
          status: _OrderStatus.delivered,
          totalLkr: 8500,
        ),
        _OrderItem(
          id: '#INV-20111',
          date: 'Feb 18, 2025',
          items: 3,
          status: _OrderStatus.pending,
          totalLkr: 6100,
        ),
        _OrderItem(
          id: '#INV-20042',
          date: 'Jan 04, 2025',
          items: 1,
          status: _OrderStatus.cancelled,
          totalLkr: 1900,
        ),
      ];

  @override
  Widget build(BuildContext context) {
    final orders = _orders;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.primary,
        title: const Text('My Orders', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(44),
          child: DefaultTabController(
            length: 4,
            child: Builder(
              builder: (context) {
                return TabBar(
                  indicatorColor: Colors.white,
                  indicatorWeight: 3,
                  labelColor: Colors.white,
                  unselectedLabelColor: Colors.white.withValues(alpha: 0.75),
                  labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                  tabs: const [
                    Tab(text: 'All'),
                    Tab(text: 'Pending'),
                    Tab(text: 'Delivered'),
                    Tab(text: 'Cancelled'),
                  ],
                  onTap: (_) {},
                );
              },
            ),
          ),
        ),
      ),
      body: DefaultTabController(
        length: 4,
        child: TabBarView(
          children: [
            _OrdersList(orders: orders),
            _OrdersList(orders: orders.where((o) => o.status == _OrderStatus.pending).toList()),
            _OrdersList(orders: orders.where((o) => o.status == _OrderStatus.delivered).toList()),
            _OrdersList(orders: orders.where((o) => o.status == _OrderStatus.cancelled).toList()),
          ],
        ),
      ),
    );
  }
}

enum _OrderStatus { pending, delivered, cancelled }

class _OrderItem {
  const _OrderItem({
    required this.id,
    required this.date,
    required this.items,
    required this.status,
    required this.totalLkr,
  });

  final String id;
  final String date;
  final int items;
  final _OrderStatus status;
  final num totalLkr;
}

class _OrdersList extends StatelessWidget {
  const _OrdersList({required this.orders});

  final List<_OrderItem> orders;

  @override
  Widget build(BuildContext context) {
    if (orders.isEmpty) {
      return Center(
        child: Text('No orders', style: TextStyle(color: Colors.grey.shade600)),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      itemCount: orders.length,
      itemBuilder: (context, index) {
        return _OrderCard(order: orders[index]);
      },
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({required this.order});

  final _OrderItem order;

  Color get _statusColor {
    return switch (order.status) {
      _OrderStatus.delivered => AppTheme.freeShipGreen,
      _OrderStatus.pending => const Color(0xFF6B7280),
      _OrderStatus.cancelled => AppTheme.saleRed,
    };
  }

  String get _statusLabel {
    return switch (order.status) {
      _OrderStatus.delivered => 'Delivered',
      _OrderStatus.pending => 'Pending',
      _OrderStatus.cancelled => 'Cancelled',
    };
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => const OrderDetailsScreen()));
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 6)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    order.id,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: _statusColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    _statusLabel,
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: _statusColor),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              '${order.items} item${order.items > 1 ? 's' : ''} · ${order.date}',
              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
            ),
            const Divider(height: 22),
            Row(
              children: [
                Expanded(
                  child: Text(
                    formatLkr(order.totalLkr),
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: AppTheme.primary),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Reorder added to cart'), behavior: SnackBarBehavior.floating),
                    );
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: AppTheme.primary.withValues(alpha: 0.10),
                    foregroundColor: AppTheme.primary,
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                  ),
                  child: const Text('Reorder', style: TextStyle(fontWeight: FontWeight.w800)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
