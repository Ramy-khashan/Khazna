import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/components/glass.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/funcations/responsive.dart';
import '../../../../../core/funcations/translation.dart';
import '../../controller/navbar_bloc.dart';
import 'nav_tabs.dart';

/// Side navigation for tablets and landscape phones: a floating glass column on iOS,
/// a frosted edge rail on Android.
class KhaznaNavRail extends StatelessWidget {
  const KhaznaNavRail({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final index = context.select<NavbarBloc, int>((b) => b.state.index);
    final compact = context.isCompactHeight;

    final rail = NavigationRail(
      backgroundColor: Colors.transparent,
      selectedIndex: index,
      minWidth: compact ? 72 : 88,
      groupAlignment: compact ? 0 : -.7,
      indicatorColor: p.indicator,
      labelType: compact
          ? NavigationRailLabelType.none
          : NavigationRailLabelType.all,
      selectedLabelTextStyle: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: p.text,
      ),
      unselectedLabelTextStyle: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: p.muted,
      ),
      leading: compact
          ? null
          : Padding(
              padding: const EdgeInsets.only(top: 8, bottom: 16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  'assets/branding/icon.png',
                  width: 40,
                  height: 40,
                ),
              ),
            ),
      onDestinationSelected: (i) {
        HapticFeedback.selectionClick();
        context.read<NavbarBloc>().add(NavbarTabSelected(i));
      },
      destinations: [
        for (final (icon, fill, label) in navTabs)
          NavigationRailDestination(
            icon: Icon(icon, color: p.muted),
            selectedIcon: Icon(fill, color: p.accent),
            label: Text(label.trans),
          ),
      ],
    );

    // Scrollable so the rail never overflows on short landscape phones.
    final scrollable = LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: IntrinsicHeight(child: rail),
        ),
      ),
    );

    return isCupertino(context)
        ? SafeArea(
            right: false,
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(12, 12, 0, 12),
              child: Glass(
                borderRadius: BorderRadius.circular(30),
                shadow: true,
                child: scrollable,
              ),
            ),
          )
        : Glass(
            border: false,
            child: DecoratedBox(
              decoration: BoxDecoration(
                border: BorderDirectional(
                  end: BorderSide(
                    color: p.border.withValues(alpha: .7),
                    width: .6,
                  ),
                ),
              ),
              child: SafeArea(right: false, child: scrollable),
            ),
          );
  }
}
