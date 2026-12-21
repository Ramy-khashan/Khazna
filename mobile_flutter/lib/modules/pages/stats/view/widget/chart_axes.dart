import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/app_colors.dart';
import 'package:intl/intl.dart' show NumberFormat;

String shortAmount(double v) => NumberFormat.compact(locale: 'en').format(v);

({bool rtl, AxisTitles values, AxisTitles none}) chartAxes(
  BuildContext context,
  bool hidden,
) {
  final muted = context.palette.muted;
  return (
    rtl: Directionality.of(context) == TextDirection.rtl,
    values: AxisTitles(
      sideTitles: SideTitles(
        showTitles: !hidden,
        reservedSize: 40,

        maxIncluded: false,
        getTitlesWidget: (v, meta) => SideTitleWidget(
          meta: meta,
          child: Text(
            shortAmount(v),
            style: TextStyle(fontSize: 11, color: muted),
          ),
        ),
      ),
    ),
    none: const AxisTitles(),
  );
}
