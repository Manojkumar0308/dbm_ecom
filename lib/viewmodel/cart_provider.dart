import 'package:flutter/foundation.dart';
import '../models/product_model.dart';

class CartProvider extends ChangeNotifier {
  final Map<ProductModel, int> _items = {};

  Map<ProductModel, int> get items => _items;

  int get itemCount => _items.values.fold(0, (sum, qty) => sum + qty);

  double get totalPrice =>
      _items.entries.fold(0, (sum, entry) => sum + entry.key.price * entry.value);

  void addItem(ProductModel product) {
    if (_items.containsKey(product)) {
      _items[product] = _items[product]! + 1;
    } else {
      _items[product] = 1;
    }
    notifyListeners();
  }

  void removeItem(ProductModel product) {
    if (_items.containsKey(product)) {
      if (_items[product]! > 1) {
        _items[product] = _items[product]! - 1;
      } else {
        _items.remove(product);
      }
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  int getQuantity(ProductModel product) {
    return _items[product] ?? 0;
  }

  bool isAdded(ProductModel product) {
    return _items.containsKey(product);
  }
}
