import 'package:flutter/material.dart';

import '../funcations/responsive.dart';

class IsScrollableWidget extends StatelessWidget {
  const IsScrollableWidget({
    super.key,
    required this.isScroll,
    required this.child,
    this.padding,
    this.physics,
  });
  final bool isScroll;
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final ScrollPhysics? physics;
  @override
  Widget build(BuildContext context) {
    return isScroll
        ? SingleChildScrollView(
            padding: padding ?? EdgeInsets.all(14.width),
            physics: physics,
            child: child,
          )
        : child;
  }
}
