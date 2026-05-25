/// Product shown in listings, home grid, and detail.
class Product {
  const Product({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.price,
    required this.imageUrl,
    this.compareAtPrice,
    this.rating = 4.9,
    this.badge,
    this.badgeIsTertiary = true,
  });

  final String id;
  final String name;
  final String subtitle;
  final double price;
  final String imageUrl;
  final double? compareAtPrice;
  final double rating;
  final String? badge;
  final bool badgeIsTertiary;

  factory Product.fromFirestore(Map<String, dynamic> data, String id) {
    return Product(
      id: id,
      name: data['name'] ?? '',
      subtitle: data['subtitle'] ?? '',
      price: (data['price'] ?? 0.0).toDouble(),
      imageUrl: data['imageUrl'] ?? '',
      compareAtPrice: data['compareAtPrice']?.toDouble(),
      rating: (data['rating'] ?? 4.9).toDouble(),
      badge: data['badge'],
      badgeIsTertiary: data['badgeIsTertiary'] ?? true,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'subtitle': subtitle,
      'price': price,
      'imageUrl': imageUrl,
      if (compareAtPrice != null) 'compareAtPrice': compareAtPrice,
      'rating': rating,
      if (badge != null) 'badge': badge,
      'badgeIsTertiary': badgeIsTertiary,
    };
  }
}
