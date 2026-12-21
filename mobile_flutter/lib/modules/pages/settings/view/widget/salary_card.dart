import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/components/amount_text.dart';
import '../../../../../core/components/section_card.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/funcations/translation.dart';
import '../../controller/settings_bloc.dart';
import 'settings_dialogs.dart';

class SalaryCard extends StatelessWidget {
  const SalaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<SettingsBloc>();
    final profile = context.watch<SettingsBloc>().state.profile;
    if (profile == null) return const SizedBox();
    return SectionCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          SwitchListTile(
            secondary: const Icon(PhosphorIconsRegular.money),
            title: Text(AppStrings.useSalary.trans),
            subtitle: Text(AppStrings.useSalarySubtitle.trans),
            value: profile.salaryEnabled,
            onChanged: (v) => bloc.add(SettingsSalaryToggled(v)),
          ),
          if (profile.salaryEnabled) ...[
            const Divider(height: 1),
            ListTile(
              leading: const Icon(PhosphorIconsRegular.notePencil),
              title: Text(AppStrings.monthlySalary.trans),
              trailing: profile.monthlySalary == null
                  ? Text(
                      AppStrings.tapToAdd.trans,
                      style: const TextStyle(color: AppColors.secondary),
                    )
                  : AmountText(
                      profile.monthlySalary!,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
              onTap: () async {
                final v = await showSalaryDialog(
                  context,
                  profile.monthlySalary,
                );
                if (v != null) bloc.add(SettingsSalaryChanged(v));
              },
            ),
          ],
        ],
      ),
    );
  }
}
