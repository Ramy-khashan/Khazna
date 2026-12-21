part of 'sign_up_bloc.dart';

sealed class SignUpEvent extends Equatable {
  const SignUpEvent();
  @override
  List<Object?> get props => [];
}

final class SignUpObscureToggled extends SignUpEvent {
  const SignUpObscureToggled();
}

final class SignUpObscureConfirmToggled extends SignUpEvent {
  const SignUpObscureConfirmToggled();
}

final class SignUpSubmitted extends SignUpEvent {
  const SignUpSubmitted(this.locale);

  final String locale;
  @override
  List<Object?> get props => [locale];
}

final class SignUpNoticeConsumed extends SignUpEvent {
  const SignUpNoticeConsumed();
}
