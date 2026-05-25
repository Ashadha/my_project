import 'product.dart';

class CartLine {
  CartLine({required this.product, this.quantity = 1});

  final Product product;
  int quantity;

  double get lineTotal => product.price * quantity;

  factory CartLine.fromMap(Map<String, dynamic> data) {
    return CartLine(
      product: Product.fromFirestore(
        data['product'] as Map<String, dynamic>,
        data['product']['id'] as String? ?? '',
      ),
      quantity: data['quantity'] ?? 1,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'product': {
        'id': product.id,
        ...product.toFirestore(),
      },
      'quantity': quantity,
    };
  }
}
