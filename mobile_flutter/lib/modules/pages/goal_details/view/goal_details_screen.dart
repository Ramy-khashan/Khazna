import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/confirm_dialog.dart';
import '../../../../core/components/empty_hint.dart';
import '../../../../core/components/is_scrollable_widget.dart';
import '../../../../core/components/request_view.dart';
import '../../../../core/components/responsive_row_column.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/funcations/common_fun.dart';
import '../../../../core/funcations/responsive.dart';
import '../../../../core/funcations/router_handler.dart';
import '../../../../core/funcations/translation.dart';
import '../../../../core/repository/models/finance_models.dart';
import '../../savings/controller/savings_bloc.dart';
import '../../savings/view/widget/goal_dialog.dart';
import '../controller/goal_details_bloc.dart';
import 'widget/entry_dialog.dart';
import 'widget/entry_tile.dart';

class GoalDetailsScreen extends StatelessWidget {
  const GoalDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<GoalDetailsBloc>();
    final goal = context.select<SavingsBloc, SavingsGoal?>(
      (b) => b.state.byId(bloc.goalId),
    );
    return BlocConsumer<GoalDetailsBloc, GoalDetailsState>(
      listenWhen: (previous, current) =>
          current.notice.isNotEmpty && previous.notice != current.notice ||
          current.deleted && !previous.deleted,
      listener: (context, state) {
        if (state.deleted) {
          RouterHandler.pop(context);
          return;
        }
        AppToast(state.notice, isError: true);
        bloc.add(const GoalDetailsNoticeConsumed());
      },
      builder: (context, state) {
        final bool isTablet = context.isLandscape;
        if (goal == null) {
          return Scaffold(
            appBar: AppBar(),
            body: const Center(child: CircularProgressIndicator()),
          );
        }
        return Scaffold(
          appBar: AppBar(
            title: Text(goal.name),
            actions: [
              IconButton(
                tooltip: AppStrings.editGoal.trans,
                icon: const Icon(PhosphorIconsRegular.pencilSimple),
                onPressed: () => showGoalDialog(context, goal: goal),
              ),
              IconButton(
                tooltip: AppStrings.deleteGoal.trans,
                icon: const Icon(
                  PhosphorIconsRegular.trash,
                  color: AppColors.danger,
                ),
                onPressed: () async {
                  final ok = await confirmDelete(
                    context,
                    title: AppStrings.deleteGoalTitle.trans,
                    message: AppStrings.deleteGoalMessage.trans,
                  );
                  if (ok) bloc.add(const GoalDeleted());
                },
              ),
            ],
          ),
          body: ResponsiveRowColumn(
            isTablet: isTablet,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: isTablet ? 1 : 0,
                child: IsScrollableWidget(
                  isScroll: isTablet,
                  padding: EdgeInsets.zero,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    // Buttons sit in a row in portrait, stacked in landscape.
                    child: ResponsiveRowColumn(
                      isTablet: !isTablet,
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: isTablet ? 0 : 1,
                          child: FilledButton.icon(
                            style: FilledButton.styleFrom(
                              backgroundColor: AppColors.success,
                              foregroundColor: Colors.white,
                            ),
                            onPressed: () =>
                                showEntryDialog(context, goal, deposit: true),
                            icon: const Icon(PhosphorIconsRegular.plus),
                            label: Text(AppStrings.deposit.trans),
                          ),
                        ),
                        const SizedBox(width: 12, height: 12),
                        Expanded(
                          flex: isTablet ? 0 : 1,
                          child: OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size.fromHeight(52),
                            ),
                            onPressed: () =>
                                showEntryDialog(context, goal, deposit: false),
                            icon: const Icon(PhosphorIconsRegular.minus),
                            label: Text(AppStrings.withdraw.trans),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: isTablet ? 2 : 1,
                child: RequestView(
                  status: state.status,
                  onRetry: () => bloc.add(const GoalDetailsRefreshed()),
                  child: state.entries.isEmpty
                      ? const Center(child: EmptyHint(AppStrings.noMovements))
                      : ListView.separated(
                          itemCount: state.entries.length,
                          separatorBuilder: (_, _) => const Divider(height: 1),
                          itemBuilder: (_, i) =>
                              EntryTile(entry: state.entries[i]),
                        ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
