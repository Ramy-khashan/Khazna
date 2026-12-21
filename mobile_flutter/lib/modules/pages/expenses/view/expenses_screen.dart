import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/amount_text.dart';
import '../../../../core/components/empty_hint.dart';
import '../../../../core/components/is_scrollable_widget.dart';
import '../../../../core/components/month_switcher.dart';
import '../../../../core/components/request_view.dart';
import '../../../../core/components/responsive_row_column.dart';
import '../../../../core/components/section_card.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/funcations/responsive.dart';
import '../../../../core/funcations/translation.dart';
import '../../categories/controller/categories_bloc.dart';
import '../../expense_form/view/expense_form_sheet.dart';
import '../controller/expenses_bloc.dart';
import 'widget/category_filter_bar.dart';
import 'widget/expense_tile.dart';

class ExpensesScreen extends StatelessWidget {
  const ExpensesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = context.watch<CategoriesBloc>().state.categories;
    return BlocBuilder<ExpensesBloc, ExpensesState>(
      builder: (context, state) {
        final bloc = context.read<ExpensesBloc>();
        final visible = state.visible(categories);
        final total = visible.fold<double>(0, (s, e) => s + e.amount);
        final bool isTablet = context.isLandscape;
        return Scaffold(
          appBar: AppBar(
            title: state.searching
                ? TextField(
                    controller: bloc.searchController,
                    autofocus: true,
                    onChanged: (q) => bloc.add(ExpensesQueryChanged(q)),
                    decoration: InputDecoration(
                      hintText: AppStrings.searchExpenses.trans,
                      filled: false,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                    ),
                  )
                : Text(AppStrings.navExpenses.trans),
            actions: [
              IconButton(
                tooltip: state.searching
                    ? AppStrings.close.trans
                    : AppStrings.search.trans,
                onPressed: () => bloc.add(const ExpensesSearchToggled()),
                icon: Icon(
                  state.searching
                      ? PhosphorIconsRegular.x
                      : PhosphorIconsRegular.magnifyingGlass,
                ),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            // Tabs live together in an IndexedStack, so FAB hero tags would clash.
            heroTag: null,
            tooltip: AppStrings.newExpense.trans,
            onPressed: () => showExpenseFormSheet(context),
            child: const Icon(PhosphorIconsRegular.plus),
          ),
          body: ResponsiveRowColumn(
            isTablet: isTablet,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: isTablet ? 1 : 0,
                child: IsScrollableWidget(
                  isScroll: isTablet,
                  padding: const EdgeInsets.only(top: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      MonthSwitcher(
                        month: state.month,
                        onShift: (m) => bloc.add(ExpensesMonthShifted(m)),
                      ),
                      CategoryFilterBar(selected: state.category),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: SectionCard(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                state.isFiltered
                                    ? AppStrings.filteredTotal.trans
                                    : AppStrings.total.trans,
                                style: TextStyle(color: context.palette.muted),
                              ),
                              AmountText(
                                total,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: RequestView(
                  status: state.status,
                  onRetry: () => bloc.add(const ExpensesRefreshed()),
                  child: visible.isEmpty
                      ? Center(
                          child: EmptyHint(
                            state.isFiltered
                                ? AppStrings.noMatches
                                : AppStrings.noExpensesInMonth,
                          ),
                        )
                      : RefreshIndicator(
                          onRefresh: () async =>
                              bloc.add(const ExpensesRefreshed()),
                          child: ListView.separated(
                            padding: EdgeInsets.only(
                              bottom: 96 + MediaQuery.paddingOf(context).bottom,
                            ),
                            itemCount: visible.length,
                            separatorBuilder: (_, _) =>
                                const Divider(height: 1, indent: 72),
                            itemBuilder: (_, i) =>
                                ExpenseTile(expense: visible[i]),
                          ),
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
