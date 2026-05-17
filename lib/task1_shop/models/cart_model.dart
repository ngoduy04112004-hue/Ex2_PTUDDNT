import 'package:flutter/material.dart';
import 'product.dart';

class CartModel extends ChangeNotifier {
  final List<Product> _items = [];

  List<Product> get items => _items;

  int get totalPrice {
    return _items.fold(0, (total, item) => total + item.price);
  }

  void add(Product product) {
    _items.add(product);
    notifyListeners();
  }

  void remove(Product product) {
    _items.remove(product);
    notifyListeners();
  }

  bool contains(Product product) {
    return _items.any((item) => item.id == product.id);
  }
}
