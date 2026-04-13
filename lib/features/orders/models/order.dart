import '../../menu/models/menu_item.dart';

enum OrderStatus {
  pending,
  preparing,
  ready,
  completed,
  cancelled,
  refunded;

  String get label {
    switch (this) {
      case OrderStatus.pending:
        return 'Pending';
      case OrderStatus.preparing:
        return 'Preparing';
      case OrderStatus.ready:
        return 'Ready for Pickup';
      case OrderStatus.completed:
        return 'Completed';
      case OrderStatus.cancelled:
        return 'Cancelled';
      case OrderStatus.refunded:
        return 'Refunded';
    }
  }

  static OrderStatus fromString(String value) {
    return OrderStatus.values.firstWhere(
      (e) => e.name == value,
      orElse: () => OrderStatus.pending,
    );
  }
}

class OrderItem {
  final String menuItemId;
  final String name;
  final double price;
  final int quantity;
  final String? imageUrl;
  final bool isVeg;

  const OrderItem({
    required this.menuItemId,
    required this.name,
    required this.price,
    required this.quantity,
    this.imageUrl,
    required this.isVeg,
  });

  double get total => price * quantity;

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      menuItemId: json['menu_item_id'] as String,
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
      quantity: json['quantity'] as int,
      imageUrl: json['image_url'] as String?,
      isVeg: json['is_veg'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'menu_item_id': menuItemId,
      'name': name,
      'price': price,
      'quantity': quantity,
      'image_url': imageUrl,
      'is_veg': isVeg,
    };
  }

  factory OrderItem.fromMenuItem(MenuItem item, int qty) {
    return OrderItem(
      menuItemId: item.id,
      name: item.name,
      price: item.price,
      quantity: qty,
      imageUrl: item.imageUrl,
      isVeg: item.isVeg,
    );
  }
}

class Order {
  final String id;
  final String tokenNumber;
  final String userId;
  final String userName;
  final List<OrderItem> items;
  final double totalAmount;
  final OrderStatus status;
  final String paymentMethod; // 'upi' | 'cash' | 'card'
  final String? paymentId;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final String? cancelReason;

  const Order({
    required this.id,
    required this.tokenNumber,
    required this.userId,
    required this.userName,
    required this.items,
    required this.totalAmount,
    required this.status,
    required this.paymentMethod,
    this.paymentId,
    required this.createdAt,
    this.updatedAt,
    this.cancelReason,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    final itemsList = (json['items'] as List<dynamic>)
        .map((e) => OrderItem.fromJson(e as Map<String, dynamic>))
        .toList();

    return Order(
      id: json['id'] as String,
      tokenNumber: json['token_number'] as String,
      userId: json['user_id'] as String,
      userName: json['user_name'] as String? ?? 'Student',
      items: itemsList,
      totalAmount: (json['total_amount'] as num).toDouble(),
      status: OrderStatus.fromString(json['status'] as String),
      paymentMethod: json['payment_method'] as String? ?? 'upi',
      paymentId: json['payment_id'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
      cancelReason: json['cancel_reason'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'token_number': tokenNumber,
      'user_id': userId,
      'user_name': userName,
      'items': items.map((e) => e.toJson()).toList(),
      'total_amount': totalAmount,
      'status': status.name,
      'payment_method': paymentMethod,
      'payment_id': paymentId,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
      'cancel_reason': cancelReason,
    };
  }

  Order copyWith({
    String? id,
    String? tokenNumber,
    String? userId,
    String? userName,
    List<OrderItem>? items,
    double? totalAmount,
    OrderStatus? status,
    String? paymentMethod,
    String? paymentId,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? cancelReason,
  }) {
    return Order(
      id: id ?? this.id,
      tokenNumber: tokenNumber ?? this.tokenNumber,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      items: items ?? this.items,
      totalAmount: totalAmount ?? this.totalAmount,
      status: status ?? this.status,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      paymentId: paymentId ?? this.paymentId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      cancelReason: cancelReason ?? this.cancelReason,
    );
  }
}
