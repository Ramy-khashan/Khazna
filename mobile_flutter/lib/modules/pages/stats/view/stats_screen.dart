import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/app_controller/app_controller_bloc.dart';
import '../../../../core/components/month_switcher.dart';
import '../../../../core/components/request_view.dart';
import '../../../../core/components/responsive_split_view.dart';
import '../../../../core/components/section_card.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/funcations/translation.dart';
import '../../settings/controller/settings_bloc.dart';
import '../controller/stats_bloc.dart';
import 'widget/month_summary.dart';
import 'widget/monthly_bars_chart.dart';
import 'widget/savings_line_chart.dart';
import 'widget/stats_title.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final hidden = context.select<AppControllerBloc, bool>(
      (bloc) => bloc.state.hideAmounts,
    );
    final currency = context.select<SettingsBloc, String>(
      (bloc) => bloc.state.currency,
    );
    return Scaffold(
      appBar: AppBar(title: Text(AppStrings.statsTitle.trans)),
      body: BlocBuilder<StatsBloc, StatsState>(
        builder: (context, state) {
          final bloc = context.read<StatsBloc>();
          return RefreshIndicator(
            onRefresh: () async => bloc.add(const StatsRefreshed()),
            child: ResponsiveSplitView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
              gap: 20,
              start: [
                MonthSwitcher(
                  month: state.month,
                  onShift: (m) => bloc.add(StatsMonthShifted(m)),
                ),
                RequestView(
                  status: state.monthStatus,
                  onRetry: () => bloc.add(const StatsRefreshed()),
                  child: MonthSummary(state: state),
                ),
              ],
              end: [
                StatsTitle(AppStrings.last6Months.trans),
                SectionCard(
                  child: SizedBox(
                    height: 220,
                    child: RequestView(
                      status: state.status,
                      child: MonthlyBarsChart(
                        totals: state.monthlyTotals,
                        hidden: hidden,
                        currency: currency,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                StatsTitle(AppStrings.savingsBalance.trans),
                SectionCard(
                  child: SizedBox(
                    height: 220,
                    child: RequestView(
                      status: state.status,
                      child: SavingsLineChart(
                        entries: state.entries,
                        hidden: hidden,
                        currency: currency,
                      ),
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
