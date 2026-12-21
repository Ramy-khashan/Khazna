part of 'expense_form_bloc.dart';

sealed class ExpenseFormEvent extends Equatable {
  const ExpenseFormEvent();
  @override
  List<Object?> get props => [];
}

final class ExpenseFormCategorySelected extends ExpenseFormEvent {
  const ExpenseFormCategorySelected(this.categoryId);
  final String? categoryId;
  @override
  List<Object?> get props => [categoryId];
}

final class ExpenseFormDateChanged extends ExpenseFormEvent {
  const ExpenseFormDateChanged(this.date);
  final DateTime date;
  @override
  List<Object?> get props => [date];
}

final class ExpenseFormReceiptPicked extends ExpenseFormEvent {
  const ExpenseFormReceiptPicked(this.bytes, this.name);
  final Uint8List bytes;
  final String name;
  @override
  List<Object?> get props => [identityHashCode(bytes), name];
}

final class ExpenseFormReceiptRemoved extends ExpenseFormEvent {
  const ExpenseFormReceiptRemoved();
}

final class ExpenseFormSubmitted extends ExpenseFormEvent {
  const ExpenseFormSubmitted();
}

final class ExpenseFormDeleted extends ExpenseFormEvent {
  const ExpenseFormDeleted();
}

final class ExpenseFormNoticeConsumed extends ExpenseFormEvent {
  const ExpenseFormNoticeConsumed();
}
