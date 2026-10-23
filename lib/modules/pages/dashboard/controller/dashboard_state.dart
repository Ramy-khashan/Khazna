part of 'dashboard_bloc.dart';

class DashboardState extends Equatable {
  const DashboardState({
    this.expenses = const [],
    this.goals = const [],
    this.entries = const [],
    this.status = RequestStatus.loading,
  });

  final List<Expense> expenses;
  final List<SavingsGoal> goals;
  final List<SavingsEntry> entries;
  final RequestStatus status;

  double get spent => expenses.fold(0, (s, e) => s + e.amount);

  double get totalSaved => goals.fold(0, (s, g) => s + g.saved);

  double get savedThisMonth {
    final now = DateTime.now();
    return entries
        .where(
          (e) => e.savedOn.year == now.year && e.savedOn.month == now.month,
        )
        .fold(0, (s, e) => s + e.amount);
  }

  DashboardState copyWith({
    List<Expense>? expenses,
    List<SavingsGoal>? goals,
    List<SavingsEntry>? entries,
    RequestStatus? status,
  }) {
    return DashboardState(
      expenses: expenses ?? this.expenses,
      goals: goals ?? this.goals,
      entries: entries ?? this.entries,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [expenses, goals, entries, status];
}
