import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_enum.dart';
import '../../../../core/repository/api_exception.dart';
import '../../../../core/repository/categories_repository.dart';
import '../../../../core/repository/data_sync.dart';
import '../../../../core/repository/models/finance_models.dart';

part 'categories_event.dart';
part 'categories_state.dart';

class CategoriesBloc extends Bloc<CategoriesEvent, CategoriesState> {
  CategoriesBloc(this._repo, this._sync) : super(const CategoriesState()) {
    on<CategoriesStarted>(_onStarted);
    on<CategoriesRefreshed>((event, emit) => _load(emit));
    on<CategorySaved>(_onSaved);
    on<CategoryDeleted>(
      (event, emit) => _run(emit, () => _repo.deleteCategory(event.id)),
    );
    on<CategoriesNoticeConsumed>(
      (event, emit) => emit(state.copyWith(notice: '')),
    );
  }

  final CategoriesRepository _repo;
  final DataSync _sync;
  StreamSubscription<DataKind>? _syncSub;

  Future<void> _onStarted(
    CategoriesStarted event,
    Emitter<CategoriesState> emit,
  ) async {
    _syncSub = _sync.stream
        .where((kind) => kind == DataKind.categories)
        .listen((_) => add(const CategoriesRefreshed()));
    await _load(emit);
  }

  Future<void> _load(Emitter<CategoriesState> emit) async {
    try {
      emit(
        state.copyWith(
          categories: await _repo.categories(),
          status: RequestStatus.success,
        ),
      );
    } on ApiException catch (error) {
      emit(state.copyWith(status: RequestStatus.failed, notice: error.message));
    }
  }

  Future<void> _onSaved(CategorySaved event, Emitter<CategoriesState> emit) {
    if (event.name.trim().isEmpty) return Future.value();
    return _run(
      emit,
      () => event.id == null
          ? _repo.addCategory(event.name, event.icon, event.color)
          : _repo.updateCategory(
              event.id!,
              name: event.name,
              icon: event.icon,
              color: event.color,
            ),
    );
  }

  Future<void> _run(
    Emitter<CategoriesState> emit,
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
