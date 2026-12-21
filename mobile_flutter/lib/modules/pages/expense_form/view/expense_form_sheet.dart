import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/router/app_router_key.dart';
import '../../../../core/components/app_button.dart';
import '../../../../core/components/confirm_dialog.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_enum.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/funcations/common_fun.dart';
import '../../../../core/funcations/format.dart';
import '../../../../core/funcations/router_handler.dart';
import '../../../../core/funcations/service_locator.dart';
import '../../../../core/funcations/translation.dart';
import '../../../../core/repository/models/finance_models.dart';
import '../../categories/controller/categories_bloc.dart';
import '../../settings/controller/settings_bloc.dart';
import '../controller/expense_form_bloc.dart';
import 'widget/receipt_source_sheet.dart';

Future<void> showExpenseFormSheet(BuildContext context, {Expense? expense}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => BlocProvider(
      create: (_) => ExpenseFormBloc(sl(), expense),
      child: const ExpenseFormSheet(),
    ),
  );
}

class ExpenseFormSheet extends StatelessWidget {
  const ExpenseFormSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ExpenseFormBloc, ExpenseFormState>(
      listenWhen: (previous, current) =>
          current.notice.isNotEmpty && previous.notice != current.notice ||
          current.done && !previous.done,
      listener: (context, state) {
        if (state.done) {
          RouterHandler.pop(context);
          return;
        }
        AppToast(state.notice, isError: true);
        context.read<ExpenseFormBloc>().add(const ExpenseFormNoticeConsumed());
      },
      child: BlocBuilder<ExpenseFormBloc, ExpenseFormState>(
        builder: (context, state) {
          final bloc = context.read<ExpenseFormBloc>();
          final categories = context.watch<CategoriesBloc>().state.categories;
          final currency = context.select<SettingsBloc, String>(
            (b) => b.state.currency,
          );
          final busy = state.status == RequestStatus.loading;
          return Padding(
            padding: EdgeInsets.only(
              left: 20,
              right: 20,
              top: 20,
              bottom: MediaQuery.viewInsetsOf(context).bottom + 20,
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          bloc.isEditing
                              ? AppStrings.editExpense.trans
                              : AppStrings.newExpense.trans,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      if (bloc.isEditing)
                        IconButton(
                          tooltip: AppStrings.delete.trans,
                          onPressed: busy ? null : () => _delete(context),
                          icon: const Icon(
                            PhosphorIconsRegular.trash,
                            color: AppColors.danger,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: bloc.amountController,
                    autofocus: !bloc.isEditing,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: [amountFormatter],
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                    ),
                    decoration: InputDecoration(
                      labelText: AppStrings.amount.trans,
                      suffixText: currency,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final c in categories)
                        ChoiceChip(
                          selected: state.categoryId == c.id,
                          onSelected: (s) => bloc.add(
                            ExpenseFormCategorySelected(s ? c.id : null),
                          ),
                          avatar: Icon(
                            iconFor(c.icon),
                            size: 18,
                            color: categoryColor(context, c.color),
                          ),
                          label: Text(c.name),
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: bloc.noteController,
                    maxLength: 500,
                    decoration: InputDecoration(
                      labelText: AppStrings.noteOptional.trans,
                      counterText: '',
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () async {
                            final d = await showDatePicker(
                              context: context,
                              initialDate: state.date,
                              firstDate: DateTime(2000),
                              lastDate: DateTime.now(),
                            );
                            if (d != null) bloc.add(ExpenseFormDateChanged(d));
                          },
                          icon: const Icon(PhosphorIconsRegular.calendarBlank),
                          label: Text(fullDate(context, state.date)),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: state.hasReceipt
                              ? () =>
                                    bloc.add(const ExpenseFormReceiptRemoved())
                              : () => showReceiptSourceSheet(context, bloc),
                          icon: Icon(
                            state.hasReceipt
                                ? PhosphorIconsRegular.x
                                : PhosphorIconsRegular.paperclip,
                          ),
                          label: Text(
                            state.hasReceipt
                                ? AppStrings.removeReceipt.trans
                                : AppStrings.attachReceipt.trans,
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (state.receiptName != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        '📎 ${state.receiptName}',
                        style: const TextStyle(color: AppColors.secondary),
                      ),
                    ),
                  if (state.existingReceipt != null)
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: TextButton.icon(
                        onPressed: () => RouterHandler.navigate(
                          context,
                          AppRouterKeys.receipt,
                          queryParameters: {'path': state.existingReceipt!},
                        ),
                        icon: const Icon(PhosphorIconsRegular.receipt),
                        label: Text(AppStrings.viewReceipt.trans),
                      ),
                    ),
                  const SizedBox(height: 20),
                  AppButton(
                    text: AppStrings.save.trans,
                    isLoading: busy,
                    onTap: () => bloc.add(const ExpenseFormSubmitted()),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _delete(BuildContext context) async {
    final bloc = context.read<ExpenseFormBloc>();
    final ok = await confirmDelete(
      context,
      title: AppStrings.deleteExpenseTitle.trans,
      message: bloc.expense!.receiptPath != null
          ? AppStrings.deleteExpenseWithReceipt.trans
          : AppStrings.cannotUndo.trans,
    );
    if (ok) bloc.add(const ExpenseFormDeleted());
  }
}
