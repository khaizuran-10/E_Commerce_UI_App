import 'package:flutter/material.dart';
import '../models/cart_item.dart';

class CartService extends ChangeNotifier {
  final List<CartItem> _items = [];
  String? _appliedVoucher;
  double _discount = 0.0;

  /// Getter untuk ambil semua item
  List<CartItem> get items => _items;

  /// Jumlah item unik (bukan total qty)
  int get itemCount => _items.length;

  /// Hitung subtotal (harga × quantity semua item)
  double get subtotal =>
      _items.fold(0, (sum, item) => sum + (item.price * item.quantity));

  /// Diskon yang lagi aktif
  double get discount => _discount;

  /// Total bayar setelah diskon
  double get totalAmount => subtotal - _discount;

  /// Kode voucher yang dipakai
  String get voucherCode => _appliedVoucher ?? "";

  /// Tambah item ke keranjang
  void addToCart(CartItem item) {
    try {
      final index = _items.indexWhere((i) => i.productId == item.productId);
      if (index >= 0) {
        // Kalau produk sudah ada, update quantity
        final newQuantity = _items[index].quantity + item.quantity;
        _items[index] = _items[index].copyWith(quantity: newQuantity);
      } else {
        _items.add(item);
      }
      notifyListeners();
      debugPrint('Item added to cart: ${item.name} (${item.quantity})');
    } catch (e) {
      debugPrint('Error in addToCart: $e');
      rethrow;
    }
  }

  /// Hapus item dari keranjang
  void removeFromCart(String productId) {
    _items.removeWhere((item) => item.productId == productId);
    notifyListeners();
  }

  /// Update quantity item
  void updateQuantity(String productId, int quantity) {
    try {
      final index = _items.indexWhere((item) => item.productId == productId);
      if (index >= 0) {
        if (quantity <= 0) {
          _items.removeAt(index);
        } else {
          _items[index] = _items[index].copyWith(quantity: quantity);
        }
        notifyListeners();
        debugPrint('Updated quantity for product $productId to $quantity');
      }
    } catch (e) {
      debugPrint('Error in updateQuantity: $e');
      rethrow;
    }
  }

  /// Kosongkan keranjang
  void clearCart() {
    _items.clear();
    _appliedVoucher = null;
    _discount = 0.0;
    notifyListeners();
  }

  /// Cek apakah productId sudah ada di keranjang
  bool isInCart(String productId) {
    return _items.any((item) => item.productId == productId);
  }

  /// Ambil jumlah qty dari produk tertentu
  int getItemQuantity(String productId) {
    final item = _items.firstWhere(
      (item) => item.productId == productId,
      orElse: () => CartItem(
        productId: '',
        name: '',
        price: 0,
        quantity: 0,
        image: '',
      ),
    );
    return item.quantity;
  }

  /// Terapkan voucher
  void applyVoucher(String code, [double? discountPercent]) {
    if (discountPercent != null) {
      _appliedVoucher = code;
      _discount = subtotal * discountPercent;
    } else {
      if (code == "DISKON10") {
        _appliedVoucher = code;
        _discount = subtotal * 0.1;
      } else if (code == "DISKON50") {
        _appliedVoucher = code;
        _discount = subtotal * 0.5;
      } else {
        _appliedVoucher = null;
        _discount = 0.0;
      }
    }
    notifyListeners();
  }

  /// Hapus voucher
  void removeVoucher() {
    _appliedVoucher = null;
    _discount = 0.0;
    notifyListeners();
  }
}
