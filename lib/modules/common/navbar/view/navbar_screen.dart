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

class NavbarScreen extends StatelessWidget {
  const NavbarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isTablet = context.useNavRail;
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
          body: isTablet
              ? Row(
                  children: [
                    const KhaznaNavRail(),
                    const VerticalDivider(width: 1),
                    Expanded(child: pages),
                  ],
                )
              : pages,
          bottomNavigationBar: isTablet ? null : const KhaznaBottomNav(),
        );
      },
    );
  }
}
