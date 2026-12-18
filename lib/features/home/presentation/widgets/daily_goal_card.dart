import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/neurodiverse_curves.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/chunky_progress_bar.dart';
import '../../../../core/widgets/gentle_floating_widget.dart';
import '../../../../core/widgets/sensory_image.dart';
import '../../../../models/user_progress_state.dart';

/// Tactile Marshmallow Violet Module for Daily Goal.
/// Features subtle breathing gradient glow, drifting ambient orbs,
/// and an interactive floating Star Mascot with cheerful feedback on tap.
class DailyGoalCard extends StatefulWidget {
  const DailyGoalCard({super.key});

  @override
  State<DailyGoalCard> createState() => _DailyGoalCardState();
}

class _DailyGoalCardState extends State<DailyGoalCard>
    with TickerProviderStateMixin {
  late final AnimationController _floatController;
  late final AnimationController _mascotReactionController;
  bool _showCheerBubble = false;

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: NeurodiverseCurves.mascotCycleDuration,
    )..repeat(reverse: true);

    _mascotReactionController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 560),
    );
  }

  void _onMascotTap() {
    HapticFeedback.lightImpact();
    _mascotReactionController.forward(from: 0.0);
    setState(() => _showCheerBubble = true);
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() => _showCheerBubble = false);
      }
    });
  }

  @override
  void dispose() {
    _floatController.dispose();
    _mascotReactionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([
        userProgressState,
        _floatController,
        _mascotReactionController,
      ]),
      builder: (context, _) {
        final lessonsDone = userProgressState.dailyLessonsDone;
        final target = userProgressState.dailyLessonsTarget;
        final progress = userProgressState.dailyGoalProgress;
        final calmFactor = userProgressState.calmMode ? 0.6 : 1.0;

        final f = _floatController.value;
        final wave = math.sin(f * math.pi);
        final floatY = (-4.0 + f * 8.0) * calmFactor;
        final reactT = _mascotReactionController.value;
        final isReacting = _mascotReactionController.isAnimating;
        final hopY = isReacting ? -math.sin(reactT * math.pi) * 8.0 : 0.0;
        final tiltAngle = isReacting
            ? math.sin(reactT * 2 * math.pi) * 0.14
            : (f - 0.5) * 0.05 * calmFactor;

        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment(-1.0 + wave * 0.35, -1.0),
              end: Alignment(1.0, 1.0 - wave * 0.25),
              colors: const [
                Color(0xFF7073F6),
                AppColors.primaryContainer,
                AppColors.primary,
              ],
            ),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
              color: Colors.white.withOpacity(0.35),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.white.withOpacity(0.4),
                offset: const Offset(-1, -2),
                blurRadius: 3,
              ),
              BoxShadow(
                color: AppColors.primary.withOpacity(0.32 + wave * 0.08),
                offset: const Offset(0, 14),
                blurRadius: 24 + wave * 4,
                spreadRadius: -4,
              ),
            ],
          ),
          padding: const EdgeInsets.all(20),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // Gently drifting ambient decorative orbs
              PositionedDirectional(
                top: -15 + (f - 0.5) * 8 * calmFactor,
                end: -15 + (0.5 - f) * 6 * calmFactor,
                child: Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.08 + wave * 0.03),
                  ),
                ),
              ),
              PositionedDirectional(
                bottom: 24 + (0.5 - f) * 6 * calmFactor,
                start: -22,
                child: Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.06),
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Text content
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(9999),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const GentleFloatingWidget(
                                    amplitude: 1.5,
                                    enableBreathing: true,
                                    child: Icon(
                                      Icons.auto_awesome,
                                      size: 14,
                                      color: AppColors.tertiaryFixed,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    context.l10n.dailyGoal,
                                    style: AppTypography.labelSm.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              context.l10n.keepItUp,
                              style: AppTypography.headlineSm.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              context.l10n.doingGreatToday,
                              style: AppTypography.bodyMd.copyWith(
                                color: AppColors.primaryFixedDim,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Interactive Floating 3D Star Mascot
                      GestureDetector(
                        onTap: _onMascotTap,
                        child: Column(
                          children: [
                            Transform.translate(
                              offset: Offset(0, floatY + hopY),
                              child: Transform.rotate(
                                angle: tiltAngle,
                                child: const SizedBox(
                                  width: 68,
                                  height: 68,
                                  child: SensoryImage(
                                    assetPath: AppAssets.starMascot,
                                    fallbackIcon: Icons.star_rounded,
                                    fallbackColor: AppColors.tertiaryFixedDim,
                                  ),
                                ),
                              ),
                            ),
                            AnimatedSwitcher(
                              duration: const Duration(milliseconds: 220),
                              child: _showCheerBubble
                                  ? Container(
                                      key: const ValueKey('star_cheer'),
                                      margin: const EdgeInsets.only(top: 4),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppColors.tertiaryFixed,
                                        borderRadius:
                                            BorderRadius.circular(9999),
                                      ),
                                      child: Text(
                                        context.l10n.starMascotCheer,
                                        style: AppTypography.labelSm.copyWith(
                                          fontSize: 9.5,
                                          color: AppColors.onTertiaryFixed,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    )
                                  : const SizedBox.shrink(),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Progress Row
                  Container(
                    padding: const EdgeInsets.only(top: 10),
                    decoration: BoxDecoration(
                      border: Border(
                        top: BorderSide(
                          color: Colors.white.withOpacity(0.18),
                          width: 1,
                        ),
                      ),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: Text(
                                context.l10n.progressLabel,
                                style: AppTypography.labelSm.copyWith(
                                  color: Colors.white.withOpacity(0.9),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(9999),
                              ),
                              child: Text(
                                context.l10n.lessonsDoneCount(lessonsDone, target),
                                style: AppTypography.labelSm.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        ChunkyProgressBar(
                          progress: progress,
                          height: 14,
                          barColor: AppColors.secondaryFixed,
                          trackColor: AppColors.primary.withOpacity(0.4),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
