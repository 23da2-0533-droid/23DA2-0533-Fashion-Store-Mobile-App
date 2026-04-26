import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'cart_item_clean.dart';

class CartModelClean extends ChangeNotifier {
  List<CartItem> _items = [];
  bool _isProcessing = false;
  
  CartModelClean() {
    _loadCart();
  }

  // Getters
  List<CartItem> get items => List.unmodifiable(_items);
  bool get isProcessing => _isProcessing;
  bool get isEmpty => _items.isEmpty;
  int get itemCount => _items.fold(0, (total, item) => total + item.quantity);
  
  // Price calculations
  double get subtotal {
    return _items.fold(0.0, (total, item) => total + item.totalPrice);
  }
  
  double get tax => subtotal * 0.08; // 8% tax
  double get shipping => subtotal >= 500.0 ? 0.0 : 9.99; // Free shipping over $500
  double get total => subtotal + tax + shipping;
  
  double get amountToFreeShipping {
    final remaining = 500.0 - subtotal;
    return remaining > 0 ? remaining : 0.0;
  }

  // Load cart from storage
  Future<void> _loadCart() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? cartData = prefs.getString('shopping_cart_clean');
      
      if (cartData != null) {
        final List<dynamic> decodedData = jsonDecode(cartData);
        _items = decodedData.map((item) => CartItem.fromJson(item)).toList();
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error loading cart: $e');
    }
  }

  // Save cart to storage
  Future<void> _saveCart() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String encodedData = jsonEncode(_items.map((item) => item.toJson()).toList());
      await prefs.setString('shopping_cart_clean', encodedData);
    } catch (e) {
      debugPrint('Error saving cart: $e');
    }
  }

  // Add item to cart with duplicate prevention
  Future<bool> addItem(CartItem newItem) async {
    if (_isProcessing) return false;
    
    _isProcessing = true;
    notifyListeners();
    
    try {
      // Check item already exists
      final existingIndex = _items.indexWhere((item) => item.uniqueKey == newItem.uniqueKey);
      
      if (existingIndex >= 0) {
        // Update quantity item
        final existingItem = _items[existingIndex];
        _items[existingIndex] = existingItem.copyWith(quantity: existingItem.quantity + newItem.quantity);
      } else {
        // new item
        _items.add(newItem);
      }
      
      await _saveCart();
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Error adding item to cart: $e');
      return false;
    } finally {
      _isProcessing = false;
      notifyListeners();
    }
  }

  // Update item quantity with debouncing
  Future<bool> updateQuantity(String uniqueKey, int newQuantity) async {
    if (_isProcessing || newQuantity < 1) return false;
    
    _isProcessing = true;
    notifyListeners();
    
    try {
      final index = _items.indexWhere((item) => item.uniqueKey == uniqueKey);
      if (index >= 0) {
        _items[index] = _items[index].copyWith(quantity: newQuantity);
        await _saveCart();
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('Error updating quantity: $e');
      return false;
    } finally {
      _isProcessing = false;
      notifyListeners();
    }
  }

  Future<bool> incrementQuantity(String uniqueKey) async {
    final item = _items.firstWhere((item) => item.uniqueKey == uniqueKey);
    return updateQuantity(uniqueKey, item.quantity + 1);
  }


  Future<bool> decrementQuantity(String uniqueKey) async {
    final item = _items.firstWhere((item) => item.uniqueKey == uniqueKey);
    if (item.quantity > 1) {
      return updateQuantity(uniqueKey, item.quantity - 1);
    }
    return false;
  }

  // Remove item 
  Future<bool> removeItem(String uniqueKey) async {
    if (_isProcessing) return false;
    
    _isProcessing = true;
    notifyListeners();
    
    try {
      _items.removeWhere((item) => item.uniqueKey == uniqueKey);
      await _saveCart();
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Error removing item from cart: $e');
      return false;
    } finally {
      _isProcessing = false;
      notifyListeners();
    }
  }

  // Clear entire 
  Future<bool> clearCart() async {
    if (_isProcessing) return false;
    
    _isProcessing = true;
    notifyListeners();
    
    try {
      _items.clear();
      await _saveCart();
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Error clearing cart: $e');
      return false;
    } finally {
      _isProcessing = false;
      notifyListeners();
    }
  }

  // Get item
  CartItem? getItem(String uniqueKey) {
    try {
      return _items.firstWhere((item) => item.uniqueKey == uniqueKey);
    } catch (e) {
      return null;
    }
  }

  //exists in cart
  bool hasItem(String uniqueKey) {
    return _items.any((item) => item.uniqueKey == uniqueKey);
  }

  // Get checkout
  Map<String, dynamic> getCheckoutSummary() {
    return {
      'items': _items.map((item) => item.toJson()).toList(),
      'subtotal': subtotal,
      'tax': tax,
      'shipping': shipping,
      'total': total,
      'itemCount': itemCount,
    };
  }
}
