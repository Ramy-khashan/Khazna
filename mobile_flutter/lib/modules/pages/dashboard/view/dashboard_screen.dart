import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/app_controller/app_controller_bloc.dart';
import '../../../../core/components/empty_hint.dart';
import '../../../../core/components/request_view.dart';
import '../../../../core/components/responsive_split_view.dart';
import '../../../../core/components/section_card.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/funcations/translation.dart';
import '../../expense_form/view/expense_form_sheet.dart';
import '../../expenses/view/widget/expense_tile.dart';
import '../../settings/controller/settings_bloc.dart';
import '../controller/dashboard_bloc.dart';
import 'widget/hero_card.dart';
import 'widget/stat_tile.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final hidden = context.select<AppControllerBloc, bool>(
      (bloc) => bloc.state.hideAmounts,
    );
    final settings = context.watch<SettingsBloc>().state;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          settings.displayName.isNotEmpty
              ? AppStrings.greeting.transNamed({'name': settings.displayName})
              : AppStrings.appName.trans,
        ),
        actions: [
          IconButton(
            tooltip: hidden
                ? AppStrings.showAmounts.trans
                : AppStrings.hideAmounts.trans,
            onPressed: () => context.read<AppControllerBloc>().add(
              AppHideAmountsChanged(!hidden),
            ),
            icon: Icon(
              hidden ? PhosphorIconsRegular.eyeSlash : PhosphorIconsRegular.eye,
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        // Tabs live together in an IndexedStack, so FAB hero tags would clash.
        heroTag: null,
        onPressed: () => showExpenseFormSheet(context),
        icon: const Icon(PhosphorIconsRegular.plus),
        label: Text(AppStrings.expense.trans),
      ),
      body: BlocBuilder<DashboardBloc, DashboardState>(
        builder: (context, state) {
          final bloc = context.read<DashboardBloc>();
          return RefreshIndicator(
            onRefresh: () async => bloc.add(const DashboardRefreshed()),
            child: ResponsiveSplitView(
              physics: const AlwaysScrollableScrollPhysics(),
              gap: 20,
              start: [
                HeroCard(spent: state.spent, salary: settings.salary),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: StatTile(
                        icon: PhosphorIconsRegular.piggyBank,
                        color: AppColors.success,
                        label: AppStrings.totalSavings.trans,
                        value: state.totalSaved,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: StatTile(
                        icon: PhosphorIconsRegular.trendUp,
                        color: AppColors.secondary,
                        label: AppStrings.savedThisMonth.trans,
                        value: state.savedThisMonth,
                      ),
                    ),
                  ],
                ),
              ],
              end: [
                Text(
                  AppStrings.recentExpenses.trans,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                RequestView(
                  status: state.status,
                  onRetry: () => bloc.add(const DashboardRefreshed()),
                  child: state.expenses.isEmpty
                      ? const EmptyHint(AppStrings.noExpensesThisMonth)
                      : SectionCard(
                          padding: EdgeInsets.zero,
                          child: Column(
                            children: [
                              for (final e in state.expenses.take(6))
                                ExpenseTile(expense: e),
                            ],
                          ),
                        ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
