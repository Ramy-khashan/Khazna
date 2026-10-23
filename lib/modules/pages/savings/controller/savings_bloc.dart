import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_enum.dart';
import '../../../../core/repository/api_exception.dart';
import '../../../../core/repository/data_sync.dart';
import '../../../../core/repository/models/finance_models.dart';
import '../../../../core/repository/savings_repository.dart';

part 'savings_event.dart';
part 'savings_state.dart';

class SavingsBloc extends Bloc<SavingsEvent, SavingsState> {
  SavingsBloc(this._repo, this._sync) : super(const SavingsState()) {
    on<SavingsStarted>(_onStarted);
    on<SavingsRefreshed>((event, emit) => _load(emit));
    on<SavingsGoalSaved>(_onGoalSaved);
    on<SavingsNoticeConsumed>(
      (event, emit) => emit(state.copyWith(notice: '')),
    );
  }

  final SavingsRepository _repo;
  final DataSync _sync;
  StreamSubscription<DataKind>? _syncSub;

  Future<void> _onStarted(
    SavingsStarted event,
    Emitter<SavingsState> emit,
  ) async {
    _syncSub = _sync.stream
        .where((k) => k == DataKind.savings)
        .listen((_) => add(const SavingsRefreshed()));
    await _load(emit);
  }

  Future<void> _load(Emitter<SavingsState> emit) async {
    try {
      emit(
        state.copyWith(
          goals: await _repo.goals(),
          status: RequestStatus.success,
        ),
      );
    } on ApiException {
      emit(state.copyWith(status: RequestStatus.failed));
    }
  }

  Future<void> _onGoalSaved(
    SavingsGoalSaved event,
    Emitter<SavingsState> emit,
  ) async {
    if (event.name.trim().isEmpty) return;
    try {
      if (event.id == null) {
        await _repo.addGoal(event.name, event.target, event.deadline);
      } else {
        await _repo.updateGoal(
          event.id!,
          name: event.name,
          target: event.target,
          deadline: event.deadline,
        );
      }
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
