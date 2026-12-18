import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/chunky_progress_bar.dart';
import '../../../../core/widgets/clay_bouncing_button.dart';
import '../../../../core/widgets/clay_card.dart';
import '../../../../core/widgets/gentle_floating_widget.dart';
import '../../../../core/widgets/sensory_image.dart';

/// Chunky, tactile lesson card with step-based progress track.
class LessonCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String stepMetric; // e.g. "8/10"
  final double progress; // 0.0 to 1.0
  final String assetPath;
  final Color barColor;
  final Color badgeBg;
  final Color badgeTextColor;
  final double floatPhaseOffset;
  final VoidCallback onTap;

  const LessonCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.stepMetric,
    required this.progress,
    required this.assetPath,
    this.barColor = AppColors.primary,
    this.badgeBg = AppColors.primaryFixed,
    this.badgeTextColor = AppColors.primary,
    this.floatPhaseOffset = 0.0,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ClayBouncingButton(
      onTap: onTap,
      scaleDown: 0.96,
      child: ClayCard(
        padding: const EdgeInsets.all(16),
        radius: 22,
        child: Row(
          children: [
            // Floating 3D Lesson Icon Container
            GentleFloatingWidget(
              amplitude: 2.2,
              phaseOffset: floatPhaseOffset,
              child: Container(
                width: 60,
                height: 60,
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: AppColors.surfaceContainer,
                    width: 1.2,
                  ),
                ),
                child: SensoryImage(
                  assetPath: assetPath,
                  fallbackIcon: Icons.menu_book_rounded,
                  fallbackColor: barColor,
                ),
              ),
            ),
            const SizedBox(width: 14),
            // Middle Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.headlineSm.copyWith(
                            fontWeight: FontWeight.w800,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: badgeBg.withOpacity(0.65),
                          borderRadius: BorderRadius.circular(9999),
                        ),
                        child: Text(
                          stepMetric,
                          style: AppTypography.labelSm.copyWith(
                            color: badgeTextColor,
                            fontWeight: FontWeight.w800,
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.bodyMd.copyWith(
                      color: AppColors.onSurfaceVariant,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Progress Track
                  ChunkyProgressBar(
                    progress: progress,
                    height: 9,
                    barColor: barColor,
                    trackColor: AppColors.surfaceContainer,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            // Launch Action Pod
            ClayBouncingButton.icon(
              icon: const Icon(
                Icons.arrow_forward_rounded,
                color: Colors.white,
                size: 20,
              ),
              backgroundColor: AppColors.primaryContainer,
              shadowColor: AppColors.primary,
              size: 42,
              onTap: onTap,
            ),
          ],
        ),
      ),
    );
  }
}
