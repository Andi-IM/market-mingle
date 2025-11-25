import 'package:flutter/foundation.dart';
import 'package:lending_system/data/models/product.dart';

class CartStore extends ChangeNotifier {
  final List<CartItem> _items = [];
  bool _isCartOpen = false;

  List<CartItem> get items => List.unmodifiable(_items);
  bool get isCartOpen => _isCartOpen;

  int get itemCount => _items.fold(0, (total, item) => total + item.quantity);
  double get total {
    return _items.fold(
      0.0,
      (total, item) => total + (item.product.price * item.quantity),
    );
  }

  void addItem(Product product) {
    final existingIndex = _items.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (existingIndex >= 0) {
      _items[existingIndex] = CartItem(
        product: product,
        quantity: _items[existingIndex].quantity + 1,
      );
    } else {
      _items.add(CartItem(product: product, quantity: 1));
    }

    notifyListeners();
  }

  void removeItem(String productId) {
    _items.removeWhere((item) => item.product.id == productId);
    notifyListeners();
  }

  void updateQuantity(String productId, int quantity) {
    if (quantity <= 0) {
      removeItem(productId);
      return;
    }

    final index = _items.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      _items[index] = CartItem(
        product: _items[index].product,
        quantity: quantity,
      );
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  void openCart() {
    _isCartOpen = true;
    notifyListeners();
  }

  void closeCart() {
    _isCartOpen = false;
    notifyListeners();
  }
}
