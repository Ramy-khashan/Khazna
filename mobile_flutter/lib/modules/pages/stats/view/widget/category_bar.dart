import 'package:flutter/material.dart';

import '../../../../../core/components/amount_text.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/funcations/translation.dart';
import '../../../../../core/repository/models/finance_models.dart';

class CategoryBar extends StatelessWidget {
  const CategoryBar({
    super.key,
    required this.category,
    required this.value,
    required this.share,
  });
  final Category? category;
  final double value;
  final double share;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final color = category == null
        ? palette.muted
        : categoryColor(context, category!.color);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        children: [
          Row(
            children: [
              Icon(
                iconFor(category?.icon ?? 'category'),
                size: 18,
                color: color,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(category?.name ?? AppStrings.uncategorized.trans),
              ),
              Text(
                '${(share * 100).toStringAsFixed(0)}%',
                style: TextStyle(color: palette.muted),
              ),
              const SizedBox(width: 10),
              AmountText(
                value,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: share,
              minHeight: 8,
              color: color,
              backgroundColor: palette.border,
            ),
          ),
        ],
      ),
    );
  }
}
