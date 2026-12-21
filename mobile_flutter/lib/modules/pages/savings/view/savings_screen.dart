import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/amount_text.dart';
import '../../../../core/components/empty_hint.dart';
import '../../../../core/components/request_view.dart';
import '../../../../core/components/responsive_split_view.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/funcations/common_fun.dart';
import '../../../../core/funcations/translation.dart';
import '../controller/savings_bloc.dart';
import 'widget/goal_card.dart';
import 'widget/goal_dialog.dart';

class SavingsScreen extends StatelessWidget {
  const SavingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SavingsBloc, SavingsState>(
      listenWhen: (previous, current) =>
          current.notice.isNotEmpty && previous.notice != current.notice,
      listener: (context, state) {
        AppToast(state.notice, isError: true);
        context.read<SavingsBloc>().add(const SavingsNoticeConsumed());
      },
      builder: (context, state) {
        final bloc = context.read<SavingsBloc>();
        return Scaffold(
          appBar: AppBar(title: Text(AppStrings.navSavings.trans)),
          floatingActionButton: FloatingActionButton.extended(
            // Tabs live together in an IndexedStack, so FAB hero tags would clash.
            heroTag: null,
            onPressed: () => showGoalDialog(context),
            icon: const Icon(PhosphorIconsRegular.flag),
            label: Text(AppStrings.newGoal.trans),
          ),
          body: RefreshIndicator(
            onRefresh: () async => bloc.add(const SavingsRefreshed()),
            child: ResponsiveSplitView(
              physics: const AlwaysScrollableScrollPhysics(),
              start: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.success,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppStrings.totalSaved.trans,
                        style: const TextStyle(color: Colors.white70),
                      ),
                      const SizedBox(height: 4),
                      AmountText(
                        state.total,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              end: [
                RequestView(
                  status: state.status,
                  onRetry: () => bloc.add(const SavingsRefreshed()),
                  child: state.goals.isEmpty
                      ? const EmptyHint(AppStrings.firstGoalHint)
                      : Column(
                          children: [
                            for (final g in state.goals)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: GoalCard(goal: g),
                              ),
                          ],
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
