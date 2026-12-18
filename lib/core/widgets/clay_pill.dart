import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/neurodiverse_curves.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// Gamified category filter pill chip.
/// Active: solid vibrant indigo/sky blue with white bold text.
/// Inactive: marshmallow-white with gentle border and low-profile clay shadow.
class ClayPill extends StatefulWidget {
  final String label;
  final Widget? icon;
  final bool isSelected;
  final VoidCallback onTap;
  final Color activeColor;

  const ClayPill({
    super.key,
    required this.label,
    this.icon,
    required this.isSelected,
    required this.onTap,
    this.activeColor = AppColors.primary,
  });

  @override
  State<ClayPill> createState() => _ClayPillState();
}

class _ClayPillState extends State<ClayPill>
    with SingleTickerProviderStateMixin {
  bool _isPressed = false;
  bool _isHovered = false;
  late final AnimationController _selectPopController;
  late final Animation<double> _selectPopScale;

  @override
  void initState() {
    super.initState();
    _selectPopController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _selectPopScale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.0, end: 1.07)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 45,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.07, end: 1.0)
            .chain(CurveTween(curve: NeurodiverseCurves.bouncySpring)),
        weight: 55,
      ),
    ]).animate(_selectPopController);
  }

  @override
  void didUpdateWidget(covariant ClayPill oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isSelected && !oldWidget.isSelected) {
      _selectPopController.forward(from: 0.0);
    }
  }

  @override
  void dispose() {
    _selectPopController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final activeDecoration = BoxDecoration(
      color: widget.activeColor,
      borderRadius: BorderRadius.circular(9999),
      border: Border.all(
        color: Colors.white.withOpacity(0.45),
        width: 1.2,
      ),
      boxShadow: [
        BoxShadow(
          color: widget.activeColor == AppColors.primary
              ? AppColors.onPrimaryFixedVariant
              : AppColors.secondary,
          offset: const Offset(0, 3),
          blurRadius: 0,
        ),
        BoxShadow(
          color: widget.activeColor.withOpacity(0.35),
          offset: const Offset(0, 6),
          blurRadius: 14,
          spreadRadius: -2,
        ),
      ],
    );

    final inactiveDecoration = BoxDecoration(
      color: AppColors.surfaceContainerLowest,
      borderRadius: BorderRadius.circular(9999),
      border: Border.all(
        color: AppColors.surfaceContainer,
        width: 1.2,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.white.withOpacity(0.9),
          offset: const Offset(-1, -2),
          blurRadius: 3,
        ),
        BoxShadow(
          color: AppColors.outline.withOpacity(0.08),
          offset: const Offset(0, 4),
          blurRadius: 10,
          spreadRadius: -2,
        ),
      ],
    );

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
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
        child: ScaleTransition(
          scale: _selectPopScale,
          child: AnimatedScale(
            scale: _isPressed ? 0.94 : (_isHovered ? 1.03 : 1.0),
            duration: _isPressed
                ? NeurodiverseCurves.tapDuration
                : NeurodiverseCurves.releaseDuration,
            curve: _isPressed ? Curves.easeIn : NeurodiverseCurves.bouncySpring,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              decoration:
                  widget.isSelected ? activeDecoration : inactiveDecoration,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (widget.icon != null) ...[
                    widget.icon!,
                    const SizedBox(width: 6),
                  ],
                  Text(
                    widget.label,
                    style: AppTypography.labelMd.copyWith(
                      color: widget.isSelected
                          ? Colors.white
                          : AppColors.onSurfaceVariant,
                      fontWeight:
                          widget.isSelected ? FontWeight.w800 : FontWeight.w700,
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
