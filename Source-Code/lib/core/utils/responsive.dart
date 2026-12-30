import 'package:flutter/material.dart';

import '../constants/app_constants.dart';

/// Responsive screen classification for Android phones, tablets, and Web.
enum ScreenSizeClass { compact, medium, expanded }

abstract final class Responsive {
  static ScreenSizeClass of(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= AppConstants.expandedBreakpoint) {
      return ScreenSizeClass.expanded;
    }
    if (width >= AppConstants.compactBreakpoint) {
      return ScreenSizeClass.medium;
    }
    return ScreenSizeClass.compact;
  }

  static bool isCompact(BuildContext context) =>
      of(context) == ScreenSizeClass.compact;

  static double horizontalPadding(BuildContext context) {
    return switch (of(context)) {
      ScreenSizeClass.compact => AppConstants.spaceMd,
      ScreenSizeClass.medium => AppConstants.spaceLg,
      ScreenSizeClass.expanded => AppConstants.spaceXl,
    };
  }
}

/// Constrains page content on wide web viewports while staying fluid on mobile.
class CenteredContent extends StatelessWidget {
  const CenteredContent({
    super.key,
    required this.child,
    this.maxWidth = AppConstants.maxContentWidth,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}
