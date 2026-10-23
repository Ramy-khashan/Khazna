part of 'stats_bloc.dart';

class StatsState extends Equatable {
  const StatsState({
    required this.month,
    this.monthExpenses = const [],
    this.recent = const [],
    this.entries = const [],
    this.monthStatus = RequestStatus.loading,
    this.status = RequestStatus.loading,
  });

  factory StatsState.initial() {
    final now = DateTime.now();
    return StatsState(month: DateTime(now.year, now.month));
  }

  final DateTime month;
  final List<Expense> monthExpenses;

  final List<Expense> recent;
  final List<SavingsEntry> entries;

  final RequestStatus monthStatus;

  final RequestStatus status;

  double get monthTotal => monthExpenses.fold(0, (s, e) => s + e.amount);

  double get savedInMonth => entries
      .where(
        (e) => e.savedOn.year == month.year && e.savedOn.month == month.month,
      )
      .fold(0, (s, e) => s + e.amount);

  int get daysInMonth {
    final now = DateTime.now();
    final isCurrent = month.year == now.year && month.month == now.month;
    return isCurrent ? now.day : DateTime(month.year, month.month + 1, 0).day;
  }

  List<MapEntry<String?, double>> get byCategory {
    final totals = <String?, double>{};
    for (final e in monthExpenses) {
      totals[e.categoryId] = (totals[e.categoryId] ?? 0) + e.amount;
    }
    return totals.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
  }

  List<(DateTime, double)> get monthlyTotals {
    final now = DateTime.now();
    final months = [
      for (var i = 5; i >= 0; i--) DateTime(now.year, now.month - i),
    ];
    final totals = {for (final m in months) m: 0.0};
    for (final e in recent) {
      final k = DateTime(e.spentOn.year, e.spentOn.month);
      if (totals.containsKey(k)) totals[k] = totals[k]! + e.amount;
    }
    return [for (final m in months) (m, totals[m]!)];
  }

  StatsState copyWith({
    DateTime? month,
    List<Expense>? monthExpenses,
    List<Expense>? recent,
    List<SavingsEntry>? entries,
    RequestStatus? monthStatus,
    RequestStatus? status,
  }) {
    return StatsState(
      month: month ?? this.month,
      monthExpenses: monthExpenses ?? this.monthExpenses,
      recent: recent ?? this.recent,
      entries: entries ?? this.entries,
      monthStatus: monthStatus ?? this.monthStatus,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [
    month,
    monthExpenses,
    recent,
    entries,
    monthStatus,
    status,
  ];
}
