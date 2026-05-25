import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../services/firestore_service.dart';

class ProductProvider extends ChangeNotifier {
  ProductProvider(this._firestoreService);

  final FirestoreService _firestoreService;

  List<Product> _products = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Product> get products => List.unmodifiable(_products);
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchProducts([String? category]) async {
    _isLoading = true;
    _errorMessage = null;
    // Don't notify listeners yet if we want to avoid UI flashing, but we will for now.
    notifyListeners();

    try {
      _products = await _firestoreService.getProducts(category);
    } catch (e) {
      _errorMessage = e.toString();
      debugPrint('Error fetching products: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
