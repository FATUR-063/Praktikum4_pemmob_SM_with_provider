import 'package:material_ui/material_ui.dart';

class Item {
  final String name;
  final int price;
  final IconData icon;

  const Item({
    required this.name,
    required this.price,
    this.icon = Icons.devices,
  });
}
