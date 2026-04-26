import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'cart_item.dart';

class CartModel extends ChangeNotifier {
  List<CartItem> _items = [];

  CartModel() {
    _loadCart();
  }

  List<CartItem> get items => _items;

  Future<void> _saveCart() async {
    final prefs = await SharedPreferences.getInstance();
    final String encodedData = jsonEncode(_items.map((item) => item.toJson()).toList());
    await prefs.setString('shopping_cart', encodedData);
  }

  Future<void> _loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final String? cartData = prefs.getString('shopping_cart');
    if (cartData != null) {
      final List<dynamic> decodedData = jsonDecode(cartData);
      _items = decodedData.map((item) => CartItem.fromJson(item)).toList();
      notifyListeners();
    }
  }

  bool _isAddingItem = false;

  void addItem(CartItem item) {
    // Prevent multiple rapid additions
    if (_isAddingItem) return;
    _isAddingItem = true;
    
    final existingIndex = _items.indexWhere((i) => 
      i.id == item.id && i.color == item.color && i.size == item.size
    );

    if (existingIndex >= 0) {
      _items[existingIndex].quantity += item.quantity;
    } else {
      _items.add(item);
    }
    
    _saveCart();
    notifyListeners();
    
    // Reset flag after a short delay to prevent rapid taps
    Future.delayed(const Duration(milliseconds: 300), () {
      _isAddingItem = false;
    });
  }

  void removeItem(CartItem item) {
    _items.remove(item);
    _saveCart();
    notifyListeners();
  }

  bool _isUpdatingQuantity = false;

  void incrementQuantity(CartItem item) {
    if (_isUpdatingQuantity) return;
    _isUpdatingQuantity = true;
    
    item.quantity++;
    _saveCart();
    notifyListeners();
    
    Future.delayed(const Duration(milliseconds: 200), () {
      _isUpdatingQuantity = false;
    });
  }

  void decrementQuantity(CartItem item) {
    if (_isUpdatingQuantity || item.quantity <= 1) return;
    _isUpdatingQuantity = true;
    
    item.quantity--;
    _saveCart();
    notifyListeners();
    
    Future.delayed(const Duration(milliseconds: 200), () {
      _isUpdatingQuantity = false;
    });
  }

  void clearCart() {
    _items.clear();
    _saveCart();
    notifyListeners();
  }

  double get subtotal {
    return _items.fold(0, (total, item) => total + (item.price * item.quantity));
  }

  double get tax {
    return subtotal * 0.08; 
  }

  double get total {
    return subtotal + tax; 
  }

  double get shippingThreshold => 500.0;
  
  double get amountToFreeShipping {
    final remaining = shippingThreshold - subtotal;
    return remaining > 0 ? remaining : 0;
  }
}
