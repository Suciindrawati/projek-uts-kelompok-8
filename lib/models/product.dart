// lib/models/product.dart
class Product {
  final String id;
  final String name;
  final String? description;
  final double price;
  final String? imageUrl;
  final int userId;
  final double rating;
  final String category;
  final bool isPowered;

  Product({
    required this.id,
    required this.name,
    this.description,
    required this.price,
    this.imageUrl,
    this.userId = 0,
    this.rating = 4.5,
    this.category = 'General',
    this.isPowered = false,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id']?.toString() ?? '',
      name: json['name'] ?? '',
      description: json['description'],
      price: double.tryParse(json['price']?.toString() ?? '0') ?? 0.0,
      imageUrl: json['image_url'],
      userId: json['user_id'] is int ? json['user_id'] : int.parse(json['user_id']?.toString() ?? '0'),
      rating: double.tryParse(json['rating']?.toString() ?? '4.5') ?? 4.5,
      category: json['category'] ?? 'General',
      isPowered: json['is_powered'] == true || json['is_powered'] == 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'image_url': imageUrl,
      'user_id': userId,
      'rating': rating,
      'category': category,
      'is_powered': isPowered,
    };
  }
}
