import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/funcations/translation.dart';
import '../../../categories/controller/categories_bloc.dart';
import '../../controller/expenses_bloc.dart';

class CategoryFilterBar extends StatelessWidget {
  const CategoryFilterBar({super.key, required this.selected});
  final String? selected;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<ExpensesBloc>();
    final categories = context.watch<CategoriesBloc>().state.categories;
    return SizedBox(
      height: 48,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          _Chip(
            label: AppStrings.all.trans,
            selected: selected == null,
            onTap: () => bloc.add(const ExpensesCategoryFiltered(null)),
          ),
          for (final c in categories)
            _Chip(
              label: c.name,
              icon: iconFor(c.icon),
              color: categoryColor(context, c.color),
              selected: selected == c.id,
              onTap: () => bloc.add(ExpensesCategoryFiltered(c.id)),
            ),
          _Chip(
            label: AppStrings.uncategorized.trans,
            selected: selected == ExpensesState.uncategorized,
            onTap: () => bloc.add(
              const ExpensesCategoryFiltered(ExpensesState.uncategorized),
            ),
          ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
    this.color,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;
  final Color? color;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(end: 8),
    child: FilterChip(
      label: Text(label),
      avatar: icon == null ? null : Icon(icon, size: 18, color: color),
      selected: selected,
      showCheckmark: false,
      onSelected: (_) => onTap(),
    ),
  );
}
