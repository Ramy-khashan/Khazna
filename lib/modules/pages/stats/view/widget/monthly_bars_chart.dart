import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/app_colors.dart';

import '../../../../../core/funcations/format.dart';
import 'chart_axes.dart';

class MonthlyBarsChart extends StatelessWidget {
  const MonthlyBarsChart({
    super.key,
    required this.totals,
    required this.hidden,
    required this.currency,
  });
  final List<(DateTime, double)> totals;
  final bool hidden;
  final String currency;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final axes = chartAxes(context, hidden);
    final data = axes.rtl ? totals.reversed.toList() : totals;
    final current = totals.last.$1;
    final maxY = totals.fold<double>(0, (m, t) => t.$2 > m ? t.$2 : m);
    return BarChart(
      BarChartData(
        maxY: maxY == 0 ? 1 : maxY * 1.15,
        alignment: BarChartAlignment.spaceAround,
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
              getTitlesWidget: (v, meta) => SideTitleWidget(
                meta: meta,
                child: Text(
                  shortMonth(context, data[v.toInt()].$1),
                  style: TextStyle(fontSize: 11, color: palette.muted),
                ),
              ),
            ),
          ),
        ),
        barTouchData: BarTouchData(
          touchTooltipData: BarTouchTooltipData(
            getTooltipColor: (_) => palette.text,
            getTooltipItem: (group, _, rod, _) => BarTooltipItem(
              '${monthLabel(context, data[group.x].$1)}\n'
              '${money(rod.toY, currency, hidden: hidden)}',
              TextStyle(color: palette.background, fontSize: 12),
            ),
          ),
        ),
        barGroups: [
          for (var i = 0; i < data.length; i++)
            BarChartGroupData(
              x: i,
              barRods: [
                BarChartRodData(
                  toY: data[i].$2,
                  width: 22,
                  color: data[i].$1 == current
                      ? palette.accent
                      : AppColors.secondary,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(4),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
