import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:state_management_demo/main.dart';
import 'package:state_management_demo/models/item.dart';
import 'package:state_management_demo/providers/cart_provider.dart';
import 'package:state_management_demo/utils/currency_formatter.dart';

void main() {
  testWidgets('Tambah barang lalu checkout mengosongkan keranjang', (tester) async {
    await tester.pumpWidget(ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: const MyApp(),
    ));

    await tester.tap(find.byIcon(Icons.add).first);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.shopping_cart));
    await tester.pumpAndSettle();

    expect(find.text('Laptop'), findsOneWidget);
    await tester.tap(find.text('Checkout'));
    await tester.pump();
    expect(find.text('Keranjang kosong'), findsOneWidget);
  });

  testWidgets('Hapus per item mengosongkan keranjang', (tester) async {
    await tester.pumpWidget(ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: const MyApp(),
    ));

    await tester.tap(find.byIcon(Icons.add).first);
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.shopping_cart));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.delete_outline));
    await tester.pumpAndSettle();
    expect(find.text('Keranjang kosong'), findsOneWidget);
  });

  test('CartProvider dan formatRupiah bekerja sesuai spesifikasi', () {
    final cart = CartProvider();
    const laptop = Item(name: 'Laptop', price: 10000000);
    cart.addItem(laptop);
    expect(cart.totalPrice, 10000000);
    expect(formatRupiah(cart.totalPrice), 'Rp 10.000.000');
    cart.removeItem(laptop);
    expect(cart.items, isEmpty);
  });
}