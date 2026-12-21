import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../funcations/translation.dart';

class EmptyHint extends StatelessWidget {
  const EmptyHint(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(32),
    child: Text(
      text.trans,
      textAlign: TextAlign.center,
      style: TextStyle(color: context.palette.muted),
    ),
  );
}
