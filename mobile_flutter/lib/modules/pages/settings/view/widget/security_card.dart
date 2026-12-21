import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../config/app_controller/app_controller_bloc.dart';
import '../../../../../core/components/section_card.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/funcations/translation.dart';
import '../../../../common/app_lock/controller/app_lock_bloc.dart';

class SecurityCard extends StatelessWidget {
  const SecurityCard({super.key});

  @override
  Widget build(BuildContext context) {
    final app = context.read<AppControllerBloc>();
    final state = context.watch<AppControllerBloc>().state;
    return SectionCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          SwitchListTile(
            secondary: const Icon(PhosphorIconsRegular.fingerprint),
            title: Text(AppStrings.appLock.trans),
            subtitle: Text(AppStrings.appLockSubtitle.trans),
            value: state.appLock,
            onChanged: (v) async {
              // Turning the lock OFF requires proving identity first.
              if (!v &&
                  !await AppLockBloc.verify(AppStrings.disableLockReason)) {
                return;
              }
              app.add(AppLockChanged(v));
            },
          ),
          const Divider(height: 1),
          SwitchListTile(
            secondary: const Icon(PhosphorIconsRegular.eyeSlash),
            title: Text(AppStrings.hideAmounts.trans),
            subtitle: Text(AppStrings.hideAmountsSubtitle.trans),
            value: state.hideAmounts,
            onChanged: (v) => app.add(AppHideAmountsChanged(v)),
          ),
        ],
      ),
    );
  }
}
