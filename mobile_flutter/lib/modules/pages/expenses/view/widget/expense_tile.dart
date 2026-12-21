import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../config/router/app_router_key.dart';
import '../../../../../core/components/amount_text.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/funcations/format.dart';
import '../../../../../core/funcations/router_handler.dart';
import '../../../../../core/funcations/translation.dart';
import '../../../../../core/repository/models/finance_models.dart';
import '../../../categories/controller/categories_bloc.dart';
import '../../../expense_form/view/expense_form_sheet.dart';

class ExpenseTile extends StatelessWidget {
  const ExpenseTile({super.key, required this.expense});
  final Expense expense;

  @override
  Widget build(BuildContext context) {
    final cat = context.select<CategoriesBloc, Category?>(
      (bloc) => bloc.state.byId(expense.categoryId),
    );
    final color = cat == null
        ? context.palette.muted
        : categoryColor(context, cat.color);
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: color.withValues(alpha: 0.12),
        child: Icon(iconFor(cat?.icon ?? 'category'), color: color, size: 20),
      ),
      title: Text(cat?.name ?? AppStrings.uncategorized.trans),
      subtitle: Text(
        [
          dayLabel(context, expense.spentOn),
          if (expense.note != null) expense.note!,
        ].join(' • '),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (expense.receiptPath != null)
            IconButton(
              tooltip: AppStrings.receipt.trans,
              icon: const Icon(
                PhosphorIconsRegular.paperclip,
                color: AppColors.secondary,
              ),
              onPressed: () => RouterHandler.navigate(
                context,
                AppRouterKeys.receipt,
                queryParameters: {'path': expense.receiptPath!},
              ),
            ),
          AmountText(
            expense.amount,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ],
      ),
      onTap: () => showExpenseFormSheet(context, expense: expense),
    );
  }
}
