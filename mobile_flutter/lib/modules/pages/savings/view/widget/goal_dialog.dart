import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/funcations/common_fun.dart';
import '../../../../../core/funcations/format.dart';
import '../../../../../core/funcations/translation.dart';
import '../../../../../core/repository/models/finance_models.dart';
import '../../controller/savings_bloc.dart';

Future<void> showGoalDialog(BuildContext context, {SavingsGoal? goal}) async {
  final bloc = context.read<SavingsBloc>();
  final name = TextEditingController(text: goal?.name ?? '');
  final target = TextEditingController(
    text: goal?.targetAmount == null ? '' : editableAmount(goal!.targetAmount!),
  );
  var deadline = goal?.deadline;
  final ok = await showDialog<bool>(
    context: context,
    useRootNavigator: false,
    builder: (c) => StatefulBuilder(
      builder: (c, setDialog) => AlertDialog(
        title: Text(
          goal == null
              ? AppStrings.newGoalTitle.trans
              : AppStrings.editGoal.trans,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: name,
              autofocus: goal == null,
              maxLength: 60,
              decoration: InputDecoration(labelText: AppStrings.goalName.trans),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: target,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              inputFormatters: [amountFormatter],
              decoration: InputDecoration(
                labelText: AppStrings.targetOptional.trans,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      final now = DateTime.now();
                      final d = await showDatePicker(
                        context: c,
                        initialDate:
                            deadline ?? DateTime(now.year, now.month + 6),
                        firstDate: now,
                        lastDate: DateTime(now.year + 30),
                      );
                      if (d != null) setDialog(() => deadline = d);
                    },
                    icon: const Icon(PhosphorIconsRegular.calendarBlank),
                    label: Text(
                      deadline == null
                          ? AppStrings.deadlineOptional.trans
                          : fullDate(c, deadline!),
                    ),
                  ),
                ),
                if (deadline != null)
                  IconButton(
                    tooltip: AppStrings.clear.trans,
                    onPressed: () => setDialog(() => deadline = null),
                    icon: const Icon(PhosphorIconsRegular.x),
                  ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: Text(AppStrings.cancel.trans),
          ),
          FilledButton(
            style: FilledButton.styleFrom(minimumSize: const Size(88, 44)),
            onPressed: () => Navigator.pop(c, true),
            child: Text(
              goal == null ? AppStrings.add.trans : AppStrings.save.trans,
            ),
          ),
        ],
      ),
    ),
  );
  if (ok != true) return;
  bloc.add(
    SavingsGoalSaved(
      id: goal?.id,
      name: name.text,
      target: double.tryParse(target.text),
      deadline: deadline,
    ),
  );
}
