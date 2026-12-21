import 'dart:io';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/components/app_button.dart';
import '../../../../core/components/auth_header.dart';
import '../../../../core/components/auth_layout.dart';
import '../../../../core/components/language_button.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_constant.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/funcations/translation.dart';

/// Shown when this build is disabled in `app_versions`. There is no way out
/// except updating; the router keeps redirecting here until the row is enabled.
class ForceUpdateScreen extends StatelessWidget {
  const ForceUpdateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          actions: const [LanguageButton()],
        ),
        body: AuthLayout(
          header: const AuthHeader(
            icon: PhosphorIconsRegular.arrowCircleUp,
            subtitle: AppStrings.updateRequired,
          ),
          children: [
            Text(
              AppStrings.updateRequiredMessage.trans,
              textAlign: TextAlign.center,
              style: TextStyle(color: context.palette.muted, fontSize: 16),
            ),
            const SizedBox(height: 24),
            AppButton(
              text: AppStrings.updateNow.trans,
              onTap: () => launchUrl(
                Uri.parse(
                  Platform.isIOS
                      ? AppConstants.iosStoreUrl
                      : AppConstants.androidStoreUrl,
                ),
                mode: LaunchMode.externalApplication,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
