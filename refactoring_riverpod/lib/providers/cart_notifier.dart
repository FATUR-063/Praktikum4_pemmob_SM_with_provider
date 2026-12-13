import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/item.dart';

class CartNotifier extends Notifier<List<Item>> {
  @override
  List<Item> build() => [];

  void addItem(Item item) {
    state = [...state, item];
  }

  void removeItemAt(int index) {
    if (index < 0 || index >= state.length) return;
    final next = [...state]..removeAt(index);
    state = next;
  }

  void clearCart() {
    state = [];
  }
}

final cartProvider = NotifierProvider<CartNotifier, List<Item>>(
  CartNotifier.new,
);

final cartTotalProvider = Provider<int>((ref) {
  final items = ref.watch(cartProvider);
  return items.fold(0, (sum, item) => sum + item.price);
});
