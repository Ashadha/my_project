import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../models/cart_line.dart';
import '../models/order.dart';
import '../services/firestore_service.dart';

class OrderProvider extends ChangeNotifier {
  OrderProvider(this._firestoreService);

  final FirestoreService _firestoreService;
  
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<OrderModel> _orders = [];
  List<OrderModel> get orders => List.unmodifiable(_orders);

  Future<bool> placeOrder(String userId, List<CartLine> items, double totalAmount) async {
    _isLoading = true;
    notifyListeners();

    try {
      final orderId = const Uuid().v4();
      final order = OrderModel(
        id: orderId,
        userId: userId,
        items: items,
        totalAmount: totalAmount,
        createdAt: DateTime.now(),
        status: 'Confirmed',
      );

      await _firestoreService.placeOrder(order);
      return true;
    } catch (e) {
      debugPrint('Error placing order: $e');
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchUserOrders(String userId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _orders = await _firestoreService.getUserOrders(userId);
    } catch (e) {
      debugPrint('Error fetching orders: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
