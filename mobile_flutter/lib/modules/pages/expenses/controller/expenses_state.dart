part of 'expenses_bloc.dart';

class ExpensesState extends Equatable {
  const ExpensesState({
    required this.month,
    this.expenses = const [],
    this.category,
    this.query = '',
    this.searching = false,
    this.status = RequestStatus.loading,
  });

  factory ExpensesState.initial() {
    final now = DateTime.now();
    return ExpensesState(month: DateTime(now.year, now.month));
  }

  static const uncategorized = '';

  final DateTime month;
  final List<Expense> expenses;
  final String? category;
  final String query;
  final bool searching;
  final RequestStatus status;

  bool get isFiltered => category != null || query.trim().isNotEmpty;

  List<Expense> visible(List<Category> categories) {
    final q = query.trim().toLowerCase();
    bool matchesText(Expense e) {
      if (q.isEmpty) return true;
      if (e.note?.toLowerCase().contains(q) ?? false) return true;
      final name = categories
          .where((c) => c.id == e.categoryId)
          .firstOrNull
          ?.name;
      return name?.toLowerCase().contains(q) ?? false;
    }

    return [
      for (final e in expenses)
        if ((category == null || (e.categoryId ?? uncategorized) == category) &&
            matchesText(e))
          e,
    ];
  }

  ExpensesState copyWith({
    DateTime? month,
    List<Expense>? expenses,
    String? category,
    bool clearCategory = false,
    String? query,
    bool? searching,
    RequestStatus? status,
  }) {
    return ExpensesState(
      month: month ?? this.month,
      expenses: expenses ?? this.expenses,
      category: clearCategory ? null : category ?? this.category,
      query: query ?? this.query,
      searching: searching ?? this.searching,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [
    month,
    expenses,
    category,
    query,
    searching,
    status,
  ];
}
