import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:task10/core/services/shared_preferences_service.dart';
import 'models/product_model.dart';

class Store extends ChangeNotifier {
  final Map<int, Product> favorites = {};
  final Map<int, (Product, int)> cart = {};
  static const double delivery = 60.20;
  bool _loaded = false;

  double get subtotal =>
      cart.values.fold(0, (sum, entry) => sum + entry.$1.price * entry.$2);

  void load() {
    if (_loaded) return;
    _loaded = true;
    final favoriteJson = SharedPreferencesService.getStringValue('favorites');
    final cartJson = SharedPreferencesService.getStringValue('cart');
    try {
      if (favoriteJson != null) {
        for (final item in jsonDecode(favoriteJson) as List) {
          final product = Product.fromJson(Map<String, dynamic>.from(item as Map));
          favorites[product.id] = product;
        }
      }
      if (cartJson != null) {
        for (final item in jsonDecode(cartJson) as List) {
          final map = Map<String, dynamic>.from(item as Map);
          final product = Product.fromJson(map);
          cart[product.id] = (product, (map['count'] as num).toInt());
        }
      }
    } catch (_) {
      favorites.clear();
      cart.clear();
    }
  }

  void _persist() {
    SharedPreferencesService.saveStringValue(
      'favorites',
      jsonEncode(favorites.values.map((product) => product.toJson()).toList()),
    );
    SharedPreferencesService.saveStringValue(
      'cart',
      jsonEncode([
        for (final entry in cart.values)
          {...entry.$1.toJson(), 'count': entry.$2},
      ]),
    );
  }

  void toggleFavorite(Product product) {
    if (favorites.containsKey(product.id)) {
      favorites.remove(product.id);
    } else {
      favorites[product.id] = product;
    }
    _persist();
    notifyListeners();
  }

  void add(Product product, [int amount = 1]) {
    final count = (cart[product.id]?.$2 ?? 0) + amount;
    if (count > 0) {
      cart[product.id] = (product, count);
    } else {
      cart.remove(product.id);
    }
    _persist();
    notifyListeners();
  }

  void remove(Product product) {
    cart.remove(product.id);
    _persist();
    notifyListeners();
  }
}

final Store store = Store();
