part of 'expense_form_bloc.dart';

class ExpenseFormState extends Equatable {
  const ExpenseFormState({
    required this.date,
    this.categoryId,
    this.existingReceipt,
    this.receipt,
    this.receiptName,
    this.done = false,
    this.notice = '',
    this.status = RequestStatus.init,
  });

  factory ExpenseFormState.from(Expense? e) => ExpenseFormState(
    date: e?.spentOn ?? DateTime.now(),
    categoryId: e?.categoryId,
    existingReceipt: e?.receiptPath,
  );

  final DateTime date;
  final String? categoryId;

  final String? existingReceipt;

  final Uint8List? receipt;
  final String? receiptName;

  final bool done;
  final String notice;
  final RequestStatus status;

  bool get hasReceipt => receipt != null || existingReceipt != null;

  ExpenseFormState copyWith({
    DateTime? date,
    String? categoryId,
    bool clearCategory = false,
    Uint8List? receipt,
    String? receiptName,
    bool clearPicked = false,
    bool clearExisting = false,
    bool? done,
    String? notice,
    RequestStatus? status,
  }) {
    return ExpenseFormState(
      date: date ?? this.date,
      categoryId: clearCategory ? null : categoryId ?? this.categoryId,
      existingReceipt: clearExisting ? null : existingReceipt,
      receipt: clearPicked ? null : receipt ?? this.receipt,
      receiptName: clearPicked ? null : receiptName ?? this.receiptName,
      done: done ?? this.done,
      notice: notice ?? this.notice,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [
    date,
    categoryId,
    existingReceipt,

    identityHashCode(receipt),
    receiptName,
    done,
    notice,
    status,
  ];
}
