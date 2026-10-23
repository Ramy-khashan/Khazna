import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_enum.dart';
import '../../../../core/repository/api_exception.dart';
import '../../../../core/repository/data_sync.dart';
import '../../../../core/repository/expenses_repository.dart';
import '../../../../core/repository/models/finance_models.dart';

part 'expenses_event.dart';
part 'expenses_state.dart';

class ExpensesBloc extends Bloc<ExpensesEvent, ExpensesState> {
  ExpensesBloc(this._repo, this._sync) : super(ExpensesState.initial()) {
    on<ExpensesStarted>(_onStarted);
    on<ExpensesRefreshed>((event, emit) => _load(emit));
    on<ExpensesMonthShifted>(_onMonth);
    on<ExpensesCategoryFiltered>(
      (event, emit) => emit(
        state.copyWith(
          category: event.category == state.category ? null : event.category,
          clearCategory:
              event.category == null || event.category == state.category,
        ),
      ),
    );
    on<ExpensesQueryChanged>(
      (event, emit) => emit(state.copyWith(query: event.query)),
    );
    on<ExpensesSearchToggled>(_onSearchToggled);
  }

  final ExpensesRepository _repo;
  final DataSync _sync;
  final searchController = TextEditingController();
  StreamSubscription<DataKind>? _syncSub;

  Future<void> _onStarted(
    ExpensesStarted event,
    Emitter<ExpensesState> emit,
  ) async {
    _syncSub = _sync.stream
        .where((k) => k == DataKind.expenses)
        .listen((_) => add(const ExpensesRefreshed()));
    await _load(emit);
  }

  Future<void> _onMonth(
    ExpensesMonthShifted event,
    Emitter<ExpensesState> emit,
  ) async {
    final m = state.month;
    emit(
      state.copyWith(
        month: DateTime(m.year, m.month + event.months),
        status: RequestStatus.loading,
      ),
    );
    await _load(emit);
  }

  void _onSearchToggled(
    ExpensesSearchToggled event,
    Emitter<ExpensesState> emit,
  ) {
    if (state.searching) searchController.clear();
    emit(state.copyWith(searching: !state.searching, query: ''));
  }

  Future<void> _load(Emitter<ExpensesState> emit) async {
    try {
      emit(
        state.copyWith(
          expenses: await _repo.monthExpenses(state.month),
          status: RequestStatus.success,
        ),
      );
    } on ApiException {
      emit(state.copyWith(status: RequestStatus.failed));
    }
  }

  @override
  Future<void> close() {
    _syncSub?.cancel();
    searchController.dispose();
    return super.close();
  }
}
