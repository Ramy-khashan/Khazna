import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/funcations/responsive.dart';
import '../../../pages/dashboard/view/dashboard_screen.dart';
import '../../../pages/expenses/view/expenses_screen.dart';
import '../../../pages/savings/view/savings_screen.dart';
import '../../../pages/settings/view/settings_screen.dart';
import '../../../pages/stats/view/stats_screen.dart';
import '../controller/navbar_bloc.dart';
import 'widget/khazna_bottom_nav.dart';
import 'widget/khazna_nav_rail.dart';

/// Five tabs: a glass bottom bar on phones in portrait, a side rail on tablets
/// and in landscape. Content scrolls under the glass so the blur shows through.
class NavbarScreen extends StatelessWidget {
  const NavbarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bool rail = context.useNavRail;
    return BlocBuilder<NavbarBloc, NavbarState>(
      builder: (context, state) {
        final pages = IndexedStack(
          index: state.index,
          children: const [
            DashboardScreen(),
            ExpensesScreen(),
            SavingsScreen(),
            StatsScreen(),
            SettingsScreen(),
          ],
        );
        return Scaffold(
          extendBody: true,
          body: rail
              ? Row(
                  children: [
                    const KhaznaNavRail(),
                    Expanded(child: pages),
                  ],
                )
              // extendBody reports the bar's height as bottom padding; mirror it
              // into viewPadding so each tab's FAB also sits above the bar.
              : Builder(
                  builder: (context) {
                    final mq = MediaQuery.of(context);
                    return MediaQuery(
                      data: mq.copyWith(
                        viewPadding: mq.viewPadding.copyWith(
                          bottom: mq.padding.bottom,
                        ),
                      ),
                      child: pages,
                    );
                  },
                ),
          bottomNavigationBar: rail ? null : const KhaznaBottomNav(),
        );
      },
    );
  }
}
