part of 'app_lock_bloc.dart';

class AppLockState extends Equatable {
  const AppLockState({
    this.locked = false,
    this.covered = false,
    this.authenticating = false,
    this.error = '',
  });

  final bool locked;

  final bool covered;
  final bool authenticating;

  final String error;

  AppLockState copyWith({
    bool? locked,
    bool? covered,
    bool? authenticating,
    String? error,
  }) {
    return AppLockState(
      locked: locked ?? this.locked,
      covered: covered ?? this.covered,
      authenticating: authenticating ?? this.authenticating,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [locked, covered, authenticating, error];
}
