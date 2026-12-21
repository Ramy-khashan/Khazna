import 'package:flutter/material.dart';

import '../funcations/responsive.dart';
import 'is_scrollable_widget.dart';
import 'responsive_row_column.dart';

/// Same idea as the auth screens: one scrolling column in portrait,
/// two independently scrolling panes side by side in landscape.
class ResponsiveSplitView extends StatelessWidget {
  const ResponsiveSplitView({
    super.key,
    required this.start,
    required this.end,
    this.startFlex = 1,
    this.endFlex = 1,
    this.padding = const EdgeInsets.fromLTRB(16, 8, 16, 96),
    this.gap = 16,
    this.physics,
  });

  final List<Widget> start;
  final List<Widget> end;
  final int startFlex;
  final int endFlex;
  final EdgeInsetsGeometry padding;

  /// Vertical space between [start] and [end] in portrait.
  final double gap;
  final ScrollPhysics? physics;

  @override
  Widget build(BuildContext context) {
    final bool isTablet = context.isLandscape;
    // Keep the last item clear of the floating glass tab bar / home indicator.
    final resolved = this.padding.resolve(Directionality.of(context));
    final padding = resolved.copyWith(
      bottom: resolved.bottom + MediaQuery.paddingOf(context).bottom,
    );
    return IsScrollableWidget(
      isScroll: !isTablet,
      padding: padding,
      physics: physics,
      child: ResponsiveRowColumn(
        isTablet: isTablet,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Expanded(
            flex: isTablet ? startFlex : 0,
            child: IsScrollableWidget(
              isScroll: isTablet,
              padding: padding,
              physics: physics,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: start,
              ),
            ),
          ),
          if (!isTablet) SizedBox(height: gap),
          Expanded(
            flex: isTablet ? endFlex : 0,
            child: IsScrollableWidget(
              isScroll: isTablet,
              padding: padding,
              physics: physics,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: end,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
