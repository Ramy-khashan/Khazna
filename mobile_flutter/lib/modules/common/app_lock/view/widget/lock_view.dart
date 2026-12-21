import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/components/responsive_row_column.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/funcations/responsive.dart';
import '../../../../../core/funcations/service_locator.dart';
import '../../../../../core/funcations/translation.dart';
import '../../../../../core/repository/auth_repository.dart';
import '../../controller/app_lock_bloc.dart';

class LockView extends StatelessWidget {
  const LockView({super.key, required this.error});
  final String error;

  @override
  Widget build(BuildContext context) {
    final bool isTablet = context.isLandscape;
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: ResponsiveRowColumn(
            isTablet: isTablet,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      PhosphorIconsRegular.lock,
                      size: 72,
                      color: Colors.white,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      AppStrings.appLocked.trans,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (error.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Text(
                        error,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.white70),
                      ),
                    ],
                  ],
                ),
              ),
              Expanded(
                flex: isTablet ? 1 : 0,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.secondary,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () => context.read<AppLockBloc>().add(
                        const AppLockUnlockRequested(),
                      ),
                      icon: const Icon(PhosphorIconsRegular.fingerprint),
                      label: Text(AppStrings.unlock.trans),
                    ),
                    TextButton(
                      onPressed: () => sl<AuthRepository>().signOut(),
                      child: Text(
                        AppStrings.signOut.trans,
                        style: const TextStyle(color: Colors.white70),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
