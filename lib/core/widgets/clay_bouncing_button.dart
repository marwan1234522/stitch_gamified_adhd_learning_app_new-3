import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/neurodiverse_curves.dart';
import '../theme/app_colors.dart';
import '../theme/clay_decorations.dart';

/// Reusable squishy bouncing button with multi-sensory tactile feedback.
/// Scales down to 0.94 on tap-down, springs back with [Curves.easeOutBack],
/// and triggers [HapticFeedback.lightImpact].
class ClayBouncingButton extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double scaleDown;
  final BoxDecoration? decoration;
  final BoxDecoration Function(bool isPressed)? decorationBuilder;
  final EdgeInsetsGeometry? padding;
  final bool enableHaptic;
  final double? width;
  final double? height;

  const ClayBouncingButton({
    super.key,
    required this.child,
    this.onTap,
    this.scaleDown = 0.94,
    this.decoration,
    this.decorationBuilder,
    this.padding,
    this.enableHaptic = true,
    this.width,
    this.height,
  });

  /// Factory for a primary chunky pill button with 3D bottom bevel
  factory ClayBouncingButton.primary({
    Key? key,
    required Widget child,
    VoidCallback? onTap,
    EdgeInsetsGeometry padding =
        const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
  }) {
    return ClayBouncingButton(
      key: key,
      onTap: onTap,
      scaleDown: 0.95,
      padding: padding,
      decorationBuilder: (isPressed) =>
          ClayDecorations.primaryButton(isPressed: isPressed),
      child: child,
    );
  }

  /// Factory for a secondary white clay pill button
  factory ClayBouncingButton.secondary({
    Key? key,
    required Widget child,
    VoidCallback? onTap,
    EdgeInsetsGeometry padding =
        const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
  }) {
    return ClayBouncingButton(
      key: key,
      onTap: onTap,
      scaleDown: 0.95,
      padding: padding,
      decorationBuilder: (isPressed) =>
          ClayDecorations.secondaryButton(isPressed: isPressed),
      child: child,
    );
  }

  /// Factory for a circular tactile icon button pod
  factory ClayBouncingButton.icon({
    Key? key,
    required Widget icon,
    VoidCallback? onTap,
    double size = 48.0,
    Color backgroundColor = AppColors.surfaceContainerLowest,
    Color shadowColor = AppColors.primary,
  }) {
    return ClayBouncingButton(
      key: key,
      onTap: onTap,
      scaleDown: 0.90,
      width: size,
      height: size,
      decorationBuilder: (isPressed) => ClayDecorations.iconPod(
        backgroundColor: backgroundColor,
        shadowColor: shadowColor,
        isPressed: isPressed,
      ),
      child: Center(child: icon),
    );
  }

  @override
  State<ClayBouncingButton> createState() => _ClayBouncingButtonState();
}

class _ClayBouncingButtonState extends State<ClayBouncingButton> {
  bool _isPressed = false;
  bool _isHovered = false;

  void _handleTapDown(TapDownDetails _) {
    if (widget.onTap == null) return;
    if (widget.enableHaptic) {
      HapticFeedback.lightImpact();
    }
    setState(() => _isPressed = true);
  }

  void _handleTapUp(TapUpDetails _) {
    if (_isPressed) {
      setState(() => _isPressed = false);
    }
  }

  void _handleTapCancel() {
    if (_isPressed) {
      setState(() => _isPressed = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final effectiveDecoration = widget.decorationBuilder != null
        ? widget.decorationBuilder!(_isPressed)
        : widget.decoration;

    final targetScale =
        _isPressed ? widget.scaleDown : (_isHovered && widget.onTap != null ? 1.02 : 1.0);

    return MouseRegion(
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : MouseCursor.defer,
      onEnter: (_) {
        if (widget.onTap != null) setState(() => _isHovered = true);
      },
      onExit: (_) {
        if (_isHovered) setState(() => _isHovered = false);
      },
      child: GestureDetector(
        onTapDown: _handleTapDown,
        onTapUp: _handleTapUp,
        onTapCancel: _handleTapCancel,
        onTap: widget.onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedScale(
          scale: targetScale,
          duration: _isPressed
              ? NeurodiverseCurves.tapDuration
              : NeurodiverseCurves.releaseDuration,
          curve: _isPressed ? Curves.easeIn : NeurodiverseCurves.bouncySpring,
          child: AnimatedContainer(
            duration: NeurodiverseCurves.tapDuration,
            width: widget.width,
            height: widget.height,
            padding: widget.padding,
            decoration: effectiveDecoration,
            child: widget.child,
          ),
        ),
      ),
    );
  }
}
