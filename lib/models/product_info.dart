import 'package:flutter/foundation.dart';

class ProductInfo {
  final String id;
  final String? name;
  final String? image;
  final double? price;

  const ProductInfo({
    required this.id,
    this.name,
    this.image,
    this.price,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProductInfo &&
        other.id == id &&
        other.name == name &&
        other.image == image &&
        other.price == price;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        image.hashCode ^
        price.hashCode;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image': image,
      'price': price,
    };
  }

  factory ProductInfo.fromJson(Map<String, dynamic> json) {
    return ProductInfo(
      id: json['id'],
      name: json['name'],
      image: json['image'],
      price: json['price']?.toDouble(),
    );
  }

  @override
  String toString() {
    return 'ProductInfo(id: $id, name: $name, price: $price)';
  }
}
