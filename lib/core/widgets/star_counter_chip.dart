import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/neurodiverse_curves.dart';
import '../localization/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// Tactile star score counter pill displayed in the Top App Bar across all screens.
class StarCounterChip extends StatefulWidget {
  final int stars;
  final VoidCallback? onTap;

  const StarCounterChip({
    super.key,
    required this.stars,
    this.onTap,
  });

  @override
  State<StarCounterChip> createState() => _StarCounterChipState();
}

class _StarCounterChipState extends State<StarCounterChip>
    with SingleTickerProviderStateMixin {
  bool _isPressed = false;
  late final AnimationController _rewardPopController;
  late final Animation<double> _rewardPopScale;

  @override
  void initState() {
    super.initState();
    _rewardPopController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 360),
    );
    _rewardPopScale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.0, end: 1.16)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 45,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.16, end: 1.0)
            .chain(CurveTween(curve: NeurodiverseCurves.bouncySpring)),
        weight: 55,
      ),
    ]).animate(_rewardPopController);
  }

  @override
  void didUpdateWidget(covariant StarCounterChip oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.stars > oldWidget.stars) {
      _rewardPopController.forward(from: 0.0);
    }
  }

  @override
  void dispose() {
    _rewardPopController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
      onTap: widget.onTap ??
          () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  context.l10n.starChipSnack(widget.stars),
                  style: AppTypography.labelMd.copyWith(color: Colors.white),
                ),
                backgroundColor: AppColors.primary,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                duration: const Duration(seconds: 2),
              ),
            );
          },
      child: ScaleTransition(
        scale: _rewardPopScale,
        child: AnimatedScale(
          scale: _isPressed ? 0.92 : 1.0,
          duration: _isPressed
              ? NeurodiverseCurves.tapDuration
              : NeurodiverseCurves.releaseDuration,
          curve: _isPressed ? Curves.easeIn : NeurodiverseCurves.bouncySpring,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.tertiaryFixed,
              borderRadius: BorderRadius.circular(9999),
              border: Border.all(
                color: AppColors.tertiaryFixedDim.withOpacity(0.5),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.white.withOpacity(0.9),
                  offset: const Offset(-1, -2),
                  blurRadius: 3,
                ),
                BoxShadow(
                  color: AppColors.tertiary.withOpacity(0.15),
                  offset: const Offset(0, 4),
                  blurRadius: 8,
                  spreadRadius: -1,
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.star_rounded,
                  size: 20,
                  color: AppColors.tertiaryStar,
                ),
                const SizedBox(width: 4),
                Text(
                  '${widget.stars}',
                  style: AppTypography.labelMd.copyWith(
                    color: AppColors.onTertiaryFixed,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

