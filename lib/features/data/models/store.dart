import 'package:flutter/foundation.dart';
import 'product_model.dart';

class ShopStore extends ChangeNotifier {
  final Map<int, Product> _favorites = {};
  final Map<int, Product> _cart = {};
  final Map<int, int> _quantities = {};

  Map<int, Product> get favorites => Map.unmodifiable(_favorites);
  Map<int, Product> get cart => Map.unmodifiable(_cart);
  int get cartCount => _quantities.values.fold(0, (a, b) => a + b);
  double get cartTotal => _cart.entries.fold(
      0, (total, entry) => total + entry.value.price * (_quantities[entry.key] ?? 0));

  bool isFavorite(int id) => _favorites.containsKey(id);

  void toggleFavorite(Product product) {
    if (_favorites.containsKey(product.id)) {
      _favorites.remove(product.id);
    } else {
      _favorites[product.id] = product;
    }
    notifyListeners();
  }

  void add(Product product) {
    _cart[product.id] = product;
    _quantities.update(product.id, (value) => value + 1, ifAbsent: () => 1);
    notifyListeners();
  }

  void remove(Product product) {
    final quantity = _quantities[product.id] ?? 0;
    if (quantity <= 1) {
      _quantities.remove(product.id);
      _cart.remove(product.id);
    } else {
      _quantities[product.id] = quantity - 1;
    }
    notifyListeners();
  }

  int quantity(Product product) => _quantities[product.id] ?? 0;
}

final ShopStore store = ShopStore();
