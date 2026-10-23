part of 'settings_bloc.dart';

class SettingsState extends Equatable {
  const SettingsState({
    this.profile,
    this.email = '',
    this.notice = '',
    this.noticeError = false,
    this.status = RequestStatus.init,
    this.isAdmin = false,
  });

  final Profile? profile;
  final String email;
  final String notice;
  final bool noticeError;
  final RequestStatus status;

  /// Can manage app versions; checked on the server by `is_app_admin()`.
  final bool isAdmin;

  String get currency => profile?.currency ?? 'EGP';

  String get displayName => profile?.displayName?.trim() ?? '';

  double? get salary => profile?.effectiveSalary;

  SettingsState copyWith({
    Profile? profile,
    String? notice,
    bool? noticeError,
    RequestStatus? status,
    bool? isAdmin,
  }) {
    return SettingsState(
      profile: profile ?? this.profile,
      email: email,
      notice: notice ?? this.notice,
      noticeError: noticeError ?? this.noticeError,
      status: status ?? this.status,
      isAdmin: isAdmin ?? this.isAdmin,
    );
  }

  @override
  List<Object?> get props => [
    profile,
    email,
    notice,
    noticeError,
    status,
    isAdmin,
  ];
}
