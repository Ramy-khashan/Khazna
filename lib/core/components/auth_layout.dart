import 'package:flutter/material.dart';

import '../funcations/responsive.dart';
import 'auth_header.dart';
import 'is_scrollable_widget.dart';
import 'responsive_row_column.dart';

/// Shared auth layout: header above the form in portrait,
/// header and form side by side (each scrolling) in landscape.
class AuthLayout extends StatelessWidget {
  const AuthLayout({
    super.key,
    this.formKey,
    required this.children,
    this.header = const AuthHeader(),
  });

  final GlobalKey<FormState>? formKey;
  final Widget header;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final bool isTablet = context.isLandscape;
    return SafeArea(
      child: Form(
        key: formKey,
        child: Center(
          child: IsScrollableWidget(
            isScroll: !isTablet,
            child: AutofillGroup(
              child: ResponsiveRowColumn(
                isTablet: isTablet,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    flex: isTablet ? 1 : 0,
                    child: Center(child: header),
                  ),
                  Expanded(
                    flex: isTablet ? 1 : 0,
                    child: Center(
                      child: IsScrollableWidget(
                        isScroll: isTablet,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: children,
                        ),
                      ),
                    ),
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
