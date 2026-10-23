part of 'app_versions_bloc.dart';

sealed class AppVersionsEvent extends Equatable {
  const AppVersionsEvent();
  @override
  List<Object?> get props => [];
}

final class AppVersionsStarted extends AppVersionsEvent {
  const AppVersionsStarted();
}

final class AppVersionAdded extends AppVersionsEvent {
  const AppVersionAdded({
    required this.platform,
    required this.version,
    this.note,
  });
  final String platform;
  final int version;
  final String? note;
  @override
  List<Object?> get props => [platform, version, note];
}

final class AppVersionToggled extends AppVersionsEvent {
  const AppVersionToggled(this.version, this.enabled);
  final AppVersion version;
  final bool enabled;
  @override
  List<Object?> get props => [version, enabled];
}

final class AppVersionDeleted extends AppVersionsEvent {
  const AppVersionDeleted(this.version);
  final AppVersion version;
  @override
  List<Object?> get props => [version];
}

final class AppVersionsNoticeConsumed extends AppVersionsEvent {
  const AppVersionsNoticeConsumed();
}
