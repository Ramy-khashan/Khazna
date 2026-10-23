part of 'app_controller_bloc.dart';

sealed class AppControllerEvent extends Equatable {
  const AppControllerEvent();

  @override
  List<Object?> get props => [];
}

final class AppStarted extends AppControllerEvent {
  const AppStarted();
}

final class AppAuthChanged extends AppControllerEvent {
  const AppAuthChanged(this.event, this.userId);
  final AuthChangeEvent event;
  final String userId;
  @override
  List<Object?> get props => [event, userId];
}

final class AppThemeModeChanged extends AppControllerEvent {
  const AppThemeModeChanged(this.mode);
  final ThemeMode mode;
  @override
  List<Object?> get props => [mode];
}

final class AppHideAmountsChanged extends AppControllerEvent {
  const AppHideAmountsChanged(this.value);
  final bool value;
  @override
  List<Object?> get props => [value];
}

final class AppLockChanged extends AppControllerEvent {
  const AppLockChanged(this.value);
  final bool value;
  @override
  List<Object?> get props => [value];
}

final class AppPasswordRecoveryFinished extends AppControllerEvent {
  const AppPasswordRecoveryFinished();
}

final class AppVersionChecked extends AppControllerEvent {
  const AppVersionChecked();
}
