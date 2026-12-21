import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../../config/router/app_router_key.dart';
import '../../../../../core/components/amount_text.dart';
import '../../../../../core/components/section_card.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/funcations/format.dart';
import '../../../../../core/funcations/router_handler.dart';
import '../../../../../core/funcations/translation.dart';
import '../../../../../core/repository/models/finance_models.dart';

class GoalCard extends StatelessWidget {
  const GoalCard({super.key, required this.goal});
  final SavingsGoal goal;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final perMonth = goal.perMonthNeeded;
    final muted = TextStyle(color: palette.muted);
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => RouterHandler.navigate(
        context,
        AppRouterKeys.goalDetails,
        queryParameters: {'id': goal.id},
      ),
      child: SectionCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  PhosphorIconsRegular.flag,
                  color: AppColors.secondary,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    goal.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                AmountText(
                  goal.saved,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: AppColors.success,
                  ),
                ),
              ],
            ),
            if (goal.progress != null) ...[
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: goal.progress,
                  minHeight: 8,
                  color: AppColors.success,
                  backgroundColor: palette.border,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Text(
                    AppStrings.percentOf.transNamed({
                      'percent': (goal.progress! * 100).toStringAsFixed(0),
                    }),
                    style: muted,
                  ),
                  const SizedBox(width: 4),
                  AmountText(goal.targetAmount!, style: muted),
                ],
              ),
            ],
            if (goal.deadline != null) ...[
              const SizedBox(height: 6),
              Row(
                children: [
                  Icon(
                    PhosphorIconsRegular.calendarBlank,
                    size: 16,
                    color: palette.muted,
                  ),
                  const SizedBox(width: 4),
                  Text(fullDate(context, goal.deadline!), style: muted),
                  if (perMonth != null) ...[
                    const Spacer(),
                    Text(AppStrings.perMonth.trans, style: muted),
                    const SizedBox(width: 4),
                    AmountText(
                      perMonth,
                      style: muted.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ],
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
