part of 'reset_password_bloc.dart';

sealed class ResetPasswordEvent extends Equatable {
  const ResetPasswordEvent();
  @override
  List<Object?> get props => [];
}

final class ResetPasswordSubmitted extends ResetPasswordEvent {
  const ResetPasswordSubmitted();
}

final class ResetPasswordCancelled extends ResetPasswordEvent {
  const ResetPasswordCancelled();
}

final class ResetPasswordNoticeConsumed extends ResetPasswordEvent {
  const ResetPasswordNoticeConsumed();
}
