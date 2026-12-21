import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../constants/app_strings.dart';
import '../funcations/format.dart';
import '../funcations/translation.dart';

class MonthSwitcher extends StatelessWidget {
  const MonthSwitcher({super.key, required this.month, required this.onShift});
  final DateTime month;

  final ValueChanged<int> onShift;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final isCurrent = month.year == now.year && month.month == now.month;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          tooltip: AppStrings.previousMonth.trans,
          onPressed: () => onShift(-1),
          icon: const Icon(PhosphorIconsRegular.caretLeft),
        ),
        Text(
          monthLabel(context, month),
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        IconButton(
          tooltip: AppStrings.nextMonth.trans,
          onPressed: isCurrent ? null : () => onShift(1),
          icon: const Icon(PhosphorIconsRegular.caretRight),
        ),
      ],
    );
  }
}
