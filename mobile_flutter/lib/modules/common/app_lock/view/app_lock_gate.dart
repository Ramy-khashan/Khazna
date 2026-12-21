import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/app_controller/app_controller_bloc.dart';
import '../controller/app_lock_bloc.dart';
import 'widget/lock_view.dart';
import 'widget/privacy_cover.dart';

class AppLockGate extends StatefulWidget {
  const AppLockGate({super.key, required this.child});
  final Widget child;

  @override
  State<AppLockGate> createState() => _AppLockGateState();
}

class _AppLockGateState extends State<AppLockGate> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    if (context.read<AppLockBloc>().state.locked) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => context.read<AppLockBloc>().add(const AppLockUnlockRequested()),
      );
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) =>
      context.read<AppLockBloc>().add(AppLockLifecycleChanged(state));

  @override
  Widget build(BuildContext context) {
    final lockEnabled = context.select<AppControllerBloc, bool>(
      (bloc) => bloc.state.appLock,
    );
    return BlocBuilder<AppLockBloc, AppLockState>(
      builder: (context, state) {
        final showLock = lockEnabled && state.locked;
        return Stack(
          children: [
            if (!showLock) widget.child,
            if (showLock) LockView(error: state.error),
            if (state.covered && !showLock) const PrivacyCover(),
          ],
        );
      },
    );
  }
}
