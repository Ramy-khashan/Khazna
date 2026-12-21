import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_enum.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/repository/api_exception.dart';
import '../../../../core/repository/auth_repository.dart';
import '../../../common/app_lock/controller/app_lock_bloc.dart';

part 'sign_in_event.dart';
part 'sign_in_state.dart';

class SignInBloc extends Bloc<SignInEvent, SignInState> {
  SignInBloc(this._auth) : super(const SignInState()) {
    on<SignInObscureToggled>(
      (event, emit) => emit(state.copyWith(obscure: !state.obscure)),
    );
    on<SignInSubmitted>(_onSubmit);
    on<SignInResendRequested>(_onResend);
    on<SignInNoticeConsumed>((event, emit) => emit(state.copyWith(notice: '')));
  }

  final AuthRepository _auth;
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  String get _email => emailController.text.trim().toLowerCase();

  Future<void> _onSubmit(
    SignInSubmitted event,
    Emitter<SignInState> emit,
  ) async {
    if (!formKey.currentState!.validate()) return;
    emit(state.copyWith(status: RequestStatus.loading, notice: ''));

    AppLockBloc.skipInitialLock = true;
    try {
      await _auth.signIn(email: _email, password: passwordController.text);

      emit(state.copyWith(status: RequestStatus.success));
    } on ApiException catch (error) {
      AppLockBloc.skipInitialLock = false;
      emit(
        state.copyWith(
          status: RequestStatus.failed,
          notice: error.message,
          noticeError: true,
          needsConfirmation: error.message == AppStrings.errEmailNotConfirmed,
        ),
      );
    } finally {
      passwordController.clear();
    }
  }

  Future<void> _onResend(
    SignInResendRequested event,
    Emitter<SignInState> emit,
  ) async {
    try {
      await _auth.resendConfirmation(_email);
      emit(
        state.copyWith(
          notice: AppStrings.confirmationSent,
          noticeError: false,
          needsConfirmation: false,
        ),
      );
    } on ApiException catch (error) {
      emit(state.copyWith(notice: error.message, noticeError: true));
    }
  }

  @override
  Future<void> close() {
    emailController.dispose();
    passwordController.dispose();
    return super.close();
  }
}
