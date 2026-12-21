import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/components/amount_text.dart';
import '../../../../../core/components/confirm_dialog.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/funcations/format.dart';
import '../../../../../core/funcations/translation.dart';
import '../../../../../core/repository/models/finance_models.dart';
import '../../controller/goal_details_bloc.dart';

class EntryTile extends StatelessWidget {
  const EntryTile({super.key, required this.entry});
  final SavingsEntry entry;

  @override
  Widget build(BuildContext context) {
    final deposit = entry.amount > 0;
    return ListTile(
      leading: Icon(
        deposit ? PhosphorIconsRegular.arrowDown : PhosphorIconsRegular.arrowUp,
        color: deposit ? AppColors.success : AppColors.danger,
      ),
      title: AmountText(entry.amount.abs()),
      subtitle: Text(
        [
          fullDate(context, entry.savedOn),
          if (entry.note != null) entry.note!,
        ].join(' • '),
      ),
      trailing: IconButton(
        tooltip: AppStrings.delete.trans,
        icon: const Icon(PhosphorIconsRegular.trash, size: 20),
        onPressed: () async {
          final bloc = context.read<GoalDetailsBloc>();
          final ok = await confirmDelete(
            context,
            title: AppStrings.deleteEntryTitle.trans,
            message: AppStrings.cannotUndo.trans,
          );
          if (ok) bloc.add(GoalEntryDeleted(entry.id));
        },
      ),
    );
  }
}
