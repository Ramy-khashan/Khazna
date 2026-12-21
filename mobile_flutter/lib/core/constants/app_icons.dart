import 'package:flutter/material.dart';

const categoryIcons = <String, IconData>{
  'restaurant': Icons.restaurant,
  'directions_car': Icons.directions_car,
  'receipt_long': Icons.receipt_long,
  'shopping_bag': Icons.shopping_bag,
  'favorite': Icons.favorite,
  'movie': Icons.movie,
  'home': Icons.home,
  'school': Icons.school,
  'phone': Icons.phone_iphone,
  'coffee': Icons.local_cafe,
  'gift': Icons.card_giftcard,
  'fitness': Icons.fitness_center,
  'pets': Icons.pets,
  'flight': Icons.flight,
  'category': Icons.category,
};

IconData iconFor(String name) => categoryIcons[name] ?? Icons.category;

Color hexColor(String hex) =>
    Color(int.parse(hex.replaceFirst('#', ''), radix: 16) | 0xFF000000);

Color categoryColor(BuildContext context, String hex) {
  final c = hexColor(hex);
  if (Theme.of(context).brightness == Brightness.light) return c;
  final hsl = HSLColor.fromColor(c);
  return hsl.lightness < 0.55 && c.computeLuminance() < 0.12
      ? hsl.withLightness(0.62).toColor()
      : c;
}
