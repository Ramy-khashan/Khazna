import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_enum.dart';
import '../../../../core/repository/api_exception.dart';
import '../../../../core/repository/models/app_version.dart';
import '../../../../core/repository/version_repository.dart';

part 'app_versions_event.dart';
part 'app_versions_state.dart';

class AppVersionsBloc extends Bloc<AppVersionsEvent, AppVersionsState> {
  AppVersionsBloc(this._repo) : super(const AppVersionsState()) {
    on<AppVersionsStarted>((event, emit) => _load(emit));
    on<AppVersionAdded>(
      (event, emit) => _run(
        emit,
        () => _repo.add(
          platform: event.platform,
          version: event.version,
          note: event.note,
        ),
      ),
    );
    on<AppVersionToggled>(
      (event, emit) =>
          _run(emit, () => _repo.setEnabled(event.version, event.enabled)),
    );
    on<AppVersionDeleted>(
      (event, emit) => _run(emit, () => _repo.delete(event.version)),
    );
    on<AppVersionsNoticeConsumed>(
      (event, emit) => emit(state.copyWith(notice: '')),
    );
  }

  final VersionRepository _repo;

  Future<void> _load(Emitter<AppVersionsState> emit) async {
    if (state.versions.isEmpty) {
      emit(state.copyWith(status: RequestStatus.loading));
    }
    try {
      final versions = await _repo.versions();
      emit(state.copyWith(versions: versions, status: RequestStatus.success));
    } on ApiException catch (error) {
      emit(
        state.copyWith(
          status: state.versions.isEmpty ? RequestStatus.failed : null,
          notice: error.message,
        ),
      );
    }
  }

  Future<void> _run(
    Emitter<AppVersionsState> emit,
    Future<void> Function() action,
  ) async {
    try {
      await action();
    } on ApiException catch (error) {
      emit(state.copyWith(notice: error.message));
    }
    await _load(emit);
  }
}
