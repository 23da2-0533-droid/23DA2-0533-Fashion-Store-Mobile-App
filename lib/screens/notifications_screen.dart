import 'package:flutter/material.dart';
import '../theme.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<_NotifItem> _orderNotifs = [
    _NotifItem(Icons.local_shipping, Colors.blue, 'Order Shipped', 'Your order #MH-20241205 has been shipped!', '2 hours ago', true),
    _NotifItem(Icons.check_circle, AppTheme.freeShipGreen, 'Delivered', 'Order #MH-20241198 delivered successfully.', '2 days ago', false),
    _NotifItem(Icons.inventory_2, AppTheme.primary, 'Order Confirmed', 'Order #MH-20241205 has been confirmed.', '3 days ago', false),
  ];

  final List<_NotifItem> _promoNotifs = [
    _NotifItem(Icons.local_offer, AppTheme.saleRed, 'Flash Sale - 40% OFF', 'Entire Summer Collection! Ends tonight!', '5 hours ago', true),
    _NotifItem(Icons.favorite, Colors.pink, 'Wishlist Alert', 'Wool Blend Coat is now 20% off!', '3 days ago', false),
    _NotifItem(Icons.card_giftcard, Colors.purple, 'Reward Earned', 'You earned 250 MH Points!', '5 days ago', false),
  ];

  final List<_NotifItem> _activityNotifs = [
    _NotifItem(Icons.fiber_new, AppTheme.primary, 'New Arrivals', 'Autumn/Winter 2024 Collection is live!', '1 day ago', true),
    _NotifItem(Icons.star, Colors.amber, 'Rate Your Purchase', 'How was the Silk Midi Dress?', '1 week ago', false),
    _NotifItem(Icons.workspace_premium, Colors.teal, 'Gold Tier!', 'You\'ve been upgraded to Gold!', '2 weeks ago', false),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.primary,
        title: const Text('Notifications', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                for (var n in _orderNotifs) { n.isUnread = false; }
                for (var n in _promoNotifs) { n.isUnread = false; }
                for (var n in _activityNotifs) { n.isUnread = false; }
              });
            },
            child: const Text('Read All', style: TextStyle(color: Colors.white, fontSize: 13)),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white60,
          indicatorColor: Colors.white,
          indicatorWeight: 3,
          labelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
          tabs: const [
            Tab(text: 'Orders'),
            Tab(text: 'Promotions'),
            Tab(text: 'Activity'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildNotifList(_orderNotifs),
          _buildNotifList(_promoNotifs),
          _buildNotifList(_activityNotifs),
        ],
      ),
    );
  }

  Widget _buildNotifList(List<_NotifItem> items) {
    if (items.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.notifications_off_outlined, size: 64, color: Colors.grey.shade300),
            const SizedBox(height: 12),
            const Text('No notifications', style: TextStyle(fontSize: 16, color: AppTheme.secondary)),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 4),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return GestureDetector(
          onTap: () => setState(() => item.isUnread = false),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: item.isUnread ? AppTheme.primary.withOpacity(0.04) : Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: item.color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(item.icon, color: item.color, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(item.title, style: TextStyle(fontSize: 14, fontWeight: item.isUnread ? FontWeight.bold : FontWeight.w500)),
                          ),
                          if (item.isUnread)
                            Container(width: 8, height: 8, decoration: BoxDecoration(color: AppTheme.primary, shape: BoxShape.circle)),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(item.subtitle, style: TextStyle(fontSize: 12, color: Colors.grey.shade600, height: 1.4)),
                      const SizedBox(height: 6),
                      Text(item.time, style: TextStyle(fontSize: 10, color: Colors.grey.shade400)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _NotifItem {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final String time;
  bool isUnread;

  _NotifItem(this.icon, this.color, this.title, this.subtitle, this.time, this.isUnread);
}
