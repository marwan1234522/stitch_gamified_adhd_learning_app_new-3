import 'package:flutter/material.dart';
import '../../models/user_progress_state.dart';
import '../theme/app_colors.dart';

/// Chunky 14-16px capsule progress bar designed for ADHD learners:
/// Displays calm, step-based metrics with smooth fill animation and a gentle,
/// non-strobing sheen pulse.
class ChunkyProgressBar extends StatefulWidget {
  final double progress; // 0.0 to 1.0
  final double height;
  final Color barColor;
  final Color trackColor;
  final bool showSpecularSheen;
  final bool enablePulse;

  const ChunkyProgressBar({
    super.key,
    required this.progress,
    this.height = 14.0,
    this.barColor = AppColors.primary,
    this.trackColor = AppColors.surfaceContainer,
    this.showSpecularSheen = true,
    this.enablePulse = true,
  });

  @override
  State<ChunkyProgressBar> createState() => _ChunkyProgressBarState();
}

class _ChunkyProgressBarState extends State<ChunkyProgressBar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _sheenController;

  @override
  void initState() {
    super.initState();
    _sheenController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    );
    if (widget.enablePulse) {
      _sheenController.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant ChunkyProgressBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.enablePulse && !_sheenController.isAnimating) {
      _sheenController.repeat();
    } else if (!widget.enablePulse && _sheenController.isAnimating) {
      _sheenController.stop();
    }
  }

  @override
  void dispose() {
    _sheenController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final clampedProgress = widget.progress.clamp(0.0, 1.0);

    return Container(
      height: widget.height,
      width: double.infinity,
      padding: const EdgeInsets.all(2.5),
      decoration: BoxDecoration(
        color: widget.trackColor,
        borderRadius: BorderRadius.circular(9999),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            offset: const Offset(0, 2),
            blurRadius: 3,
            spreadRadius: 0,
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final maxBarWidth = constraints.maxWidth;
          final minBarWidth = (widget.height - 5).clamp(4.0, maxBarWidth);

          return TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0.0, end: clampedProgress),
            duration: const Duration(milliseconds: 700),
            curve: Curves.easeOutCubic,
            builder: (context, animatedProgress, _) {
              final currentWidth =
                  (maxBarWidth * animatedProgress).clamp(minBarWidth, maxBarWidth);

              return Align(
                alignment: AlignmentDirectional.centerStart,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(9999),
                  child: Container(
                    width: currentWidth,
                    height: double.infinity,
                    decoration: BoxDecoration(
                      color: widget.barColor,
                      borderRadius: BorderRadius.circular(9999),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          widget.barColor.withOpacity(0.9),
                          widget.barColor,
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.white.withOpacity(0.6),
                          offset: const Offset(0, 1),
                          blurRadius: 2,
                        ),
                      ],
                    ),
                    child: Stack(
                      children: [
                        if (widget.showSpecularSheen)
                          Align(
                            alignment: Alignment.topCenter,
                            child: Container(
                              height: 2.5,
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.42),
                                borderRadius: BorderRadius.circular(9999),
                              ),
                            ),
                          ),
                        if (widget.enablePulse && animatedProgress > 0.05)
                          ListenableBuilder(
                            listenable: Listenable.merge([
                              _sheenController,
                              userProgressState,
                            ]),
                            builder: (context, _) {
                              final sheenOpacity =
                                  userProgressState.calmMode ? 0.20 : 0.34;
                              // Gentle sweep along reading direction
                              final t = _sheenController.value;
                              final sweepX = -0.4 + t * 1.8;
                              final directionalSweepX =
                                  userProgressState.isArabic ? -sweepX : sweepX;
                              return FractionalTranslation(
                                translation: Offset(directionalSweepX, 0),
                                child: Container(
                                  width: currentWidth * 0.35,
                                  height: double.infinity,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Colors.white.withOpacity(0.0),
                                        Colors.white.withOpacity(sheenOpacity),
                                        Colors.white.withOpacity(0.0),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        if (animatedProgress > 0.08 && widget.height >= 10)
                          Align(
                            alignment: AlignmentDirectional.centerEnd,
                            child: Container(
                              width: (widget.height - 6).clamp(3.0, 7.0),
                              height: (widget.height - 6).clamp(3.0, 7.0),
                              margin: const EdgeInsetsDirectional.only(end: 3.0),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withOpacity(0.75),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.white.withOpacity(0.55),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

