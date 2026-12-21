import 'package:flutter/material.dart';

import '../../../../../core/components/amount_text.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/funcations/translation.dart';

class HeroCard extends StatelessWidget {
  const HeroCard({super.key, required this.spent, required this.salary});
  final double spent;
  final double? salary;

  @override
  Widget build(BuildContext context) {
    final remaining = salary == null ? null : salary! - spent;
    final ratio = salary == null || salary == 0
        ? null
        : (spent / salary!).clamp(0, 1).toDouble();
    const white = TextStyle(color: Colors.white);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.secondary],
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.spentThisMonth.trans,
            style: white.copyWith(color: Colors.white70),
          ),
          const SizedBox(height: 4),
          AmountText(
            spent,
            style: white.copyWith(fontSize: 32, fontWeight: FontWeight.w800),
          ),
          if (remaining != null) ...[
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: ratio,
                minHeight: 8,
                backgroundColor: Colors.white24,
                color: (ratio ?? 0) > 0.9 ? Colors.orangeAccent : Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Text(
                  AppStrings.leftFromSalary.trans,
                  style: white.copyWith(color: Colors.white70),
                ),
                const SizedBox(width: 6),
                AmountText(
                  remaining,
                  style: white.copyWith(fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
