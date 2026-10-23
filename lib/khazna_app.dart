import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khazna/core/funcations/responsive.dart';

import 'config/app_controller/app_controller_bloc.dart';
import 'config/router/app_router.dart';
import 'config/theme/app_theme.dart';
import 'core/constants/app_constant.dart';
import 'core/funcations/service_locator.dart';
import 'core/funcations/translation.dart';

class KhaznaApp extends StatelessWidget {
  const KhaznaApp({super.key});

  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();
  static final GlobalKey<ScaffoldMessengerState> messengerKey =
      GlobalKey<ScaffoldMessengerState>();

  @override
  Widget build(BuildContext context) {
    return ScreenUtilWrapper(
      child: BlocProvider.value(
        value: sl<AppControllerBloc>(),
        child: BlocBuilder<AppControllerBloc, AppControllerState>(
          buildWhen: (previous, current) =>
              previous.themeMode != current.themeMode,
          builder: (context, state) => MaterialApp.router(
            localizationsDelegates: localizationDelegates(context),
            supportedLocales: supportedLocales(context),
            locale: locale(context),
            title: AppConstants.appName,
            debugShowCheckedModeBanner: false,
            scaffoldMessengerKey: messengerKey,
            theme: appTheme(Brightness.light),
            darkTheme: appTheme(Brightness.dark),
            themeMode: state.themeMode,
            routerConfig: appRouter,
          ),
        ),
      ),
    );
  }
}
