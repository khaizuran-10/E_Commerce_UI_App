class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String image;
  final String category;
  final double rating;
  final int reviews;
  final bool isRecommended;
  final bool isOnSale;
  final double? originalPrice;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.image,
    required this.category,
    required this.rating,
    required this.reviews,
    this.isRecommended = false,
    this.isOnSale = false,
    this.originalPrice,
  });

  static List<Product> getSampleProducts() {
    return [
      Product(
        id: '1',
        name: 'Wireless Headphones',
        description: 'Premium noise-canceling wireless headphones',
        price: 299000,
        originalPrice: 399000,
        image: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=300&h=300&fit=crop',
        category: 'Electronics',
        rating: 4.8,
        reviews: 124,
        isRecommended: true,
        isOnSale: true,
      ),
      Product(
        id: '2',
        name: 'Smart Watch',
        description: 'Advanced fitness tracking smartwatch',
        price: 1299000,
        image: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=300&h=300&fit=crop',
        category: 'Electronics',
        rating: 4.9,
        reviews: 89,
        isRecommended: true,
      ),
      Product(
        id: '3',
        name: 'Bluetooth Speaker',
        description: 'Portable wireless speaker with deep bass',
        price: 599000,
        originalPrice: 799000,
        image: 'https://images.unsplash.com/photo-1608043152269-423dbba4e7e1?w=300&h=300&fit=crop',
        category: 'Electronics',
        rating: 4.6,
        reviews: 156,
        isOnSale: true,
      ),
      Product(
        id: '4',
        name: 'Gaming Mouse',
        description: 'High-precision gaming mouse with RGB lighting',
        price: 199000,
        image: 'https://images.unsplash.com/photo-1527814050087-3793815479db?w=300&h=300&fit=crop',
        category: 'Gaming',
        rating: 4.7,
        reviews: 203,
        isRecommended: true,
      ),
      Product(
        id: '5',
        name: 'Laptop Stand',
        description: 'Adjustable aluminum laptop stand',
        price: 149000,
        originalPrice: 199000,
        image: 'https://images.unsplash.com/photo-1541807084-5c52b6b3adef?w=300&h=300&fit=crop',
        category: 'Accessories',
        rating: 4.5,
        reviews: 67,
        isOnSale: true,
      ),
      Product(
        id: '6',
        name: 'Wireless Charger',
        description: 'Fast wireless charging pad',
        price: 99000,
        image: 'https://images.unsplash.com/photo-1586953208448-b95a79798f07?w=300&h=300&fit=crop',
        category: 'Accessories',
        rating: 4.4,
        reviews: 91,
      ),
      Product(
        id: '7',
        name: 'Casual T-Shirt',
        description: 'Comfortable cotton casual t-shirt',
        price: 89000,
        originalPrice: 120000,
        image: 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=300&h=300&fit=crop',
        category: 'Fashion',
        rating: 4.3,
        reviews: 78,
        isOnSale: true,
      ),
      Product(
        id: '8',
        name: 'Running Shoes',
        description: 'Lightweight running shoes for athletes',
        price: 450000,
        image: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=300&h=300&fit=crop',
        category: 'Sports',
        rating: 4.6,
        reviews: 134,
        isRecommended: true,
      ),
      Product(
        id: '9',
        name: 'Indoor Plant Pot',
        description: 'Beautiful ceramic pot for indoor plants',
        price: 75000,
        image: 'https://images.unsplash.com/photo-1485955900006-10f4d324d411?w=300&h=300&fit=crop',
        category: 'Home & Garden',
        rating: 4.2,
        reviews: 45,
      ),
      Product(
        id: '10',
        name: 'Programming Book',
        description: 'Complete guide to Flutter development',
        price: 180000,
        originalPrice: 220000,
        image: 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?w=300&h=300&fit=crop',
        category: 'Books',
        rating: 4.8,
        reviews: 92,
        isOnSale: true,
      ),
      Product(
        id: '11',
        name: 'Face Cream',
        description: 'Moisturizing face cream with SPF protection',
        price: 125000,
        image: 'https://images.unsplash.com/photo-1556228578-8c89e6adf883?w=300&h=300&fit=crop',
        category: 'Beauty',
        rating: 4.5,
        reviews: 67,
      ),
      Product(
        id: '12',
        name: 'Denim Jacket',
        description: 'Classic denim jacket for casual wear',
        price: 320000,
        image: 'https://images.unsplash.com/photo-1551028719-00167b16eac5?w=300&h=300&fit=crop',
        category: 'Fashion',
        rating: 4.4,
        reviews: 89,
        isRecommended: true,
      ),
    ];
  }

  static List<String> getCategories() {
    return [
      'Electronics',
      'Gaming',
      'Accessories',
      'Fashion',
      'Home & Garden',
      'Sports',
      'Books',
      'Beauty',
    ];
  }
}
