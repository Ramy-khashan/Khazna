part of 'expenses_bloc.dart';

sealed class ExpensesEvent extends Equatable {
  const ExpensesEvent();
  @override
  List<Object?> get props => [];
}

final class ExpensesStarted extends ExpensesEvent {
  const ExpensesStarted();
}

final class ExpensesRefreshed extends ExpensesEvent {
  const ExpensesRefreshed();
}

final class ExpensesMonthShifted extends ExpensesEvent {
  const ExpensesMonthShifted(this.months);
  final int months;
  @override
  List<Object?> get props => [months];
}

final class ExpensesCategoryFiltered extends ExpensesEvent {
  const ExpensesCategoryFiltered(this.category);
  final String? category;
  @override
  List<Object?> get props => [category];
}

final class ExpensesQueryChanged extends ExpensesEvent {
  const ExpensesQueryChanged(this.query);
  final String query;
  @override
  List<Object?> get props => [query];
}

final class ExpensesSearchToggled extends ExpensesEvent {
  const ExpensesSearchToggled();
}
