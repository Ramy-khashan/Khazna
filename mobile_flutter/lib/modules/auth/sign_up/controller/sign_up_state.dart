part of 'sign_up_bloc.dart';

class SignUpState extends Equatable {
  const SignUpState({
    this.obscure = true,
    this.confirmObscure = true,
    this.goBack = false,
    this.notice = '',
    this.noticeError = false,
    this.status = RequestStatus.init,
  });

  final bool obscure;
  final bool confirmObscure;

  final bool goBack;
  final String notice;
  final bool noticeError;
  final RequestStatus status;

  SignUpState copyWith({
    bool? obscure,
    bool? confirmObscure,
    bool? goBack,
    String? notice,
    bool? noticeError,
    RequestStatus? status,
  }) {
    return SignUpState(
      obscure: obscure ?? this.obscure,
      confirmObscure: confirmObscure ?? this.confirmObscure,
      goBack: goBack ?? this.goBack,
      notice: notice ?? this.notice,
      noticeError: noticeError ?? this.noticeError,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [
    obscure,
    confirmObscure,
    goBack,
    notice,
    noticeError,
    status,
  ];
}
