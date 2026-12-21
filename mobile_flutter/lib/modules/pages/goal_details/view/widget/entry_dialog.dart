import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/funcations/common_fun.dart';
import '../../../../../core/funcations/translation.dart';
import '../../../../../core/repository/models/finance_models.dart';
import '../../controller/goal_details_bloc.dart';

Future<void> showEntryDialog(
  BuildContext context,
  SavingsGoal goal, {
  required bool deposit,
}) async {
  final bloc = context.read<GoalDetailsBloc>();
  final amount = TextEditingController();
  final note = TextEditingController();
  final ok = await showDialog<bool>(
    context: context,
    useRootNavigator: false,
    builder: (c) => AlertDialog(
      title: Text(
        deposit
            ? AppStrings.depositTo.transNamed({'goal': goal.name})
            : AppStrings.withdrawFrom.transNamed({'goal': goal.name}),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: amount,
            autofocus: true,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [amountFormatter],
            decoration: InputDecoration(labelText: AppStrings.amount.trans),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: note,
            maxLength: 300,
            decoration: InputDecoration(
              labelText: AppStrings.noteOptional.trans,
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(c, false),
          child: Text(AppStrings.cancel.trans),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            minimumSize: const Size(88, 44),
            backgroundColor: deposit ? AppColors.success : AppColors.danger,
            foregroundColor: Colors.white,
          ),
          onPressed: () => Navigator.pop(c, true),
          child: Text(AppStrings.confirm.trans),
        ),
      ],
    ),
  );
  final value = double.tryParse(amount.text);
  if (ok != true || value == null) return;
  bloc.add(GoalEntryAdded(amount: value, deposit: deposit, note: note.text));
}
