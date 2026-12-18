import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/clay_bouncing_button.dart';
import '../../../../core/widgets/clay_card.dart';
import '../../../../core/widgets/gentle_floating_widget.dart';

/// Tactile, sensory-friendly Game Card for the Brain Playground.
class GameCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String sensoryTag;
  final String starReward;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final double floatPhaseOffset;
  final VoidCallback onPlay;

  const GameCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.sensoryTag,
    required this.starReward,
    required this.icon,
    this.iconBg = AppColors.secondaryFixed,
    this.iconColor = AppColors.secondary,
    this.floatPhaseOffset = 0.0,
    required this.onPlay,
  });

  @override
  Widget build(BuildContext context) {
    return ClayBouncingButton(
      onTap: onPlay,
      scaleDown: 0.96,
      child: ClayCard(
        padding: const EdgeInsets.all(16),
        radius: 22,
        child: Row(
          children: [
            // Floating 3D Glyph Pod
            GentleFloatingWidget(
              amplitude: 2.2,
              phaseOffset: floatPhaseOffset,
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: iconBg.withOpacity(0.45),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: iconBg.withOpacity(0.6),
                    width: 1.2,
                  ),
                ),
                child: Center(
                  child: Icon(
                    icon,
                    size: 28,
                    color: iconColor,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 14),
            // Content & Tags
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.headlineSm.copyWith(
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 2),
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
                  // Sensory Tag + Star Chip
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2.5,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerHigh,
                          borderRadius: BorderRadius.circular(9999),
                        ),
                        child: Text(
                          sensoryTag,
                          style: AppTypography.labelSm.copyWith(
                            color: iconColor,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2.5,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.tertiaryFixed,
                          borderRadius: BorderRadius.circular(9999),
                        ),
                        child: Text(
                          starReward,
                          style: AppTypography.labelSm.copyWith(
                            color: AppColors.onTertiaryFixed,
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            // Play Button
            ClayBouncingButton.icon(
              icon: const Icon(
                Icons.play_arrow_rounded,
                color: Colors.white,
                size: 24,
              ),
              backgroundColor: AppColors.primary,
              shadowColor: AppColors.primary,
              size: 44,
              onTap: onPlay,
            ),
          ],
        ),
      ),
    );
  }
}
