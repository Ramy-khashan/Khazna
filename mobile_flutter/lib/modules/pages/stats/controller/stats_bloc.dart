import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_enum.dart';
import '../../../../core/repository/api_exception.dart';
import '../../../../core/repository/data_sync.dart';
import '../../../../core/repository/expenses_repository.dart';
import '../../../../core/repository/models/finance_models.dart';
import '../../../../core/repository/savings_repository.dart';

part 'stats_event.dart';
part 'stats_state.dart';

class StatsBloc extends Bloc<StatsEvent, StatsState> {
  StatsBloc(this._expenses, this._savings, this._sync)
    : super(StatsState.initial()) {
    on<StatsStarted>(_onStarted);
    on<StatsRefreshed>((event, emit) => _load(emit));
    on<StatsMonthShifted>(_onMonth);
  }

  final ExpensesRepository _expenses;
  final SavingsRepository _savings;
  final DataSync _sync;
  StreamSubscription<DataKind>? _syncSub;

  Future<void> _onStarted(StatsStarted event, Emitter<StatsState> emit) async {
    _syncSub = _sync.stream
        .where((k) => k == DataKind.expenses || k == DataKind.savings)
        .listen((_) => add(const StatsRefreshed()));
    await _load(emit);
  }

  Future<void> _onMonth(
    StatsMonthShifted event,
    Emitter<StatsState> emit,
  ) async {
    final m = state.month;
    emit(
      state.copyWith(
        month: DateTime(m.year, m.month + event.months),
        monthStatus: RequestStatus.loading,
      ),
    );
    try {
      emit(
        state.copyWith(
          monthExpenses: await _expenses.monthExpenses(state.month),
          monthStatus: RequestStatus.success,
        ),
      );
    } on ApiException {
      emit(state.copyWith(monthStatus: RequestStatus.failed));
    }
  }

  Future<void> _load(Emitter<StatsState> emit) async {
    try {
      final (month, recent, entries) = await (
        _expenses.monthExpenses(state.month),
        _expenses.recentExpenses(),
        _savings.entries(),
      ).wait;
      emit(
        state.copyWith(
          monthExpenses: month,
          recent: recent,
          entries: entries,
          monthStatus: RequestStatus.success,
          status: RequestStatus.success,
        ),
      );
    } on ParallelWaitError<dynamic, dynamic> {
      emit(
        state.copyWith(
          monthStatus: RequestStatus.failed,
          status: RequestStatus.failed,
        ),
      );
    }
  }

  @override
  Future<void> close() {
    _syncSub?.cancel();
    return super.close();
  }
}
