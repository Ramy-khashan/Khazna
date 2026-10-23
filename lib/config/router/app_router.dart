import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_enum.dart';
import '../../core/funcations/service_locator.dart';
import '../../khazna_app.dart';
import '../../modules/auth/forget_password/controller/forget_password_bloc.dart';
import '../../modules/auth/forget_password/view/forget_password_screen.dart';
import '../../modules/auth/reset_password/controller/reset_password_bloc.dart';
import '../../modules/auth/reset_password/view/reset_password_screen.dart';
import '../../modules/auth/sign_in/controller/sign_in_bloc.dart';
import '../../modules/auth/sign_in/view/sign_in_screen.dart';
import '../../modules/auth/sign_up/controller/sign_up_bloc.dart';
import '../../modules/auth/sign_up/view/sign_up_screen.dart';
import '../../modules/common/app_lock/controller/app_lock_bloc.dart';
import '../../modules/common/app_lock/view/app_lock_gate.dart';
import '../../modules/common/force_update/view/force_update_screen.dart';
import '../../modules/common/navbar/controller/navbar_bloc.dart';
import '../../modules/common/navbar/view/navbar_screen.dart';
import '../../modules/pages/app_versions/controller/app_versions_bloc.dart';
import '../../modules/pages/app_versions/view/app_versions_screen.dart';
import '../../modules/pages/categories/controller/categories_bloc.dart';
import '../../modules/pages/dashboard/controller/dashboard_bloc.dart';
import '../../modules/pages/expenses/controller/expenses_bloc.dart';
import '../../modules/pages/goal_details/controller/goal_details_bloc.dart';
import '../../modules/pages/goal_details/view/goal_details_screen.dart';
import '../../modules/pages/receipt/controller/receipt_bloc.dart';
import '../../modules/pages/receipt/view/receipt_screen.dart';
import '../../modules/pages/savings/controller/savings_bloc.dart';
import '../../modules/pages/settings/controller/settings_bloc.dart';
import '../../modules/pages/stats/controller/stats_bloc.dart';
import '../app_controller/app_controller_bloc.dart';
import 'app_router_key.dart';

final GoRouter appRouter = GoRouter(
  navigatorKey: KhaznaApp.navigatorKey,
  initialLocation: AppRouterKeys.mainLayout,
  refreshListenable: _AuthRefresh(sl<AppControllerBloc>().stream),
  redirect: _redirect,
  routes: <RouteBase>[
    getRouteInstance(
      AppRouterKeys.login,
      (state) => BlocProvider(
        create: (_) => SignInBloc(sl()),
        child: const SignInScreen(),
      ),
    ),
    getRouteInstance(
      AppRouterKeys.register,
      (state) => BlocProvider(
        create: (_) => SignUpBloc(sl()),
        child: const SignUpScreen(),
      ),
    ),
    getRouteInstance(
      AppRouterKeys.forgetPassword,
      (state) => BlocProvider(
        create: (_) => ForgetPasswordBloc(sl()),
        child: const ForgetPasswordScreen(),
      ),
    ),
    getRouteInstance(
      AppRouterKeys.forceUpdate,
      (state) => const ForceUpdateScreen(),
    ),
    getRouteInstance(
      AppRouterKeys.resetPassword,
      (state) => BlocProvider(
        create: (_) => ResetPasswordBloc(sl(), sl()),
        child: const ResetPasswordScreen(),
      ),
    ),

    ShellRoute(
      builder: (context, state, child) => KeyedSubtree(
        key: ValueKey(context.read<AppControllerBloc>().state.userId),
        child: MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => AppLockBloc(sl())),
            BlocProvider(create: (_) => NavbarBloc()),
            BlocProvider(
              create: (_) =>
                  SettingsBloc(sl(), sl(), sl(), sl())
                    ..add(const SettingsStarted()),
            ),
            BlocProvider(
              create: (_) =>
                  CategoriesBloc(sl(), sl())..add(const CategoriesStarted()),
            ),
            BlocProvider(
              create: (_) =>
                  DashboardBloc(sl(), sl(), sl())
                    ..add(const DashboardStarted()),
            ),
            BlocProvider(
              create: (_) =>
                  ExpensesBloc(sl(), sl())..add(const ExpensesStarted()),
            ),
            BlocProvider(
              create: (_) =>
                  SavingsBloc(sl(), sl())..add(const SavingsStarted()),
            ),
            BlocProvider(
              create: (_) =>
                  StatsBloc(sl(), sl(), sl())..add(const StatsStarted()),
            ),
          ],
          child: AppLockGate(child: child),
        ),
      ),
      routes: [
        getRouteInstance(
          AppRouterKeys.mainLayout,
          (state) => const NavbarScreen(),
        ),
        getRouteInstance(
          AppRouterKeys.goalDetails,
          (state) => BlocProvider(
            create: (_) => GoalDetailsBloc(
              state.uri.queryParameters['id'] ?? '',
              sl(),
              sl(),
            )..add(const GoalDetailsStarted()),
            child: const GoalDetailsScreen(),
          ),
        ),
        getRouteInstance(
          AppRouterKeys.appVersions,
          (state) => BlocProvider(
            create: (_) =>
                AppVersionsBloc(sl())..add(const AppVersionsStarted()),
            child: const AppVersionsScreen(),
          ),
        ),
        getRouteInstance(
          AppRouterKeys.receipt,
          (state) => BlocProvider(
            create: (_) =>
                ReceiptBloc(state.uri.queryParameters['path'] ?? '', sl())
                  ..add(const ReceiptStarted()),
            child: const ReceiptScreen(),
          ),
        ),
      ],
    ),
  ],
);

String? _redirect(BuildContext context, GoRouterState state) {
  final location = state.matchedLocation;
  final isGuestRoute = AppRouterKeys.guestRoutes.contains(location);
  final app = sl<AppControllerBloc>().state;
  if (app.updateRequired) {
    return location == AppRouterKeys.forceUpdate
        ? null
        : AppRouterKeys.forceUpdate;
  }
  final leavingUpdate = location == AppRouterKeys.forceUpdate;
  switch (app.authStatus) {
    case AuthStatus.unauthenticated:
      return isGuestRoute ? null : AppRouterKeys.login;
    case AuthStatus.passwordRecovery:
      return location == AppRouterKeys.resetPassword
          ? null
          : AppRouterKeys.resetPassword;
    case AuthStatus.authenticated:
      return isGuestRoute ||
              leavingUpdate ||
              location == AppRouterKeys.resetPassword
          ? AppRouterKeys.mainLayout
          : null;
  }
}

GoRoute getRouteInstance(
  String path,
  Widget Function(GoRouterState state) screen,
) => GoRoute(
  path: path.contains('/') ? path : '/$path',
  name: path,
  builder: (BuildContext context, GoRouterState state) => screen(state),
);

class _AuthRefresh extends ChangeNotifier {
  _AuthRefresh(Stream<AppControllerState> stream) {
    _sub = stream
        .map((s) => (s.authStatus, s.userId, s.updateRequired))
        .distinct()
        .listen((_) => notifyListeners());
  }

  late final StreamSubscription<(AuthStatus, String, bool)> _sub;

  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }
}
