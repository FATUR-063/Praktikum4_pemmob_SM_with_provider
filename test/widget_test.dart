import 'package:flutter_test/flutter_test.dart';
import 'package:state_management_demo/models/item.dart';
import 'package:state_management_demo/providers/cart_provider.dart';
import 'package:state_management_demo/utils/currency_formatter.dart';

void main() {
  test('CartProvider menambah, menghitung total, menghapus, dan mengosongkan', () {
    final cart = CartProvider();
    const laptop = Item(name: 'Laptop', price: 10000000);
    const mouse = Item(name: 'Mouse', price: 200000);

    cart.addItem(laptop);
    cart.addItem(mouse);
    expect(cart.items.length, 2);
    expect(cart.totalPrice, 10200000);

    cart.removeItemAt(1);
    expect(cart.items.length, 1);
    expect(cart.totalPrice, 10000000);

    cart.clearCart();
    expect(cart.items, isEmpty);
    expect(cart.totalPrice, 0);
  });

  test('formatRupiah memformat angka ke format Rupiah Indonesia', () {
    expect(formatRupiah(10000000), 'Rp 10.000.000');
    expect(formatRupiah(200000), 'Rp 200.000');
  });
}
