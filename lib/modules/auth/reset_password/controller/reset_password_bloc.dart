import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/app_controller/app_controller_bloc.dart';
import '../../../../core/constants/app_enum.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/repository/api_exception.dart';
import '../../../../core/repository/auth_repository.dart';

part 'reset_password_event.dart';
part 'reset_password_state.dart';

class ResetPasswordBloc extends Bloc<ResetPasswordEvent, ResetPasswordState> {
  ResetPasswordBloc(this._auth, this._app) : super(const ResetPasswordState()) {
    on<ResetPasswordSubmitted>(_onSubmit);
    on<ResetPasswordCancelled>((event, emit) => _auth.signOut());
    on<ResetPasswordNoticeConsumed>(
      (event, emit) => emit(state.copyWith(notice: '')),
    );
  }

  final AuthRepository _auth;
  final AppControllerBloc _app;
  final formKey = GlobalKey<FormState>();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  Future<void> _onSubmit(
    ResetPasswordSubmitted event,
    Emitter<ResetPasswordState> emit,
  ) async {
    if (!formKey.currentState!.validate()) return;
    emit(state.copyWith(status: RequestStatus.loading, notice: ''));
    try {
      await _auth.updatePassword(passwordController.text);
      emit(
        state.copyWith(
          status: RequestStatus.success,
          notice: AppStrings.passwordUpdated,
          noticeError: false,
        ),
      );

      _app.add(const AppPasswordRecoveryFinished());
    } on ApiException catch (error) {
      emit(
        state.copyWith(
          status: RequestStatus.failed,
          notice: error.message,
          noticeError: true,
        ),
      );
    }
  }

  @override
  Future<void> close() {
    passwordController.dispose();
    confirmController.dispose();
    return super.close();
  }
}
