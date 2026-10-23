import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_enum.dart';
import '../../../../core/repository/api_exception.dart';
import '../../../../core/repository/data_sync.dart';
import '../../../../core/repository/models/finance_models.dart';
import '../../../../core/repository/savings_repository.dart';

part 'goal_details_event.dart';
part 'goal_details_state.dart';

class GoalDetailsBloc extends Bloc<GoalDetailsEvent, GoalDetailsState> {
  GoalDetailsBloc(this.goalId, this._repo, this._sync)
    : super(const GoalDetailsState()) {
    on<GoalDetailsStarted>(_onStarted);
    on<GoalDetailsRefreshed>((event, emit) => _load(emit));
    on<GoalEntryAdded>(_onEntryAdded);
    on<GoalEntryDeleted>(
      (event, emit) => _run(emit, () => _repo.deleteEntry(event.id)),
    );
    on<GoalDeleted>(_onGoalDeleted);
    on<GoalDetailsNoticeConsumed>(
      (event, emit) => emit(state.copyWith(notice: '')),
    );
  }

  final String goalId;
  final SavingsRepository _repo;
  final DataSync _sync;
  StreamSubscription<DataKind>? _syncSub;

  Future<void> _onStarted(
    GoalDetailsStarted event,
    Emitter<GoalDetailsState> emit,
  ) async {
    _syncSub = _sync.stream
        .where((k) => k == DataKind.savings)
        .listen((_) => add(const GoalDetailsRefreshed()));
    await _load(emit);
  }

  Future<void> _load(Emitter<GoalDetailsState> emit) async {
    if (state.deleted) return;
    try {
      emit(
        state.copyWith(
          entries: await _repo.entries(goalId: goalId),
          status: RequestStatus.success,
        ),
      );
    } on ApiException {
      emit(state.copyWith(status: RequestStatus.failed));
    }
  }

  Future<void> _onEntryAdded(
    GoalEntryAdded event,
    Emitter<GoalDetailsState> emit,
  ) {
    if (event.amount <= 0) return Future.value();
    return _run(
      emit,
      () => _repo.addEntry(
        goalId: goalId,
        amount: event.deposit ? event.amount : -event.amount,
        savedOn: DateTime.now(),
        note: event.note,
      ),
    );
  }

  Future<void> _onGoalDeleted(
    GoalDeleted event,
    Emitter<GoalDetailsState> emit,
  ) async {
    try {
      await _repo.deleteGoal(goalId);
      emit(state.copyWith(deleted: true));
    } on ApiException catch (error) {
      emit(state.copyWith(notice: error.message));
    }
  }

  Future<void> _run(
    Emitter<GoalDetailsState> emit,
    Future<void> Function() action,
  ) async {
    try {
      await action();
    } on ApiException catch (error) {
      emit(state.copyWith(notice: error.message));
    }
  }

  @override
  Future<void> close() {
    _syncSub?.cancel();
    return super.close();
  }
}
