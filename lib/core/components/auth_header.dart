import 'package:flutter/material.dart';
import 'package:khazna/core/constants/app_constant.dart';
import 'package:khazna/core/funcations/responsive.dart';

import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../funcations/translation.dart';

class AuthHeader extends StatelessWidget {
  const AuthHeader({super.key, this.icon, this.subtitle});

  /// Shown instead of the app logo when set.
  final IconData? icon;

  /// Translation key, defaults to the app tagline.
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon == null)
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.asset(
              AppConstants.appLogoImage,
              width: 200.width,
              height: 140,
              fit: BoxFit.cover,
            ),
          )
        else
          Icon(icon, size: 96, color: palette.accent),
        SizedBox(height: 12.height),

        Text(
          (subtitle ?? AppStrings.tagline).trans,
          textAlign: TextAlign.center,
          style: TextStyle(color: palette.muted, fontSize: 24.fontSize),
        ),
        SizedBox(height: 50.height),
      ],
    );
  }
}
