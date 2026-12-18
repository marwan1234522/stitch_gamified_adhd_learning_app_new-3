import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../models/user_progress_state.dart';
import '../constants/neurodiverse_curves.dart';

/// Smooth, low-arousal floating/bobbing wrapper for decorative icons, stars,
/// and stage illustrations. Respects [userProgressState.calmMode] by gently
/// softening amplitude when Calm Mode is active.
class GentleFloatingWidget extends StatefulWidget {
  final Widget child;
  final double amplitude;
  final Duration duration;
  final double phaseOffset; // 0.0 to 1.0 to stagger sibling items naturally
  final bool enableBreathing;
  final double maxTiltRadians;

  const GentleFloatingWidget({
    super.key,
    required this.child,
    this.amplitude = 3.5,
    this.duration = NeurodiverseCurves.mascotCycleDuration,
    this.phaseOffset = 0.0,
    this.enableBreathing = false,
    this.maxTiltRadians = 0.0,
  });

  @override
  State<GentleFloatingWidget> createState() => _GentleFloatingWidgetState();
}

class _GentleFloatingWidgetState extends State<GentleFloatingWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([_controller, userProgressState]),
      builder: (context, child) {
        final calmMultiplier = userProgressState.calmMode ? 0.6 : 1.0;
        final t = (_controller.value + widget.phaseOffset) % 1.0;
        final sine = math.sin(t * 2 * math.pi);

        final dy = sine * widget.amplitude * calmMultiplier;
        final scale = widget.enableBreathing
            ? 1.0 + (sine * 0.025 * calmMultiplier)
            : 1.0;
        final tilt = widget.maxTiltRadians != 0.0
            ? math.cos(t * 2 * math.pi) * widget.maxTiltRadians * calmMultiplier
            : 0.0;

        Widget result = Transform.translate(
          offset: Offset(0, dy),
          child: child,
        );

        if (scale != 1.0) {
          result = Transform.scale(scale: scale, child: result);
        }

        if (tilt != 0.0) {
          result = Transform.rotate(angle: tilt, child: result);
        }

        return result;
      },
      child: widget.child,
    );
  }
}
