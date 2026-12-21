import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/components/section_card.dart';
import '../../../../../core/constants/app_constant.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/funcations/translation.dart';
import '../../controller/settings_bloc.dart';
import 'settings_dialogs.dart';

class AccountCard extends StatelessWidget {
  const AccountCard({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<SettingsBloc>();
    final state = context.watch<SettingsBloc>().state;
    return SectionCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          ListTile(
            leading: const Icon(PhosphorIconsRegular.user),
            title: Text(
              state.displayName.isNotEmpty
                  ? state.displayName
                  : AppStrings.fullName.trans,
            ),
            subtitle: Text(state.email, textDirection: TextDirection.ltr),
            trailing: const Icon(PhosphorIconsRegular.pencilSimple, size: 18),
            onTap: () async {
              final name = await showNameDialog(context, state.displayName);
              if (name != null) bloc.add(SettingsNameChanged(name));
            },
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(PhosphorIconsRegular.coins),
            title: Text(AppStrings.currency.trans),
            trailing: DropdownButton<String>(
              value: state.currency,
              underline: const SizedBox(),
              items: [
                for (final c in {...AppConstants.currencies, state.currency})
                  DropdownMenuItem(value: c, child: Text(c)),
              ],
              onChanged: (c) {
                if (c != null) bloc.add(SettingsCurrencyChanged(c));
              },
            ),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(PhosphorIconsRegular.key),
            title: Text(AppStrings.changePassword.trans),
            trailing: const Icon(PhosphorIconsRegular.caretRight),
            onTap: () async {
              final password = await showChangePasswordDialog(context);
              if (password != null) {
                bloc.add(SettingsPasswordChanged(password));
              }
            },
          ),
        ],
      ),
    );
  }
}
