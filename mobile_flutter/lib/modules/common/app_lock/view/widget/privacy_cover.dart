import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../../core/constants/app_colors.dart';

class PrivacyCover extends StatelessWidget {
  const PrivacyCover({super.key});

  @override
  Widget build(BuildContext context) {
    return const ColoredBox(
      color: AppColors.primary,
      child: Center(
        child: Icon(
          PhosphorIconsRegular.shieldCheck,
          size: 72,
          color: Colors.white,
        ),
      ),
    );
  }
}
