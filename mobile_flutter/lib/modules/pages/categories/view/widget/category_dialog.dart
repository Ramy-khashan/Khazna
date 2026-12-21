import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_constant.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/funcations/translation.dart';
import '../../../../../core/repository/models/finance_models.dart';
import '../../controller/categories_bloc.dart';

Future<void> showCategoryDialog(
  BuildContext context, {
  required int count,
  Category? category,
}) async {
  final bloc = context.read<CategoriesBloc>();
  const palette = AppConstants.categoryPalette;
  final name = TextEditingController(text: category?.name ?? '');
  var icon = category?.icon ?? 'category';
  var color = category?.color ?? palette[count % palette.length];
  final ok = await showDialog<bool>(
    context: context,
    useRootNavigator: false,
    builder: (d) => StatefulBuilder(
      builder: (d, set) => AlertDialog(
        title: Text(
          category == null
              ? AppStrings.newCategory.trans
              : AppStrings.editCategory.trans,
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: name,
                autofocus: category == null,
                maxLength: 40,
                decoration: InputDecoration(
                  labelText: AppStrings.categoryName.trans,
                ),
              ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final hex in palette)
                    InkResponse(
                      onTap: () => set(() => color = hex),
                      child: CircleAvatar(
                        radius: 14,
                        backgroundColor: categoryColor(d, hex),
                        child: color == hex
                            ? const Icon(
                                PhosphorIconsRegular.check,
                                size: 16,
                                color: Colors.white,
                              )
                            : null,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 4,
                children: [
                  for (final e in categoryIcons.entries)
                    IconButton(
                      isSelected: icon == e.key,
                      style: IconButton.styleFrom(
                        backgroundColor: icon == e.key
                            ? categoryColor(d, color).withValues(alpha: 0.18)
                            : null,
                      ),
                      icon: Icon(
                        e.value,
                        color: icon == e.key ? categoryColor(d, color) : null,
                      ),
                      onPressed: () => set(() => icon = e.key),
                    ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(d, false),
            child: Text(AppStrings.cancel.trans),
          ),
          TextButton(
            onPressed: () => Navigator.pop(d, true),
            child: Text(
              category == null ? AppStrings.add.trans : AppStrings.save.trans,
            ),
          ),
        ],
      ),
    ),
  );
  if (ok != true) return;
  bloc.add(
    CategorySaved(id: category?.id, name: name.text, icon: icon, color: color),
  );
}
