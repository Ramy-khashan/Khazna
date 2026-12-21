import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_enum.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/repository/api_exception.dart';
import '../../../../core/repository/auth_repository.dart';
import '../../../common/app_lock/controller/app_lock_bloc.dart';

part 'sign_up_event.dart';
part 'sign_up_state.dart';

class SignUpBloc extends Bloc<SignUpEvent, SignUpState> {
  SignUpBloc(this._auth) : super(const SignUpState()) {
    on<SignUpObscureToggled>(
      (event, emit) => emit(state.copyWith(obscure: !state.obscure)),
    );
    on<SignUpObscureConfirmToggled>(
      (event, emit) =>
          emit(state.copyWith(confirmObscure: !state.confirmObscure)),
    );
    on<SignUpSubmitted>(_onSubmit);
    on<SignUpNoticeConsumed>((event, emit) => emit(state.copyWith(notice: '')));
  }

  final AuthRepository _auth;
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  Future<void> _onSubmit(
    SignUpSubmitted event,
    Emitter<SignUpState> emit,
  ) async {
    if (!formKey.currentState!.validate()) return;
    emit(state.copyWith(status: RequestStatus.loading, notice: ''));
    AppLockBloc.skipInitialLock = true;
    try {
      final mustConfirm = await _auth.signUp(
        fullName: nameController.text.trim(),
        email: emailController.text.trim().toLowerCase(),
        password: passwordController.text,
        locale: event.locale,
      );
      if (mustConfirm) AppLockBloc.skipInitialLock = false;

      emit(
        state.copyWith(
          status: RequestStatus.success,
          notice: mustConfirm ? AppStrings.confirmationSent : '',
          noticeError: false,
          goBack: mustConfirm,
        ),
      );
    } on ApiException catch (error) {
      AppLockBloc.skipInitialLock = false;
      emit(
        state.copyWith(
          status: RequestStatus.failed,
          notice: error.message,
          noticeError: true,
        ),
      );
    } finally {
      passwordController.clear();
      confirmController.clear();
    }
  }

  @override
  Future<void> close() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    return super.close();
  }
}
