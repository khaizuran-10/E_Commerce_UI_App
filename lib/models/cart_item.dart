class CartItem {
  final String productId;
  final String name;
  final double price;
  int quantity;
  final String image;
  bool isVisible;

  CartItem({
    required this.productId,
    required this.name,
    required this.price,
    required this.quantity,
    required this.image,
    this.isVisible = true,
  });

  // Convert CartItem to a Map
  Map<String, dynamic> toMap() {
    return {
      'productId': productId,
      'name': name,
      'price': price,
      'quantity': quantity,
      'image': image,
      'isVisible': isVisible,
    };
  }

  // Create a CartItem from a Map
  factory CartItem.fromMap(Map<String, dynamic> map) {
    return CartItem(
      productId: map['productId'],
      name: map['name'],
      price: map['price'],
      quantity: map['quantity'],
      image: map['image'],
      isVisible: map['isVisible'] ?? true,
    );
  }

  // Create a copy of the CartItem with updated values
  CartItem copyWith({
    String? productId,
    String? name,
    double? price,
    int? quantity,
    String? image,
    bool? isVisible,
  }) {
    return CartItem(
      productId: productId ?? this.productId,
      name: name ?? this.name,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      image: image ?? this.image,
      isVisible: isVisible ?? this.isVisible,
    );
  }
}
