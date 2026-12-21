part of 'app_versions_bloc.dart';

class AppVersionsState extends Equatable {
  const AppVersionsState({
    this.versions = const [],
    this.status = RequestStatus.init,
    this.notice = '',
  });

  final List<AppVersion> versions;
  final RequestStatus status;
  final String notice;

  List<AppVersion> of(String platform) =>
      versions.where((v) => v.platform == platform).toList();

  AppVersionsState copyWith({
    List<AppVersion>? versions,
    RequestStatus? status,
    String? notice,
  }) {
    return AppVersionsState(
      versions: versions ?? this.versions,
      status: status ?? this.status,
      notice: notice ?? this.notice,
    );
  }

  @override
  List<Object?> get props => [versions, status, notice];
}
