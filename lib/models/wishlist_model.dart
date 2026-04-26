import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WishlistItem {
  final String id;
  final String name;
  final String imageUrl;
  final double price;

  WishlistItem({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.price,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'imageUrl': imageUrl,
    'price': price,
  };

  factory WishlistItem.fromJson(Map<String, dynamic> json) => WishlistItem(
    id: json['id'],
    name: json['name'],
    imageUrl: json['imageUrl'],
    price: json['price'],
  );
}

class WishlistModel extends ChangeNotifier {
  List<WishlistItem> _items = [];

  WishlistModel() {
    _loadWishlist();
  }

  List<WishlistItem> get items => _items;
  int get count => _items.length;

  Future<void> _saveWishlist() async {
    final prefs = await SharedPreferences.getInstance();
    final String encodedData = jsonEncode(_items.map((item) => item.toJson()).toList());
    await prefs.setString('wishlist', encodedData);
  }

  Future<void> _loadWishlist() async {
    final prefs = await SharedPreferences.getInstance();
    final String? wishlistData = prefs.getString('wishlist');
    if (wishlistData != null) {
      final List<dynamic> decodedData = jsonDecode(wishlistData);
      _items = decodedData.map((item) => WishlistItem.fromJson(item)).toList();
      notifyListeners();
    }
  }

  void addItem(WishlistItem item) {
    if (!_items.any((i) => i.id == item.id)) {
      _items.add(item);
      _saveWishlist();
      notifyListeners();
    }
  }

  void removeItem(String id) {
    _items.removeWhere((item) => item.id == id);
    _saveWishlist();
    notifyListeners();
  }

  bool isInWishlist(String id) {
    return _items.any((item) => item.id == id);
  }

  void clear() {
    _items.clear();
    _saveWishlist();
    notifyListeners();
  }
}
