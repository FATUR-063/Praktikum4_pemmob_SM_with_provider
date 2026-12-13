import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../models/item.dart';
import '../providers/cart_provider.dart';
import '../utils/currency_formatter.dart';

class CatalogScreen extends StatelessWidget {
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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog Barang'),
        actions: [
          Consumer<CartProvider>(
            builder: (context, cart, child) => IconButton(
              tooltip: 'Buka Keranjang',
              onPressed: () => Navigator.pushNamed(context, '/cart'),
              icon: Badge(
                isLabelVisible: cart.items.isNotEmpty,
                label: Text('${cart.items.length}'),
                child: const Icon(Icons.shopping_cart),
              ),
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
                  context.read<CartProvider>().addItem(item);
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
