import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;

import '../models/cart_line.dart';
import '../models/product.dart';
import '../services/firestore_service.dart';

class CartProvider extends ChangeNotifier {
  CartProvider(this._firestoreService);

  final FirestoreService _firestoreService;
  
  List<CartLine> _lines = [];
  bool _isLoading = false;
  String? _userId;

  List<CartLine> get lines => List.unmodifiable(_lines);
  bool get isLoading => _isLoading;

  double get subtotal =>
      _lines.fold(0, (sum, line) => sum + line.lineTotal);

  void updateUserId(firebase_auth.User? user) {
    if (user?.uid != _userId) {
      _userId = user?.uid;
      if (_userId != null) {
        _fetchCart();
      } else {
        _lines = [];
        notifyListeners();
      }
    }
  }

  Future<void> _fetchCart() async {
    if (_userId == null) return;
    _isLoading = true;
    notifyListeners();

    try {
      _lines = await _firestoreService.getUserCart(_userId!);
    } catch (e) {
      debugPrint('Error fetching cart: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _syncCart() async {
    if (_userId != null) {
      await _firestoreService.updateUserCart(_userId!, _lines);
    }
  }

  void addProduct(Product product, {int quantity = 1}) {
    final i = _lines.indexWhere((l) => l.product.id == product.id);
    if (i >= 0) {
      _lines[i].quantity += quantity;
    } else {
      _lines.add(CartLine(product: product, quantity: quantity));
    }
    notifyListeners();
    _syncCart();
  }

  void removeLine(int index) {
    if (index < 0 || index >= _lines.length) return;
    _lines.removeAt(index);
    notifyListeners();
    _syncCart();
  }

  void increment(int index) {
    if (index < 0 || index >= _lines.length) return;
    _lines[index].quantity++;
    notifyListeners();
    _syncCart();
  }

  void decrement(int index) {
    if (index < 0 || index >= _lines.length) return;
    if (_lines[index].quantity > 1) {
      _lines[index].quantity--;
      notifyListeners();
      _syncCart();
    }
  }

  Future<void> clearCart() async {
    _lines.clear();
    notifyListeners();
    if (_userId != null) {
      await _firestoreService.clearUserCart(_userId!);
    }
  }
}
