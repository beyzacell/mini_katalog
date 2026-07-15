import 'package:flutter/material.dart';
import '../models/product.dart';

class CartManager extends ChangeNotifier {
  final List<Product> _items = [];

  List<Product> get items => List.unmodifiable(_items);

  double get totalPrice {
    return _items.fold(0, (total, item) => total + item.price);
  }

  int get itemCount => _items.length;

  void addToCart(Product product, {String? color}) {
    _items.add(product.copyWith(selectedColor: color));
    notifyListeners();
  }

  void removeFromCart(Product product) {
    _items.remove(product);
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}

class CartProvider extends InheritedNotifier<CartManager> {
  const CartProvider({
    super.key,
    required super.notifier,
    required super.child,
  });

  static CartManager of(BuildContext context) {
    final CartProvider? result =
        context.dependOnInheritedWidgetOfExactType<CartProvider>();
    assert(result != null, 'No CartProvider found in context');
    return result!.notifier!;
  }
}
