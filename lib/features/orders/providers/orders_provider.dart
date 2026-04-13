import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

import '../models/order.dart';
import '../../cart/providers/cart_provider.dart';
import '../../auth/providers/auth_provider.dart';

part 'orders_provider.g.dart';

@riverpod
Future<List<Order>> userOrders(UserOrdersRef ref) async {
  final user = ref.watch(currentUserProvider);
  if (user == null) return [];

  final response = await Supabase.instance.client
      .from('orders')
      .select()
      .eq('user_id', user.id)
      .order('created_at', ascending: false);

  return (response as List<dynamic>)
      .map((e) => Order.fromJson(e as Map<String, dynamic>))
      .toList();
}

@riverpod
Future<Order?> orderById(OrderByIdRef ref, String orderId) async {
  final response = await Supabase.instance.client
      .from('orders')
      .select()
      .eq('id', orderId)
      .single();

  return Order.fromJson(response as Map<String, dynamic>);
}

// Real-time order stream for a specific order (used in token page)
@riverpod
Stream<Order?> orderStream(OrderStreamRef ref, String orderId) {
  return Supabase.instance.client
      .from('orders')
      .stream(primaryKey: ['id'])
      .eq('id', orderId)
      .map((rows) {
        if (rows.isEmpty) return null;
        return Order.fromJson(rows.first);
      });
}

// All orders - for admin
@riverpod
Stream<List<Order>> allOrdersStream(AllOrdersStreamRef ref) {
  return Supabase.instance.client
      .from('orders')
      .stream(primaryKey: ['id'])
      .order('created_at', ascending: false)
      .map((rows) => rows
          .map((e) => Order.fromJson(e as Map<String, dynamic>))
          .toList());
}

// Active orders only (not completed/cancelled) - for admin
@riverpod
Stream<List<Order>> activeOrdersStream(ActiveOrdersStreamRef ref) {
  return Supabase.instance.client
      .from('orders')
      .stream(primaryKey: ['id'])
      .order('created_at', ascending: false)
      .map((rows) {
        final orders = rows
            .map((e) => Order.fromJson(e as Map<String, dynamic>))
            .toList();
        return orders
            .where((o) =>
                o.status != OrderStatus.completed &&
                o.status != OrderStatus.cancelled &&
                o.status != OrderStatus.refunded)
            .toList();
      });
}

@riverpod
class OrderRepository extends _$OrderRepository {
  @override
  void build() {}

  /// Creates a new order and returns the order ID
  Future<String> placeOrder({
    required List<CartItem> cartItems,
    required String paymentMethod,
    String? paymentId,
    required String userName,
  }) async {
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) throw Exception('Not authenticated');

    final orderId = const Uuid().v4();
    final tokenNumber = _generateToken();

    final orderItems = cartItems
        .map((item) => {
              'menu_item_id': item.menuItem.id,
              'name': item.menuItem.name,
              'price': item.menuItem.price,
              'quantity': item.quantity,
              'image_url': item.menuItem.imageUrl,
              'is_veg': item.menuItem.isVeg,
            })
        .toList();

    final totalAmount = cartItems.fold<double>(
        0, (sum, item) => sum + item.menuItem.price * item.quantity);

    await Supabase.instance.client.from('orders').insert({
      'id': orderId,
      'token_number': tokenNumber,
      'user_id': user.id,
      'user_name': userName,
      'items': orderItems,
      'total_amount': totalAmount,
      'status': OrderStatus.pending.name,
      'payment_method': paymentMethod,
      'payment_id': paymentId,
    });

    ref.invalidate(userOrdersProvider);
    return orderId;
  }

  Future<void> cancelOrder(String orderId, {String? reason}) async {
    await Supabase.instance.client.from('orders').update({
      'status': OrderStatus.cancelled.name,
      'cancel_reason': reason ?? 'Cancelled by student',
      'updated_at': DateTime.now().toIso8601String(),
    }).eq('id', orderId);
    ref.invalidate(userOrdersProvider);
  }

  Future<void> markAsCompleted(String orderId) async {
    await Supabase.instance.client.from('orders').update({
      'status': OrderStatus.completed.name,
      'updated_at': DateTime.now().toIso8601String(),
    }).eq('id', orderId);
  }

  Future<void> markAsRefunded(String orderId) async {
    await Supabase.instance.client.from('orders').update({
      'status': OrderStatus.refunded.name,
      'updated_at': DateTime.now().toIso8601String(),
    }).eq('id', orderId);
  }

  Future<void> updateStatus(String orderId, OrderStatus status) async {
    await Supabase.instance.client.from('orders').update({
      'status': status.name,
      'updated_at': DateTime.now().toIso8601String(),
    }).eq('id', orderId);
  }

  String _generateToken() {
    final now = DateTime.now();
    final timeStr = '${now.hour.toString().padLeft(2, '0')}${now.minute.toString().padLeft(2, '0')}';
    final random = (100 + (DateTime.now().millisecondsSinceEpoch % 900)).toString();
    return '#$timeStr$random';
  }
}
