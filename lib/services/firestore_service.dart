import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../models/cart_line.dart';
import '../models/order.dart';
import '../models/product.dart';
import '../models/user_profile.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // --- User Profile ---

  /// Get user profile from Firestore
  Future<UserProfile?> getUserProfile(String userId) async {
    try {
      final doc = await _db.collection('users').doc(userId).get();
      if (doc.exists && doc.data() != null) {
        return UserProfile.fromMap(doc.data()!, doc.id);
      }
      return null;
    } catch (e) {
      debugPrint('Error getting user profile: $e');
      return null;
    }
  }

  /// Create or update user profile
  Future<void> saveUserProfile(String userId, UserProfile profile) async {
    await _db.collection('users').doc(userId).set(profile.toMap(), SetOptions(merge: true));
  }

  /// Add address to user profile
  Future<void> addUserAddress(String userId, UserAddress address) async {
    final addressRef = _db
        .collection('users')
        .doc(userId)
        .collection('addresses')
        .doc(address.id);
    
    // If this is the default address, unset others
    if (address.isDefault) {
      final existingAddresses = await _db
          .collection('users')
          .doc(userId)
          .collection('addresses')
          .where('isDefault', isEqualTo: true)
          .get();
      
      final batch = _db.batch();
      for (var doc in existingAddresses.docs) {
        batch.update(doc.reference, {'isDefault': false});
      }
      batch.set(addressRef, address.toMap());
      await batch.commit();
    } else {
      await addressRef.set(address.toMap());
    }
  }

  /// Update address
  Future<void> updateUserAddress(String userId, UserAddress address) async {
    final addressRef = _db
        .collection('users')
        .doc(userId)
        .collection('addresses')
        .doc(address.id);
    
    if (address.isDefault) {
      final existingAddresses = await _db
          .collection('users')
          .doc(userId)
          .collection('addresses')
          .where('isDefault', isEqualTo: true)
          .get();
      
      final batch = _db.batch();
      for (var doc in existingAddresses.docs) {
        if (doc.id != address.id) {
          batch.update(doc.reference, {'isDefault': false});
        }
      }
      batch.update(addressRef, address.toMap());
      await batch.commit();
    } else {
      await addressRef.update(address.toMap());
    }
  }

  /// Delete address
  Future<void> deleteUserAddress(String userId, String addressId) async {
    await _db
        .collection('users')
        .doc(userId)
        .collection('addresses')
        .doc(addressId)
        .delete();
  }

  /// Get all user addresses
  Future<List<UserAddress>> getUserAddresses(String userId) async {
    final snapshot = await _db
        .collection('users')
        .doc(userId)
        .collection('addresses')
        .orderBy('isDefault', descending: true)
        .get();
    
    return snapshot.docs.map((doc) {
      return UserAddress.fromMap(doc.data(), doc.id);
    }).toList();
  }

  /// Add payment card
  Future<void> addPaymentCard(String userId, PaymentCard card) async {
    final cardRef = _db
        .collection('users')
        .doc(userId)
        .collection('paymentCards')
        .doc(card.id);
    
    // If this is the default card, unset others
    if (card.isDefault) {
      final existingCards = await _db
          .collection('users')
          .doc(userId)
          .collection('paymentCards')
          .where('isDefault', isEqualTo: true)
          .get();
      
      final batch = _db.batch();
      for (var doc in existingCards.docs) {
        batch.update(doc.reference, {'isDefault': false});
      }
      batch.set(cardRef, card.toMap());
      await batch.commit();
    } else {
      await cardRef.set(card.toMap());
    }
  }

  /// Update payment card
  Future<void> updatePaymentCard(String userId, PaymentCard card) async {
    final cardRef = _db
        .collection('users')
        .doc(userId)
        .collection('paymentCards')
        .doc(card.id);
    
    if (card.isDefault) {
      final existingCards = await _db
          .collection('users')
          .doc(userId)
          .collection('paymentCards')
          .where('isDefault', isEqualTo: true)
          .get();
      
      final batch = _db.batch();
      for (var doc in existingCards.docs) {
        if (doc.id != card.id) {
          batch.update(doc.reference, {'isDefault': false});
        }
      }
      batch.update(cardRef, card.toMap());
      await batch.commit();
    } else {
      await cardRef.update(card.toMap());
    }
  }

  /// Delete payment card
  Future<void> deletePaymentCard(String userId, String cardId) async {
    await _db
        .collection('users')
        .doc(userId)
        .collection('paymentCards')
        .doc(cardId)
        .delete();
  }

  /// Get all payment cards
  Future<List<PaymentCard>> getUserPaymentCards(String userId) async {
    final snapshot = await _db
        .collection('users')
        .doc(userId)
        .collection('paymentCards')
        .orderBy('createdAt', descending: true)
        .get();
    
    return snapshot.docs.map((doc) {
      return PaymentCard.fromMap(doc.data(), doc.id);
    }).toList();
  }

  /// Update personal details
  Future<void> updatePersonalDetails(String userId, UserPersonalDetails details) async {
    await _db.collection('users').doc(userId).update({
      'personalDetails': details.toMap(),
      'updatedAt': DateTime.now().millisecondsSinceEpoch,
    });
  }

  /// Get user order count
  Future<int> getUserOrderCount(String userId) async {
    final snapshot = await _db
        .collection('orders')
        .where('userId', isEqualTo: userId)
        .count()
        .get();
    return snapshot.count ?? 0;
  }


  // --- Products ---

  Future<List<Product>> getProducts([String? category]) async {
    Query query = _db.collection('products');
    
    // In this example, if category is provided, we filter by category field.
    // Ensure you create the appropriate index in Firestore if using complex queries.
    if (category != null && category.isNotEmpty) {
      query = query.where('category', isEqualTo: category);
    }
    
    final snapshot = await query.get();
    return snapshot.docs.map((doc) {
      return Product.fromFirestore(doc.data() as Map<String, dynamic>, doc.id);
    }).toList();
  }

  Future<Product?> getProductById(String id) async {
    final doc = await _db.collection('products').doc(id).get();
    if (doc.exists && doc.data() != null) {
      return Product.fromFirestore(doc.data()!, doc.id);
    }
    return null;
  }

  // --- Cart ---

  Future<List<CartLine>> getUserCart(String userId) async {
    final snapshot = await _db
        .collection('users')
        .doc(userId)
        .collection('cart')
        .get();

    return snapshot.docs.map((doc) {
      return CartLine.fromMap(doc.data());
    }).toList();
  }

  Future<void> updateUserCart(String userId, List<CartLine> cartLines) async {
    final batch = _db.batch();
    final cartRef = _db.collection('users').doc(userId).collection('cart');

    // For simplicity, we clear the existing cart and rewrite it.
    // A more efficient approach would compute the diff.
    final existingItems = await cartRef.get();
    for (var doc in existingItems.docs) {
      batch.delete(doc.reference);
    }

    for (var line in cartLines) {
      // Use product ID as document ID for the cart item
      final docRef = cartRef.doc(line.product.id);
      batch.set(docRef, line.toMap());
    }

    await batch.commit();
  }

  Future<void> clearUserCart(String userId) async {
    final batch = _db.batch();
    final cartRef = _db.collection('users').doc(userId).collection('cart');
    final existingItems = await cartRef.get();
    for (var doc in existingItems.docs) {
      batch.delete(doc.reference);
    }
    await batch.commit();
  }

  // --- Orders ---

  Future<void> placeOrder(OrderModel order) async {
    await _db.collection('orders').doc(order.id).set(order.toMap());
  }

  Future<List<OrderModel>> getUserOrders(String userId) async {
    try {
      final snapshot = await _db
          .collection('orders')
          .where('userId', isEqualTo: userId)
          .get();

      final orders = snapshot.docs.map((doc) {
        return OrderModel.fromMap(doc.data(), doc.id);
      }).toList();

      // Sort client-side descending by createdAt
      orders.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return orders;
    } catch (e) {
      debugPrint('Error getting user orders: $e');
      return [];
    }
  }
}
