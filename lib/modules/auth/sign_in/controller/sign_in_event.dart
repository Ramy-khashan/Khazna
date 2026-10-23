part of 'sign_in_bloc.dart';

sealed class SignInEvent extends Equatable {
  const SignInEvent();
  @override
  List<Object?> get props => [];
}

final class SignInObscureToggled extends SignInEvent {
  const SignInObscureToggled();
}

final class SignInSubmitted extends SignInEvent {
  const SignInSubmitted();
}

final class SignInResendRequested extends SignInEvent {
  const SignInResendRequested();
}

final class SignInNoticeConsumed extends SignInEvent {
  const SignInNoticeConsumed();
}
