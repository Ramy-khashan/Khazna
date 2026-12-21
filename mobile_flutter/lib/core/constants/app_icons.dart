import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

const categoryIcons = <String, IconData>{
  'restaurant': PhosphorIconsFill.forkKnife,
  'directions_car': PhosphorIconsFill.car,
  'receipt_long': PhosphorIconsFill.receipt,
  'shopping_bag': PhosphorIconsFill.shoppingBag,
  'favorite': PhosphorIconsFill.heart,
  'movie': PhosphorIconsFill.filmSlate,
  'home': PhosphorIconsFill.house,
  'school': PhosphorIconsFill.graduationCap,
  'phone': PhosphorIconsFill.deviceMobile,
  'coffee': PhosphorIconsFill.coffee,
  'gift': PhosphorIconsFill.gift,
  'fitness': PhosphorIconsFill.barbell,
  'pets': PhosphorIconsFill.pawPrint,
  'flight': PhosphorIconsFill.airplane,
  'category': PhosphorIconsFill.squaresFour,
};

IconData iconFor(String name) =>
    categoryIcons[name] ?? PhosphorIconsFill.squaresFour;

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
