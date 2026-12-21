import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_enum.dart';
import '../../../../core/repository/api_exception.dart';
import '../../../../core/repository/data_sync.dart';
import '../../../../core/repository/expenses_repository.dart';
import '../../../../core/repository/models/finance_models.dart';
import '../../../../core/repository/savings_repository.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc(this._expenses, this._savings, this._sync)
    : super(const DashboardState()) {
    on<DashboardStarted>(_onStarted);
    on<DashboardRefreshed>((event, emit) => _load(emit));
  }

  final ExpensesRepository _expenses;
  final SavingsRepository _savings;
  final DataSync _sync;
  StreamSubscription<DataKind>? _syncSub;

  Future<void> _onStarted(
    DashboardStarted event,
    Emitter<DashboardState> emit,
  ) async {
    _syncSub = _sync.stream
        .where((k) => k == DataKind.expenses || k == DataKind.savings)
        .listen((_) => add(const DashboardRefreshed()));
    await _load(emit);
  }

  Future<void> _load(Emitter<DashboardState> emit) async {
    try {
      final (expenses, goals, entries) = await (
        _expenses.monthExpenses(DateTime.now()),
        _savings.goals(),
        _savings.entries(),
      ).wait;
      emit(
        state.copyWith(
          expenses: expenses,
          goals: goals,
          entries: entries,
          status: RequestStatus.success,
        ),
      );
    } on ParallelWaitError<dynamic, dynamic> {
      emit(state.copyWith(status: RequestStatus.failed));
    } on ApiException {
      emit(state.copyWith(status: RequestStatus.failed));
    }
  }

  @override
  Future<void> close() {
    _syncSub?.cancel();
    return super.close();
  }
}
