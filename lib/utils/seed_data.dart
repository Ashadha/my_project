import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../models/product.dart';

/// Categories for products
class ProductCategory {
  static const String electronics = 'Electronics';
  static const String apparel = 'Apparel';
  static const String homeOffice = 'Home & Office';
  static const String jewelry = 'Jewelry';
  static const String watches = 'Watches';
  static const String curated = 'Curated';
}

/// Product seed data with 20+ products across different categories
class SeedData {
  static final List<Product> products = [
    // Electronics Category (5 products)
    Product(
      id: "prod-001-electronics",
      name: "Wireless Noise-Canceling Headphones",
      subtitle:
          "Premium over-ear headphones with active noise cancellation and 30-hour battery life.",
      price: 299.99,
      imageUrl:
          "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=800",
      badge: ProductCategory.electronics,
      compareAtPrice: 349.99,
      rating: 4.8,
    ),
    Product(
      id: "prod-002-electronics",
      name: "Smart Watch Pro",
      subtitle:
          "Advanced fitness tracking, ECG monitoring, and seamless smartphone integration.",
      price: 399.99,
      imageUrl:
          "https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=800",
      badge: ProductCategory.electronics,
      compareAtPrice: 449.99,
      rating: 4.9,
    ),
    Product(
      id: "prod-003-electronics",
      name: "Portable Bluetooth Speaker",
      subtitle: "360-degree sound with waterproof design and 20-hour playtime.",
      price: 129.99,
      imageUrl:
          "https://images.unsplash.com/photo-1608043152269-423dbba4e7e1?w=800",
      badge: ProductCategory.electronics,
      compareAtPrice: 159.99,
      rating: 4.7,
    ),
    Product(
      id: "prod-004-electronics",
      name: "Wireless Earbuds Elite",
      subtitle: "True wireless earbuds with premium sound and adaptive EQ.",
      price: 179.99,
      imageUrl:
          "https://images.unsplash.com/photo-1590658268037-6bf12165a8df?w=800",
      badge: ProductCategory.electronics,
      compareAtPrice: 199.99,
      rating: 4.6,
    ),
    Product(
      id: "prod-005-electronics",
      name: "4K Webcam Pro",
      subtitle: "Professional streaming camera with HDR and auto-focus.",
      price: 149.99,
      imageUrl:
          "https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?w=800",
      badge: ProductCategory.electronics,
      rating: 4.5,
    ),

    // Apparel Category (4 products)
    Product(
      id: "prod-006-apparel",
      name: "Minimalist Leather Jacket",
      subtitle: "Handcrafted Italian leather with modern slim fit design.",
      price: 449.99,
      imageUrl:
          "https://images.unsplash.com/photo-1551028719-8d7b8a8f9f0c?w=800",
      badge: ProductCategory.apparel,
      compareAtPrice: 599.99,
      rating: 4.9,
      badgeIsTertiary: false,
    ),
    Product(
      id: "prod-007-apparel",
      name: "Merino Wool Sweater",
      subtitle: "Ultra-soft premium merino wool, perfect for any season.",
      price: 129.99,
      imageUrl:
          "https://images.unsplash.com/photo-1576566588028-4147f3842f27?w=800",
      badge: ProductCategory.apparel,
      compareAtPrice: 169.99,
      rating: 4.7,
      badgeIsTertiary: false,
    ),
    Product(
      id: "prod-008-apparel",
      name: "Designer Denim Collection",
      subtitle:
          "Japanese selvedge denim with custom hardware and perfect fade potential.",
      price: 189.99,
      imageUrl:
          "https://images.unsplash.com/photo-1542272604-787c3835535d?w=800",
      badge: ProductCategory.apparel,
      compareAtPrice: 249.99,
      rating: 4.8,
      badgeIsTertiary: false,
    ),
    Product(
      id: "prod-009-apparel",
      name: "Cashmere Scarf",
      subtitle: "100% Mongolian cashmere, hand-finished with fringe detailing.",
      price: 89.99,
      imageUrl:
          "https://images.unsplash.com/photo-1520903920243-00d872a2d1c9?w=800",
      badge: ProductCategory.apparel,
      compareAtPrice: 119.99,
      rating: 4.9,
      badgeIsTertiary: false,
    ),

    // Home & Office Category (5 products)
    Product(
      id: "prod-010-home",
      name: "Ergonomic Office Chair",
      subtitle:
          "Fully adjustable with lumbar support and breathable mesh back.",
      price: 549.99,
      imageUrl:
          "https://images.unsplash.com/photo-1505843490538-5133c6c7d0e1?w=800",
      badge: ProductCategory.homeOffice,
      compareAtPrice: 699.99,
      rating: 4.8,
    ),
    Product(
      id: "prod-011-home",
      name: "Minimalist Desk Lamp",
      subtitle: "Adjustable LED lighting with wireless charging base.",
      price: 79.99,
      imageUrl:
          "https://images.unsplash.com/photo-1507473885765-e6ed057f782c?w=800",
      badge: ProductCategory.homeOffice,
      compareAtPrice: 99.99,
      rating: 4.6,
    ),
    Product(
      id: "prod-012-home",
      name: "Standing Desk Converter",
      subtitle:
          "Transform any desk into a standing workstation with smooth gas lift.",
      price: 299.99,
      imageUrl:
          "https://images.unsplash.com/photo-1518455027359-f3f8164ba6bd?w=800",
      badge: ProductCategory.homeOffice,
      compareAtPrice: 379.99,
      rating: 4.7,
    ),
    Product(
      id: "prod-013-home",
      name: "Ceramic Vase Collection",
      subtitle: "Hand-thrown artisan vases in contemporary matte finishes.",
      price: 59.99,
      imageUrl:
          "https://images.unsplash.com/photo-1578500494198-246f612d3b3d?w=800",
      badge: ProductCategory.homeOffice,
      compareAtPrice: 79.99,
      rating: 4.9,
    ),
    Product(
      id: "prod-014-home",
      name: "Smart Home Hub",
      subtitle:
          "Central control for all your smart devices with voice activation.",
      price: 129.99,
      imageUrl:
          "https://images.unsplash.com/photo-1558002038-1055907df827?w=800",
      badge: ProductCategory.homeOffice,
      rating: 4.5,
    ),

    // Jewelry Category (3 products)
    Product(
      id: "prod-015-jewelry",
      name: "Minimalist Gold Necklace",
      subtitle: "18k gold vermeil chain with geometric pendant.",
      price: 159.99,
      imageUrl:
          "https://images.unsplash.com/photo-1599643478518-a784e5dc4c8f?w=800",
      badge: ProductCategory.jewelry,
      compareAtPrice: 199.99,
      rating: 4.9,
      badgeIsTertiary: false,
    ),
    Product(
      id: "prod-016-jewelry",
      name: "Statement Ring Collection",
      subtitle: "Bold designs featuring ethically sourced gemstones.",
      price: 249.99,
      imageUrl:
          "https://images.unsplash.com/photo-1605100804763-247f67b3557e?w=800",
      badge: ProductCategory.jewelry,
      compareAtPrice: 329.99,
      rating: 4.8,
      badgeIsTertiary: false,
    ),
    Product(
      id: "prod-017-jewelry",
      name: "Pearl Earrings",
      subtitle: "Freshwater pearls with sterling silver settings.",
      price: 89.99,
      imageUrl:
          "https://images.unsplash.com/photo-1535632066927-b7c8213e2ee7?w=800",
      badge: ProductCategory.jewelry,
      compareAtPrice: 119.99,
      rating: 4.7,
      badgeIsTertiary: false,
    ),

    // Watches Category (3 products)
    Product(
      id: "prod-018-watches",
      name: "Classic Automatic Watch",
      subtitle: "Swiss movement with sapphire crystal and leather strap.",
      price: 599.99,
      imageUrl:
          "https://images.unsplash.com/photo-1524592094714-0f0654e20314?w=800",
      badge: ProductCategory.watches,
      compareAtPrice: 799.99,
      rating: 4.9,
    ),
    Product(
      id: "prod-019-watches",
      name: "Minimalist Chronograph",
      subtitle:
          "Clean design with precise quartz movement and stainless steel case.",
      price: 349.99,
      imageUrl:
          "https://images.unsplash.com/photo-1522312346375-d1a52e2b99b3?w=800",
      badge: ProductCategory.watches,
      compareAtPrice: 449.99,
      rating: 4.8,
    ),
    Product(
      id: "prod-020-watches",
      name: "Dive Watch Pro",
      subtitle:
          "Water-resistant to 300m with luminous dial and rotating bezel.",
      price: 449.99,
      imageUrl:
          "https://images.unsplash.com/photo-1524592094714-0f0654e20314?w=800",
      badge: ProductCategory.watches,
      compareAtPrice: 599.99,
      rating: 4.7,
    ),

    // Curated Category (3 products)
    Product(
      id: "prod-021-curated",
      name: "Limited Edition Art Print",
      subtitle: "Signed and numbered giclée print on archival paper.",
      price: 199.99,
      imageUrl:
          "https://images.unsplash.com/photo-1579783902614-a3fb3927b6a5?w=800",
      badge: ProductCategory.curated,
      compareAtPrice: 299.99,
      rating: 5.0,
      badgeIsTertiary: true,
    ),
    Product(
      id: "prod-022-curated",
      name: "Artisan Coffee Set",
      subtitle: "Handcrafted ceramic pour-over set with specialty beans.",
      price: 129.99,
      imageUrl:
          "https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=800",
      badge: ProductCategory.curated,
      compareAtPrice: 169.99,
      rating: 4.9,
      badgeIsTertiary: true,
    ),
    Product(
      id: "prod-023-curated",
      name: "Designer Sunglasses",
      subtitle: "Hand-polished acetate frames with polarized lenses.",
      price: 279.99,
      imageUrl:
          "https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=800",
      badge: ProductCategory.curated,
      compareAtPrice: 359.99,
      rating: 4.8,
      badgeIsTertiary: true,
    ),
    Product(
      id: "prod-024-curated",
      name: "Luxury Notebook Set",
      subtitle: "Italian leather-bound journals with premium paper.",
      price: 69.99,
      imageUrl:
          "https://images.unsplash.com/photo-1544816155-12df9643f363?w=800",
      badge: ProductCategory.curated,
      compareAtPrice: 89.99,
      rating: 4.7,
      badgeIsTertiary: true,
    ),
  ];

  /// Get all categories
  static List<String> get categories => [
    ProductCategory.electronics,
    ProductCategory.apparel,
    ProductCategory.homeOffice,
    ProductCategory.jewelry,
    ProductCategory.watches,
    ProductCategory.curated,
  ];

  /// Get products by category
  static List<Product> getProductsByCategory(String category) {
    return products.where((p) => p.badge == category).toList();
  }
}

/// Seeds products to Firestore
Future<void> seedFirestoreProducts() async {
  final db = FirebaseFirestore.instance;
  final batch = db.batch();

  final products = SeedData.products;

  for (var p in products) {
    final docRef = db.collection('products').doc(p.id);
    batch.set(docRef, p.toFirestore());
  }

  try {
    await batch.commit();
    debugPrint('Successfully seeded ${products.length} products to Firestore!');
  } catch (e) {
    debugPrint('Error seeding products: $e');
    rethrow;
  }
}

/// Seeds sample orders for a user (for testing purposes)
Future<void> seedSampleOrders(String userId) async {
  final db = FirebaseFirestore.instance;
  final random = Random();

  try {
    // Create 3-5 sample orders
    final orderCount = 3 + random.nextInt(3);

    for (int i = 0; i < orderCount; i++) {
      final orderId = 'order_${DateTime.now().millisecondsSinceEpoch}_$i';
      final orderRef = db.collection('orders').doc(orderId);

      // Select random products for this order
      final productCount = 1 + random.nextInt(3);
      final selectedProducts = SeedData.products.toList()..shuffle();
      final orderProducts = selectedProducts.take(productCount).toList();

      final items = orderProducts
          .map(
            (p) => {
              'product': {
                'id': p.id,
                'name': p.name,
                'price': p.price,
                'imageUrl': p.imageUrl,
              },
              'quantity': 1 + random.nextInt(2),
            },
          )
          .toList();

      final totalAmount = items.fold<double>(0, (total, item) {
        final price =
            (item['product'] as Map<String, dynamic>)['price'] as double;
        final qty = item['quantity'] as int;
        return total + (price * qty);
      });

      final statuses = ['Pending', 'Processing', 'Shipped', 'Delivered'];
      final status = statuses[random.nextInt(statuses.length)];

      final orderData = {
        'userId': userId,
        'items': items,
        'totalAmount': totalAmount,
        'createdAt': DateTime.now()
            .subtract(Duration(days: random.nextInt(30)))
            .millisecondsSinceEpoch,
        'status': status,
      };

      await orderRef.set(orderData);
    }

    debugPrint(
      'Successfully seeded $orderCount sample orders for user $userId',
    );
  } catch (e) {
    debugPrint('Error seeding sample orders: $e');
    rethrow;
  }
}

/// Clear all products from Firestore (useful for resetting)
Future<void> clearFirestoreProducts() async {
  final db = FirebaseFirestore.instance;

  try {
    final snapshot = await db.collection('products').get();
    final batch = db.batch();

    for (var doc in snapshot.docs) {
      batch.delete(doc.reference);
    }

    await batch.commit();
    debugPrint('Successfully cleared all products from Firestore');
  } catch (e) {
    debugPrint('Error clearing products: $e');
    rethrow;
  }
}

/// Check if products already exist in Firestore
Future<bool> productsExist() async {
  final db = FirebaseFirestore.instance;

  try {
    final snapshot = await db.collection('products').limit(1).get();
    return snapshot.docs.isNotEmpty;
  } catch (e) {
    debugPrint('Error checking products: $e');
    return false;
  }
}
