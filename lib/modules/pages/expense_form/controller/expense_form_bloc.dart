import 'dart:typed_data';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_enum.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/funcations/common_fun.dart';
import '../../../../core/repository/api_exception.dart';
import '../../../../core/repository/expenses_repository.dart';
import '../../../../core/repository/models/finance_models.dart';

part 'expense_form_event.dart';
part 'expense_form_state.dart';

class ExpenseFormBloc extends Bloc<ExpenseFormEvent, ExpenseFormState> {
  ExpenseFormBloc(this._repo, this.expense)
    : super(ExpenseFormState.from(expense)) {
    amountController.text = expense == null
        ? ''
        : editableAmount(expense!.amount);
    noteController.text = expense?.note ?? '';
    on<ExpenseFormCategorySelected>(
      (event, emit) => emit(
        state.copyWith(
          categoryId: event.categoryId,
          clearCategory: event.categoryId == null,
        ),
      ),
    );
    on<ExpenseFormDateChanged>(
      (event, emit) => emit(state.copyWith(date: event.date)),
    );
    on<ExpenseFormReceiptPicked>(
      (event, emit) => emit(
        state.copyWith(
          receipt: event.bytes,
          receiptName: event.name,
          clearExisting: true,
        ),
      ),
    );
    on<ExpenseFormReceiptRemoved>(
      (event, emit) =>
          emit(state.copyWith(clearPicked: true, clearExisting: true)),
    );
    on<ExpenseFormSubmitted>(_onSubmit);
    on<ExpenseFormDeleted>(_onDelete);
    on<ExpenseFormNoticeConsumed>(
      (event, emit) => emit(state.copyWith(notice: '')),
    );
  }

  final ExpensesRepository _repo;
  final Expense? expense;
  final amountController = TextEditingController();
  final noteController = TextEditingController();

  bool get isEditing => expense != null;

  Future<void> _onSubmit(
    ExpenseFormSubmitted event,
    Emitter<ExpenseFormState> emit,
  ) async {
    final amount = double.tryParse(amountController.text);
    if (amount == null || amount <= 0) {
      emit(state.copyWith(notice: AppStrings.enterValidAmount));
      return;
    }
    emit(state.copyWith(status: RequestStatus.loading, notice: ''));
    String? uploaded;
    try {
      if (state.receipt != null) {
        uploaded = await _repo.uploadReceipt(
          state.receipt!,
          state.receiptName ?? 'receipt',
        );
      }
      final receiptPath = uploaded ?? state.existingReceipt;
      final old = expense;
      if (old == null) {
        await _repo.addExpense(
          amount: amount,
          categoryId: state.categoryId,
          spentOn: state.date,
          note: noteController.text,
          receiptPath: receiptPath,
        );
      } else {
        await _repo.updateExpense(
          old.id,
          amount: amount,
          categoryId: state.categoryId,
          spentOn: state.date,
          note: noteController.text,
          receiptPath: receiptPath,
        );

        if (old.receiptPath != null && old.receiptPath != receiptPath) {
          await _repo.deleteReceipt(old.receiptPath!);
        }
      }
      emit(state.copyWith(status: RequestStatus.success, done: true));
    } on ApiException catch (error) {
      if (uploaded != null) await _repo.deleteReceipt(uploaded);
      emit(state.copyWith(status: RequestStatus.failed, notice: error.message));
    }
  }

  Future<void> _onDelete(
    ExpenseFormDeleted event,
    Emitter<ExpenseFormState> emit,
  ) async {
    emit(state.copyWith(status: RequestStatus.loading, notice: ''));
    try {
      await _repo.deleteExpense(expense!);
      emit(state.copyWith(status: RequestStatus.success, done: true));
    } on ApiException catch (error) {
      emit(state.copyWith(status: RequestStatus.failed, notice: error.message));
    }
  }

  @override
  Future<void> close() {
    amountController.dispose();
    noteController.dispose();
    return super.close();
  }
}
