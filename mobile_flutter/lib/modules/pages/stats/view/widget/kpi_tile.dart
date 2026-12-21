import 'package:flutter/material.dart';

import '../../../../../core/components/section_card.dart';
import '../../../../../core/constants/app_colors.dart';

class KpiTile extends StatelessWidget {
  const KpiTile(this.label, this.value, {super.key});
  final String label;
  final Widget value;

  @override
  Widget build(BuildContext context) => SectionCard(
    padding: const EdgeInsets.all(12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          label,
          style: TextStyle(color: context.palette.muted, fontSize: 13),
        ),
        const SizedBox(height: 4),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: value,
        ),
      ],
    ),
  );
}
