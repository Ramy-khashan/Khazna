part of 'settings_bloc.dart';

sealed class SettingsEvent extends Equatable {
  const SettingsEvent();
  @override
  List<Object?> get props => [];
}

final class SettingsStarted extends SettingsEvent {
  const SettingsStarted();
}

final class SettingsRefreshed extends SettingsEvent {
  const SettingsRefreshed();
}

final class SettingsNameChanged extends SettingsEvent {
  const SettingsNameChanged(this.name);
  final String name;
  @override
  List<Object?> get props => [name];
}

final class SettingsCurrencyChanged extends SettingsEvent {
  const SettingsCurrencyChanged(this.currency);
  final String currency;
  @override
  List<Object?> get props => [currency];
}

final class SettingsSalaryToggled extends SettingsEvent {
  const SettingsSalaryToggled(this.enabled);
  final bool enabled;
  @override
  List<Object?> get props => [enabled];
}

final class SettingsSalaryChanged extends SettingsEvent {
  const SettingsSalaryChanged(this.salary);
  final double salary;
  @override
  List<Object?> get props => [salary];
}

final class SettingsPasswordChanged extends SettingsEvent {
  const SettingsPasswordChanged(this.password);
  final String password;
  @override
  List<Object?> get props => [password];
}

final class SettingsSignedOut extends SettingsEvent {
  const SettingsSignedOut({this.everywhere = false});
  final bool everywhere;
  @override
  List<Object?> get props => [everywhere];
}

final class SettingsAccountDeleted extends SettingsEvent {
  const SettingsAccountDeleted();
}

final class SettingsNoticeConsumed extends SettingsEvent {
  const SettingsNoticeConsumed();
}
