import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/funcations/translation.dart';
import '../../controller/navbar_bloc.dart';
import 'khazna_bottom_nav.dart';

class KhaznaNavRail extends StatelessWidget {
  const KhaznaNavRail({super.key});

  @override
  Widget build(BuildContext context) {
    final index = context.select<NavbarBloc, int>((bloc) => bloc.state.index);
    // Scrollable so the rail never overflows on short landscape phones.
    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: IntrinsicHeight(
              child: NavigationRail(
                selectedIndex: index,
                labelType: NavigationRailLabelType.all,
                groupAlignment: 0,
                onDestinationSelected: (i) =>
                    context.read<NavbarBloc>().add(NavbarTabSelected(i)),
                destinations: [
                  for (final (icon, label) in navTabs)
                    NavigationRailDestination(
                      icon: Icon(icon),
                      label: Text(label.trans),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
