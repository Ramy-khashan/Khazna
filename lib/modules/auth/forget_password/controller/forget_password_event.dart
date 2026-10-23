part of 'forget_password_bloc.dart';

sealed class ForgetPasswordEvent extends Equatable {
  const ForgetPasswordEvent();
  @override
  List<Object?> get props => [];
}

final class ForgetPasswordSubmitted extends ForgetPasswordEvent {
  const ForgetPasswordSubmitted();
}

final class ForgetPasswordNoticeConsumed extends ForgetPasswordEvent {
  const ForgetPasswordNoticeConsumed();
}
