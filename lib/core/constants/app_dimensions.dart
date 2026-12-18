import 'package:flutter/widgets.dart';

/// App spacing, padding, and dimensional constants tailored for
/// neurodiverse children (generous touch targets, chunked margins).
class AppDimensions {
  AppDimensions._();

  // Spacing
  static const double spaceXs = 6.0;
  static const double spaceSm = 12.0;
  static const double spaceMd = 20.0;
  static const double spaceLg = 28.0;
  static const double spaceXl = 40.0;

  static const double gutter = 16.0;
  static const double gutterMd = 24.0;
  static const double margin = 16.0;
  static const double marginMd = 32.0;

  // Corner Radii
  static const double radiusSm = 8.0;
  static const double radiusDefault = 16.0;
  static const double radiusMd = 24.0;
  static const double radiusLg = 32.0;
  static const double radiusXl = 48.0;
  static const double radiusFull = 9999.0;

  // Border Radii
  static final BorderRadius borderSm = BorderRadius.circular(radiusSm);
  static final BorderRadius borderDefault = BorderRadius.circular(radiusDefault);
  static final BorderRadius borderMd = BorderRadius.circular(radiusMd);
  static final BorderRadius borderLg = BorderRadius.circular(radiusLg);
  static final BorderRadius borderXl = BorderRadius.circular(radiusXl);
  static final BorderRadius borderFull = BorderRadius.circular(radiusFull);

  // Minimum touch target size for pediatric motor skill accessibility
  static const double minTouchTarget = 48.0;
  static const double chunkyButtonHeight = 56.0;
  static const double navBarHeight = 64.0;
}

