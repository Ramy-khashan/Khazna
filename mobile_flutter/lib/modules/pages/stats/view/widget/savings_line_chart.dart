import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/app_colors.dart';

import '../../../../../core/components/empty_hint.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/funcations/format.dart';
import '../../../../../core/repository/models/finance_models.dart';
import 'chart_axes.dart';

/// Cumulative savings balance at the end of each of the last 6 months.
class SavingsLineChart extends StatelessWidget {
  const SavingsLineChart({
    super.key,
    required this.entries,
    required this.hidden,
    required this.currency,
  });
  final List<SavingsEntry> entries;
  final bool hidden;
  final String currency;

  @override
  Widget build(BuildContext context) {
    if (entries.isEmpty) {
      return const Center(child: EmptyHint(AppStrings.startSavingHint));
    }
    final palette = context.palette;
    final axes = chartAxes(context, hidden);
    final now = DateTime.now();
    final months = [
      for (var i = 5; i >= 0; i--) DateTime(now.year, now.month - i),
    ];
    var points = <(DateTime, double)>[];
    for (final m in months) {
      final end = DateTime(m.year, m.month + 1);
      final bal = entries
          .where((e) => e.savedOn.isBefore(end))
          .fold<double>(0, (s, e) => s + e.amount);
      points.add((m, bal));
    }
    if (axes.rtl) points = points.reversed.toList();
    final maxY = points.fold<double>(0, (m, p) => p.$2 > m ? p.$2 : m);
    return LineChart(
      LineChartData(
        minY: 0,
        maxY: maxY == 0 ? 1 : maxY * 1.15,
        gridData: FlGridData(
          drawVerticalLine: false,
          getDrawingHorizontalLine: (_) =>
              FlLine(color: palette.border, strokeWidth: 1),
        ),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          topTitles: axes.none,
          leftTitles: axes.rtl ? axes.none : axes.values,
          rightTitles: axes.rtl ? axes.values : axes.none,
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: 1,
              getTitlesWidget: (v, meta) => SideTitleWidget(
                meta: meta,
                child: Text(
                  shortMonth(context, points[v.toInt()].$1),
                  style: TextStyle(fontSize: 11, color: palette.muted),
                ),
              ),
            ),
          ),
        ),
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            getTooltipColor: (_) => palette.text,
            getTooltipItems: (spots) => [
              for (final s in spots)
                LineTooltipItem(
                  '${monthLabel(context, points[s.x.toInt()].$1)}\n'
                  '${money(s.y, currency, hidden: hidden)}',
                  TextStyle(color: palette.background, fontSize: 12),
                ),
            ],
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: [
              for (var i = 0; i < points.length; i++)
                FlSpot(i.toDouble(), points[i].$2),
            ],
            color: AppColors.success,
            barWidth: 2,
            dotData: FlDotData(
              getDotPainter: (_, _, _, _) => FlDotCirclePainter(
                radius: 4,
                color: AppColors.success,
                strokeWidth: 2,
                strokeColor: palette.surface,
              ),
            ),
            belowBarData: BarAreaData(
              show: true,
              color: AppColors.success.withValues(alpha: 0.08),
            ),
          ),
        ],
      ),
    );
  }
}
