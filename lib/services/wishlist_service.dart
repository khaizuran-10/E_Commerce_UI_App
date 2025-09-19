import 'package:flutter/foundation.dart';
import '../models/product.dart';

class WishlistService extends ChangeNotifier {
  final List<Product> _wishlist = [];

  List<Product> get items => _wishlist;
  int get itemCount => _wishlist.length;

  void addToWishlist(Product product) {
    if (!_wishlist.any((item) => item.id == product.id)) {
      _wishlist.add(product);
      notifyListeners();
    }
  }

  void removeFromWishlist(String productId) {
    _wishlist.removeWhere((item) => item.id == productId);
    notifyListeners();
  }

  bool isInWishlist(String productId) {
    return _wishlist.any((item) => item.id == productId);
  }

  void toggleWishlist(Product product) {
    if (isInWishlist(product.id)) {
      removeFromWishlist(product.id);
    } else {
      addToWishlist(product);
    }
  }
}
