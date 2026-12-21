import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../config/app_controller/app_controller_bloc.dart';
import '../../../../../core/components/confirm_dialog.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/funcations/translation.dart';
import '../../../../common/app_lock/controller/app_lock_bloc.dart';
import '../../controller/settings_bloc.dart';
import 'settings_dialogs.dart';

class SignOutButtons extends StatelessWidget {
  const SignOutButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<SettingsBloc>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        OutlinedButton.icon(
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(48),
          ),
          onPressed: () => bloc.add(const SettingsSignedOut()),
          icon: const Icon(PhosphorIconsRegular.signOut),
          label: Text(AppStrings.signOut.trans),
        ),
        const SizedBox(height: 8),
        TextButton.icon(
          onPressed: () async {
            final ok = await confirmDelete(
              context,
              title: AppStrings.signOutEverywhere.trans,
              message: AppStrings.signOutEverywhereMessage.trans,
            );
            if (ok) bloc.add(const SettingsSignedOut(everywhere: true));
          },
          icon: const Icon(
            PhosphorIconsRegular.devices,
            color: AppColors.danger,
          ),
          label: Text(
            AppStrings.signOutEverywhere.trans,
            style: const TextStyle(color: AppColors.danger),
          ),
        ),
        TextButton.icon(
          onPressed: () async {
            final lockEnabled = context.read<AppControllerBloc>().state.appLock;
            if (!await showDeleteAccountDialog(context)) return;

            if (lockEnabled &&
                !await AppLockBloc.verify(AppStrings.deleteAccountReason)) {
              return;
            }
            bloc.add(const SettingsAccountDeleted());
          },
          icon: const Icon(
            PhosphorIconsRegular.trashSimple,
            color: AppColors.danger,
          ),
          label: Text(
            AppStrings.deleteAccount.trans,
            style: const TextStyle(color: AppColors.danger),
          ),
        ),
      ],
    );
  }
}
