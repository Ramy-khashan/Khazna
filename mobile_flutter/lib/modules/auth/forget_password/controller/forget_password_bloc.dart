import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_enum.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/repository/api_exception.dart';
import '../../../../core/repository/auth_repository.dart';

part 'forget_password_event.dart';
part 'forget_password_state.dart';

class ForgetPasswordBloc
    extends Bloc<ForgetPasswordEvent, ForgetPasswordState> {
  ForgetPasswordBloc(this._auth) : super(const ForgetPasswordState()) {
    on<ForgetPasswordSubmitted>(_onSubmit);
    on<ForgetPasswordNoticeConsumed>(
      (event, emit) => emit(state.copyWith(notice: '')),
    );
  }

  final AuthRepository _auth;
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();

  Future<void> _onSubmit(
    ForgetPasswordSubmitted event,
    Emitter<ForgetPasswordState> emit,
  ) async {
    if (!formKey.currentState!.validate()) return;
    emit(state.copyWith(status: RequestStatus.loading));
    try {
      await _auth.sendResetLink(emailController.text.trim().toLowerCase());
    } on ApiException {
      // Same message either way: don't reveal whether the email exists.
    }
    emit(
      state.copyWith(
        status: RequestStatus.success,
        notice: AppStrings.resetLinkSent,
        goBack: true,
      ),
    );
  }

  @override
  Future<void> close() {
    emailController.dispose();
    return super.close();
  }
}
