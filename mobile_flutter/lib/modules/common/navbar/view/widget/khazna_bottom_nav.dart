import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/funcations/translation.dart';
import '../../controller/navbar_bloc.dart';

/// Tabs shared by the bottom bar (portrait) and the side rail (landscape).
const navTabs = <(IconData, String)>[
  (Icons.home_rounded, AppStrings.navHome),
  (Icons.receipt_long, AppStrings.navExpenses),
  (Icons.savings, AppStrings.navSavings),
  (Icons.insights, AppStrings.navStats),
  (Icons.settings, AppStrings.navSettings),
];

class KhaznaBottomNav extends StatelessWidget {
  const KhaznaBottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    final index = context.select<NavbarBloc, int>((bloc) => bloc.state.index);
    return NavigationBar(
      selectedIndex: index,
      onDestinationSelected: (i) =>
          context.read<NavbarBloc>().add(NavbarTabSelected(i)),
      destinations: [
        for (final (icon, label) in navTabs)
          NavigationDestination(icon: Icon(icon), label: label.trans),
      ],
    );
  }
}
