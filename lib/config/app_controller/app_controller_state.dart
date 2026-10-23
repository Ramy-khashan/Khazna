part of 'app_controller_bloc.dart';

class AppControllerState extends Equatable {
  const AppControllerState({
    this.authStatus = AuthStatus.unauthenticated,
    this.userId = '',
    this.themeMode = ThemeMode.system,
    this.hideAmounts = false,
    this.appLock = true,
    this.updateRequired = false,
  });

  final AuthStatus authStatus;
  final String userId;
  final ThemeMode themeMode;
  final bool hideAmounts;
  final bool appLock;

  /// This build was disabled in `app_versions`, so the app shows the force update screen.
  final bool updateRequired;

  AppControllerState copyWith({
    AuthStatus? authStatus,
    String? userId,
    ThemeMode? themeMode,
    bool? hideAmounts,
    bool? appLock,
    bool? updateRequired,
  }) {
    return AppControllerState(
      authStatus: authStatus ?? this.authStatus,
      userId: userId ?? this.userId,
      themeMode: themeMode ?? this.themeMode,
      hideAmounts: hideAmounts ?? this.hideAmounts,
      appLock: appLock ?? this.appLock,
      updateRequired: updateRequired ?? this.updateRequired,
    );
  }

  @override
  List<Object?> get props => [
    authStatus,
    userId,
    themeMode,
    hideAmounts,
    appLock,
    updateRequired,
  ];
}
