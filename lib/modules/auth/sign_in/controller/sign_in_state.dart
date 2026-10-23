part of 'sign_in_bloc.dart';

class SignInState extends Equatable {
  const SignInState({
    this.obscure = true,
    this.needsConfirmation = false,
    this.notice = '',
    this.noticeError = false,
    this.status = RequestStatus.init,
  });

  final bool obscure;

  final bool needsConfirmation;
  final String notice;
  final bool noticeError;
  final RequestStatus status;

  SignInState copyWith({
    bool? obscure,
    bool? needsConfirmation,
    String? notice,
    bool? noticeError,
    RequestStatus? status,
  }) {
    return SignInState(
      obscure: obscure ?? this.obscure,
      needsConfirmation: needsConfirmation ?? this.needsConfirmation,
      notice: notice ?? this.notice,
      noticeError: noticeError ?? this.noticeError,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [
    obscure,
    needsConfirmation,
    notice,
    noticeError,
    status,
  ];
}
