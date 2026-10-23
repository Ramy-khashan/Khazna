part of 'forget_password_bloc.dart';

class ForgetPasswordState extends Equatable {
  const ForgetPasswordState({
    this.goBack = false,
    this.notice = '',
    this.status = RequestStatus.init,
  });

  final bool goBack;
  final String notice;
  final RequestStatus status;

  ForgetPasswordState copyWith({
    bool? goBack,
    String? notice,
    RequestStatus? status,
  }) {
    return ForgetPasswordState(
      goBack: goBack ?? this.goBack,
      notice: notice ?? this.notice,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [goBack, notice, status];
}
