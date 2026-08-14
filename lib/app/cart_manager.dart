import 'package:flutter/material.dart';
import 'ecommerce_data.dart';

/// Cart Item Model
class CartItem {
  final Product product;
  final int selectedColor;
  int quantity;

  CartItem({
    required this.product,
    required this.selectedColor,
    this.quantity = 1,
  });
}

/// Global Cart Manager using ChangeNotifier for state management
class CartManager extends ChangeNotifier {
  static final CartManager _instance = CartManager._internal();
  factory CartManager() => _instance;
  CartManager._internal();

  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal => _items.fold(
    0.0,
    (sum, item) => sum + (item.product.price * item.quantity),
  );

  double get shipping => _items.isNotEmpty ? 5.0 : 0.0;

  double get tax => subtotal * 0.1; // 10% tax

  double get total => subtotal + shipping + tax;

  /// Add item to cart
  void addItem(Product product, int selectedColor) {
    // Check if item with same product and color already exists
    final existingIndex = _items.indexWhere(
      (item) =>
          item.product.id == product.id && item.selectedColor == selectedColor,
    );

    if (existingIndex >= 0) {
      // Increase quantity
      _items[existingIndex].quantity++;
    } else {
      // Add new item
      _items.add(CartItem(product: product, selectedColor: selectedColor));
    }
    notifyListeners();
  }

  /// Remove item from cart
  void removeItem(int index) {
    if (index >= 0 && index < _items.length) {
      _items.removeAt(index);
      notifyListeners();
    }
  }

  /// Increase quantity
  void increaseQuantity(int index) {
    if (index >= 0 && index < _items.length) {
      _items[index].quantity++;
      notifyListeners();
    }
  }

  /// Decrease quantity
  void decreaseQuantity(int index) {
    if (index >= 0 && index < _items.length) {
      if (_items[index].quantity > 1) {
        _items[index].quantity--;
      } else {
        _items.removeAt(index);
      }
      notifyListeners();
    }
  }

  /// Clear cart
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
