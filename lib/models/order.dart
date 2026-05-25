import 'cart_line.dart';

class OrderModel {
  OrderModel({
    required this.id,
    required this.userId,
    required this.items,
    required this.totalAmount,
    required this.createdAt,
    this.status = 'Pending',
  });

  final String id;
  final String userId;
  final List<CartLine> items;
  final double totalAmount;
  final DateTime createdAt;
  final String status;

  factory OrderModel.fromMap(Map<String, dynamic> data, String id) {
    var itemsList = data['items'] as List<dynamic>? ?? [];
    return OrderModel(
      id: id,
      userId: data['userId'] ?? '',
      items: itemsList.map((i) => CartLine.fromMap(i)).toList(),
      totalAmount: (data['totalAmount'] ?? 0.0).toDouble(),
      createdAt: data['createdAt'] != null 
          ? DateTime.fromMillisecondsSinceEpoch(data['createdAt']) 
          : DateTime.now(),
      status: data['status'] ?? 'Pending',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'items': items.map((i) => i.toMap()).toList(),
      'totalAmount': totalAmount,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'status': status,
    };
  }
}
