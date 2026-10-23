import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_enum.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/repository/api_exception.dart';
import '../../../../core/repository/auth_repository.dart';
import '../../../../core/repository/data_sync.dart';
import '../../../../core/repository/models/finance_models.dart';
import '../../../../core/repository/profile_repository.dart';
import '../../../../core/repository/version_repository.dart';

part 'settings_event.dart';
part 'settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  SettingsBloc(this._profile, this._auth, this._sync, this._versions)
    : super(SettingsState(email: _auth.email)) {
    on<SettingsStarted>(_onStarted);
    on<SettingsRefreshed>((event, emit) => _load(emit));
    on<SettingsNameChanged>(
      (event, emit) =>
          _run(emit, () => _profile.updateProfile(displayName: event.name)),
    );
    on<SettingsCurrencyChanged>(
      (event, emit) =>
          _run(emit, () => _profile.updateProfile(currency: event.currency)),
    );
    on<SettingsSalaryToggled>(
      (event, emit) => _run(
        emit,
        () => event.enabled
            ? _profile.updateProfile(salaryEnabled: true)
            : _profile.updateProfile(salaryEnabled: false, clearSalary: true),
      ),
    );
    on<SettingsSalaryChanged>(
      (event, emit) =>
          _run(emit, () => _profile.updateProfile(monthlySalary: event.salary)),
    );
    on<SettingsPasswordChanged>(
      (event, emit) => _run(
        emit,
        () => _auth.updatePassword(event.password),
        success: AppStrings.passwordUpdated,
      ),
    );
    on<SettingsSignedOut>(
      (event, emit) =>
          _run(emit, () => _auth.signOut(everywhere: event.everywhere)),
    );
    on<SettingsAccountDeleted>(
      (event, emit) => _run(emit, _auth.deleteAccount),
    );
    on<SettingsNoticeConsumed>(
      (event, emit) => emit(state.copyWith(notice: '')),
    );
  }

  final ProfileRepository _profile;
  final AuthRepository _auth;
  final DataSync _sync;
  final VersionRepository _versions;
  StreamSubscription<DataKind>? _syncSub;

  Future<void> _onStarted(
    SettingsStarted event,
    Emitter<SettingsState> emit,
  ) async {
    _syncSub = _sync.stream
        .where((kind) => kind == DataKind.profile)
        .listen((_) => add(const SettingsRefreshed()));
    await _load(emit);
    emit(state.copyWith(isAdmin: await _versions.isAdmin()));
  }

  Future<void> _load(Emitter<SettingsState> emit) async {
    if (state.profile == null) {
      emit(state.copyWith(status: RequestStatus.loading));
    }
    try {
      final profile = await _profile.profile();
      emit(state.copyWith(profile: profile, status: RequestStatus.success));
    } on ApiException catch (error) {
      emit(
        state.copyWith(
          status: state.profile == null ? RequestStatus.failed : null,
          notice: state.profile == null ? null : error.message,
          noticeError: true,
        ),
      );
    }
  }

  Future<void> _run(
    Emitter<SettingsState> emit,
    Future<void> Function() action, {
    String success = '',
  }) async {
    try {
      await action();
      if (success.isNotEmpty) {
        emit(state.copyWith(notice: success, noticeError: false));
      }
    } on ApiException catch (error) {
      emit(state.copyWith(notice: error.message, noticeError: true));
    }
  }

  @override
  Future<void> close() {
    _syncSub?.cancel();
    return super.close();
  }
}
