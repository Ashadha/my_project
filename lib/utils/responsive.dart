import 'package:flutter/material.dart';

/// Layout helpers so padding and carousel widths scale across phones / tablets.
class Responsive {
  Responsive(this.context);

  final BuildContext context;

  double get width => MediaQuery.sizeOf(context).width;
  double get horizontalPadding => (width * 0.06).clamp(20.0, 32.0);

  /// Home featured card: ~85% of viewport width (Stitch: w-[85%]).
  double get featuredCardWidth => width * 0.85;

  static double bottomNavBottomInset(BuildContext context) {
    final pad = MediaQuery.paddingOf(context).bottom;
    return 24 + pad;
  }
}
