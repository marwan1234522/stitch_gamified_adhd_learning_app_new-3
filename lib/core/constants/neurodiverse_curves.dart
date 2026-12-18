import 'package:flutter/animation.dart';

/// Neurodiverse animation curves and durations engineered to reduce
/// sensory jarring and provide tactile kinesthetic feedback.
class NeurodiverseCurves {
  NeurodiverseCurves._();

  /// Snappy, playful tactile spring for clay button taps and card pops.
  static const Curve bouncySpring = Curves.easeOutBack;

  /// Smooth, restorative ease for page transitions and sliding pills.
  static const Curve gentleEase = Curves.easeInOutCubic;

  /// Soothing floating mascot animation curve.
  static const Curve gentleFloat = Curves.easeInOutSine;

  /// Standard micro-interaction duration for tap compression.
  static const Duration tapDuration = Duration(milliseconds: 140);

  /// Spring release duration for bounce back.
  static const Duration releaseDuration = Duration(milliseconds: 220);

  /// Smooth slider & progress transitions.
  static const Duration progressDuration = Duration(milliseconds: 500);

  /// Tab sliding indicator transition duration.
  static const Duration tabTransitionDuration = Duration(milliseconds: 280);

  /// Floating mascot breathing cycle duration.
  static const Duration mascotCycleDuration = Duration(milliseconds: 2600);
}

