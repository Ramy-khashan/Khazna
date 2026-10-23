import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/components/amount_text.dart';
import '../../../../../core/components/empty_hint.dart';
import '../../../../../core/components/section_card.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/funcations/translation.dart';
import '../../../categories/controller/categories_bloc.dart';
import '../../../settings/controller/settings_bloc.dart';
import '../../controller/stats_bloc.dart';
import 'category_bar.dart';
import 'kpi_tile.dart';
import 'stats_title.dart';

class MonthSummary extends StatelessWidget {
  const MonthSummary({super.key, required this.state});
  final StatsState state;

  @override
  Widget build(BuildContext context) {
    final categories = context.watch<CategoriesBloc>().state;
    final salary = context.select<SettingsBloc, double?>(
      (bloc) => bloc.state.salary,
    );
    final kpiStyle = TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w800,
      color: context.palette.text,
    );
    final total = state.monthTotal;
    final saved = state.savedInMonth;
    final byCategory = state.byCategory;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.9,
          children: [
            KpiTile(
              AppStrings.totalExpenses.trans,
              AmountText(total, style: kpiStyle),
            ),
            KpiTile(
              AppStrings.dailyAverage.trans,
              AmountText(total / state.daysInMonth, style: kpiStyle),
            ),
            KpiTile(
              AppStrings.transactions.trans,
              Text('${state.monthExpenses.length}', style: kpiStyle),
            ),
            KpiTile(AppStrings.saved.trans, AmountText(saved, style: kpiStyle)),

            if (salary != null && salary > 0) ...[
              KpiTile(
                AppStrings.spendingOfSalary.trans,
                Text(
                  '${(total / salary * 100).toStringAsFixed(0)}%',
                  style: kpiStyle,
                ),
              ),
              KpiTile(
                AppStrings.savingRate.trans,
                Text(
                  '${(saved / salary * 100).toStringAsFixed(0)}%',
                  style: kpiStyle.copyWith(color: AppColors.success),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 20),
        StatsTitle(AppStrings.byCategory.trans),
        SectionCard(
          child: byCategory.isEmpty
              ? const EmptyHint(AppStrings.noDataThisMonth)
              : Column(
                  children: [
                    for (final entry in byCategory)
                      CategoryBar(
                        category: categories.byId(entry.key),
                        value: entry.value,
                        share: total == 0 ? 0 : entry.value / total,
                      ),
                  ],
                ),
        ),
      ],
    );
  }
}
