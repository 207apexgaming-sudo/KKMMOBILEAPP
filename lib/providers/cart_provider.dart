import 'package:flutter/material.dart';

class CartProvider with ChangeNotifier {
  final List<dynamic> _items = [];

  List<dynamic> get items => _items;

  void addItem(dynamic product) {
    _items.add(product);
    notifyListeners();
  }

  void removeItem(dynamic product) {
    _items.remove(product);
    notifyListeners();
  }
  
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
  
  double get totalPrice {
      // Implement logic based on items
      return 0.0;
  }
}
