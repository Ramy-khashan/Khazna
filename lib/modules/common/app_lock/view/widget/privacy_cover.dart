import 'package:flutter/material.dart';

import '../../../../../core/constants/app_colors.dart';

class PrivacyCover extends StatelessWidget {
  const PrivacyCover({super.key});

  @override
  Widget build(BuildContext context) {
    return const ColoredBox(
      color: AppColors.primary,
      child: Center(
        child: Icon(Icons.shield_rounded, size: 72, color: Colors.white),
      ),
    );
  }
}
