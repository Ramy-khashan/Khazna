part of 'app_lock_bloc.dart';

sealed class AppLockEvent extends Equatable {
  const AppLockEvent();
  @override
  List<Object?> get props => [];
}

final class AppLockLifecycleChanged extends AppLockEvent {
  const AppLockLifecycleChanged(this.lifecycle);
  final AppLifecycleState lifecycle;
  @override
  List<Object?> get props => [lifecycle];
}

final class AppLockUnlockRequested extends AppLockEvent {
  const AppLockUnlockRequested();
}
