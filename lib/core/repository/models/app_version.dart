import 'package:equatable/equatable.dart';

class AppVersion extends Equatable {
  const AppVersion({
    required this.platform,
    required this.version,
    required this.enabled,
    required this.note,
  });

  final String platform;
  final int version;
  final bool enabled;
  final String? note;

  factory AppVersion.fromMap(Map<String, dynamic> m) => AppVersion(
    platform: m['platform'] as String,
    version: m['version'] as int,
    enabled: m['enabled'] as bool,
    note: m['note'] as String?,
  );

  @override
  List<Object?> get props => [platform, version, enabled, note];
}
