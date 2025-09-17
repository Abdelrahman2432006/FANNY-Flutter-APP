import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';

class CartService extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  int get totalEgyp {
    int sum = 0;
    for (final item in _items) {
      sum += item.priceEgyp;
    }
    return sum;
  }

  void addItem(CartItem item) {
    _items.add(item);
    notifyListeners();
  }

  void removeAt(int index) {
    if (index >= 0 && index < _items.length) {
      _items.removeAt(index);
      notifyListeners();
    }
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}

final CartService cartService = CartService();
