import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/confirm_dialog.dart';
import '../../../../core/components/section_card.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/funcations/common_fun.dart';
import '../../../../core/funcations/translation.dart';
import '../controller/categories_bloc.dart';
import 'widget/category_dialog.dart';

class CategoriesCard extends StatelessWidget {
  const CategoriesCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CategoriesBloc, CategoriesState>(
      listenWhen: (previous, current) =>
          current.notice.isNotEmpty && previous.notice != current.notice,
      listener: (context, state) {
        AppToast(state.notice, isError: true);
        context.read<CategoriesBloc>().add(const CategoriesNoticeConsumed());
      },
      builder: (context, state) {
        final bloc = context.read<CategoriesBloc>();
        return SectionCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              for (final c in state.categories)
                ListTile(
                  dense: true,
                  leading: Icon(
                    iconFor(c.icon),
                    color: categoryColor(context, c.color),
                  ),
                  title: Text(c.name),
                  onTap: () => showCategoryDialog(
                    context,
                    count: state.categories.length,
                    category: c,
                  ),
                  trailing: IconButton(
                    tooltip: AppStrings.delete.trans,
                    icon: const Icon(PhosphorIconsRegular.x, size: 18),
                    onPressed: () async {
                      final ok = await confirmDelete(
                        context,
                        title: AppStrings.deleteCategoryTitle.transNamed({
                          'name': c.name,
                        }),
                        message: AppStrings.deleteCategoryMessage.trans,
                      );
                      if (ok) bloc.add(CategoryDeleted(c.id));
                    },
                  ),
                ),
              ListTile(
                leading: const Icon(
                  PhosphorIconsRegular.plus,
                  color: AppColors.secondary,
                ),
                title: Text(
                  AppStrings.newCategory.trans,
                  style: const TextStyle(color: AppColors.secondary),
                ),
                onTap: () =>
                    showCategoryDialog(context, count: state.categories.length),
              ),
            ],
          ),
        );
      },
    );
  }
}
