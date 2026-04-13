import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../menu/models/menu_item.dart';

part 'cart_provider.g.dart';

class CartItem {
  final MenuItem menuItem;
  int quantity;

  CartItem({required this.menuItem, required this.quantity});
}

@riverpod
class Cart extends _$Cart {
  @override
  List<CartItem> build() => [];

  void addItem(MenuItem item) {
    final existing = state.indexWhere((e) => e.menuItem.id == item.id);
    if (existing >= 0) {
      state = [
        for (int i = 0; i < state.length; i++)
          if (i == existing)
            CartItem(menuItem: state[i].menuItem, quantity: state[i].quantity + 1)
          else
            state[i],
      ];
    } else {
      state = [...state, CartItem(menuItem: item, quantity: 1)];
    }
  }

  void removeItem(String itemId) {
    final existing = state.indexWhere((e) => e.menuItem.id == itemId);
    if (existing < 0) return;

    if (state[existing].quantity > 1) {
      state = [
        for (int i = 0; i < state.length; i++)
          if (i == existing)
            CartItem(menuItem: state[i].menuItem, quantity: state[i].quantity - 1)
          else
            state[i],
      ];
    } else {
      state = state.where((e) => e.menuItem.id != itemId).toList();
    }
  }

  void deleteItem(String itemId) {
    state = state.where((e) => e.menuItem.id != itemId).toList();
  }

  void clearCart() {
    state = [];
  }

  int quantityOf(String itemId) {
    final item = state.where((e) => e.menuItem.id == itemId);
    return item.isEmpty ? 0 : item.first.quantity;
  }
}

@riverpod
double cartTotal(CartTotalRef ref) {
  final items = ref.watch(cartProvider);
  return items.fold(0, (sum, item) => sum + (item.menuItem.price * item.quantity));
}

@riverpod
int cartItemCount(CartItemCountRef ref) {
  final items = ref.watch(cartProvider);
  return items.fold(0, (sum, item) => sum + item.quantity);
}
