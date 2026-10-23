import 'package:flutter/material.dart';

import '../../../../../core/constants/app_colors.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(4, 20, 4, 8),
    child: Text(
      text,
      style: TextStyle(
        color: context.palette.muted,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}
