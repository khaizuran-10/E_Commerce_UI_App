import 'package:flutter/material.dart';
import '../services/cart_service.dart';
import '../services/wishlist_service.dart';
import '../models/product.dart';
import '../models/user_profile.dart';

class AppProvider with ChangeNotifier {
  final CartService _cartService;
  final WishlistService _wishlistService;
  UserProfile? _currentUser;
  int _currentIndex = 0;

  AppProvider({
    CartService? cartService,
    WishlistService? wishlistService,
  })  : _cartService = cartService ?? CartService(),
        _wishlistService = wishlistService ?? WishlistService();

  // Getters
  int get currentIndex => _currentIndex;
  UserProfile? get currentUser => _currentUser;
  CartService get cartService => _cartService;
  WishlistService get wishlistService => _wishlistService;

  // Navigation
  void setCurrentIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  }

  // Wishlist methods
  void toggleWishlist(Product product) {
    _wishlistService.toggleWishlist(product);
    notifyListeners();
  }

  bool isInWishlist(String productId) {
    return _wishlistService.isInWishlist(productId);
  }

  // User management
  void setCurrentUser(UserProfile user) {
    _currentUser = user;
    notifyListeners();
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}
