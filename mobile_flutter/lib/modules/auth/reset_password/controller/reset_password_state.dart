part of 'reset_password_bloc.dart';

class ResetPasswordState extends Equatable {
  const ResetPasswordState({
    this.notice = '',
    this.noticeError = false,
    this.status = RequestStatus.init,
  });

  final String notice;
  final bool noticeError;
  final RequestStatus status;

  ResetPasswordState copyWith({
    String? notice,
    bool? noticeError,
    RequestStatus? status,
  }) {
    return ResetPasswordState(
      notice: notice ?? this.notice,
      noticeError: noticeError ?? this.noticeError,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [notice, noticeError, status];
}
