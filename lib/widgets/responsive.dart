import 'package:flutter/material.dart';

/// Layout helpers that keep the interface comfortable on phones, foldables
/// and tablets without hard-coding a single device width.
class AppLayout {
  AppLayout._();

  static const double maxContentWidth = 640;

  static double horizontalPadding(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= 900) {
      return 32;
    }
    if (width >= 600) {
      return 28;
    }
    return 20;
  }

  static bool isCompact(BuildContext context) =>
      MediaQuery.sizeOf(context).width < 360;
}

/// Centres content and caps its width on large screens.
class ResponsiveCenter extends StatelessWidget {
  const ResponsiveCenter({
    super.key,
    required this.child,
    this.padding,
    this.maxWidth = AppLayout.maxContentWidth,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(
          padding:
              padding ??
              EdgeInsets.symmetric(
                horizontal: AppLayout.horizontalPadding(context),
              ),
          child: child,
        ),
      ),
    );
  }
}
