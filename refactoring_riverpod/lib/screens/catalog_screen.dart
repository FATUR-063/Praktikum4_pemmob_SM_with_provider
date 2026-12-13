import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/item.dart';
import '../providers/cart_notifier.dart';
import '../utils/currency_formatter.dart';

class CatalogScreen extends ConsumerWidget {
  const CatalogScreen({super.key});

  static const List<Item> catalog = [
    Item(name: 'Laptop', price: 10000000, icon: Icons.laptop_mac),
    Item(name: 'Mouse Wireless', price: 200000, icon: Icons.mouse),
    Item(name: 'Keyboard Mekanikal', price: 500000, icon: Icons.keyboard),
    Item(name: 'Monitor 24 Inch', price: 1850000, icon: Icons.monitor),
    Item(name: 'Headset Gaming', price: 450000, icon: Icons.headset_mic),
    Item(name: 'SSD NVMe 1TB', price: 1150000, icon: Icons.storage),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final itemCount = ref.watch(cartProvider.select((list) => list.length));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog Barang (Riverpod)'),
        actions: [
          IconButton(
            tooltip: 'Buka Keranjang',
            onPressed: () => Navigator.pushNamed(context, '/cart'),
            icon: Badge(
              isLabelVisible: itemCount > 0,
              label: Text('$itemCount'),
              child: const Icon(Icons.shopping_cart),
            ),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: catalog.length,
        itemBuilder: (context, index) {
          final item = catalog[index];
          return Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor:
                    Theme.of(context).colorScheme.primaryContainer,
                child: Icon(
                  item.icon,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
              ),
              title: Text(
                item.name,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(formatRupiah(item.price)),
              trailing: FilledButton.tonalIcon(
                onPressed: () {
                  ref.read(cartProvider.notifier).addItem(item);
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        content: Text('${item.name} ditambahkan ke keranjang!'),
                        duration: const Duration(seconds: 1),
                      ),
                    );
                },
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Tambah'),
              ),
            ),
          );
        },
      ),
    );
  }
}
