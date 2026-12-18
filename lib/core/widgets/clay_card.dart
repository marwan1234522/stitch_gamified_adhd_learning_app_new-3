import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/neurodiverse_curves.dart';
import '../theme/app_colors.dart';

/// Chunky, soft rounded tactile clay card with dual-source lighting.
/// Designed for low cognitive load and generous visual chunking.
/// Includes soft [AnimatedScale] feedback when [onTap] is provided.
class ClayCard extends StatefulWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;
  final Color backgroundColor;
  final Color shadowColor;
  final double radius;
  final Gradient? gradient;
  final Border? border;
  final VoidCallback? onTap;
  final double? width;
  final double? height;

  const ClayCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18.0),
    this.margin,
    this.backgroundColor = AppColors.surfaceContainerLowest,
    this.shadowColor = AppColors.primary,
    this.radius = 24.0,
    this.gradient,
    this.border,
    this.onTap,
    this.width,
    this.height,
  });

  @override
  State<ClayCard> createState() => _ClayCardState();
}

class _ClayCardState extends State<ClayCard> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final decoration = BoxDecoration(
      color: widget.gradient == null ? widget.backgroundColor : null,
      gradient: widget.gradient,
      borderRadius: BorderRadius.circular(widget.radius),
      border: widget.border ??
          Border.all(
            color: Colors.white.withOpacity(0.85),
            width: 1.5,
          ),
      boxShadow: [
        BoxShadow(
          color: Colors.white.withOpacity(0.95),
          offset: const Offset(-2, -3),
          blurRadius: 4,
          spreadRadius: 0,
        ),
        BoxShadow(
          color: widget.shadowColor.withOpacity(_isPressed ? 0.08 : 0.12),
          offset: Offset(0, _isPressed ? 6 : 12),
          blurRadius: _isPressed ? 12 : 22,
          spreadRadius: -4,
        ),
      ],
    );

    final content = Container(
      width: widget.width,
      height: widget.height,
      margin: widget.margin,
      padding: widget.padding,
      decoration: decoration,
      child: widget.child,
    );

    if (widget.onTap != null) {
      return GestureDetector(
        onTapDown: (_) {
          HapticFeedback.lightImpact();
          setState(() => _isPressed = true);
        },
        onTapUp: (_) {
          if (_isPressed) setState(() => _isPressed = false);
        },
        onTapCancel: () {
          if (_isPressed) setState(() => _isPressed = false);
        },
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _isPressed ? 0.97 : 1.0,
          duration: _isPressed
              ? NeurodiverseCurves.tapDuration
              : NeurodiverseCurves.releaseDuration,
          curve: _isPressed ? Curves.easeIn : NeurodiverseCurves.bouncySpring,
          child: content,
        ),
      );
    }

    return content;
  }
}
