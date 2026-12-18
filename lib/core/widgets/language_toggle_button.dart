import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../models/user_progress_state.dart';
import '../constants/neurodiverse_curves.dart';
import '../localization/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import 'clay_bouncing_button.dart';
import 'clay_card.dart';

/// Compact kid-friendly pill toggle switching smoothly between EN and العربية.
class LanguageToggleButton extends StatefulWidget {
  const LanguageToggleButton({super.key});

  @override
  State<LanguageToggleButton> createState() => _LanguageToggleButtonState();
}

class _LanguageToggleButtonState extends State<LanguageToggleButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: userProgressState,
      builder: (context, _) {
        final isAr = userProgressState.isArabic;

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
          onTap: () => userProgressState.toggleLanguage(),
          child: AnimatedScale(
            scale: _isPressed ? 0.93 : 1.0,
            duration: _isPressed
                ? NeurodiverseCurves.tapDuration
                : NeurodiverseCurves.releaseDuration,
            curve: _isPressed ? Curves.easeIn : NeurodiverseCurves.bouncySpring,
            child: Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(9999),
                border: Border.all(
                  color: AppColors.surfaceContainer,
                  width: 1.4,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.white.withOpacity(0.9),
                    offset: const Offset(-1, -1),
                    blurRadius: 3,
                  ),
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.1),
                    offset: const Offset(0, 4),
                    blurRadius: 8,
                    spreadRadius: -2,
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildSegment(label: 'EN', isSelected: !isAr),
                  const SizedBox(width: 2),
                  _buildSegment(label: 'العربية', isSelected: isAr),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSegment({
    required String label,
    required bool isSelected,
  }) {
    return AnimatedContainer(
      duration: NeurodiverseCurves.tabTransitionDuration,
      curve: Curves.easeOutCubic,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary : Colors.transparent,
        borderRadius: BorderRadius.circular(9999),
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.28),
                  offset: const Offset(0, 2),
                  blurRadius: 6,
                ),
              ]
            : null,
      ),
      child: Text(
        label,
        style: AppTypography.labelSm.copyWith(
          color: isSelected ? Colors.white : AppColors.onSurfaceVariant,
          fontWeight: isSelected ? FontWeight.w800 : FontWeight.w700,
          fontSize: 11,
        ),
      ),
    );
  }
}

/// Full chunky clay language selector card designed for the Profile screen.
class LanguageSelectorCard extends StatelessWidget {
  const LanguageSelectorCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return ListenableBuilder(
      listenable: userProgressState,
      builder: (context, _) {
        final isAr = userProgressState.isArabic;

        return ClayCard(
          padding: const EdgeInsets.all(18),
          radius: 26,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.secondaryFixed,
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.translate_rounded,
                        color: AppColors.secondary,
                        size: 18,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.languageSectionTitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.headlineSm.copyWith(
                            fontWeight: FontWeight.w800,
                            fontSize: 15,
                          ),
                        ),
                        Text(
                          l10n.languageSectionSubtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.bodyMd.copyWith(
                            color: AppColors.outline,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: _buildChoicePill(
                      label: 'EN  •  ${l10n.englishLabel}',
                      isSelected: !isAr,
                      onTap: () =>
                          userProgressState.setLocale(const Locale('en')),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _buildChoicePill(
                      label: 'AR  •  ${l10n.arabicLabel}',
                      isSelected: isAr,
                      onTap: () =>
                          userProgressState.setLocale(const Locale('ar')),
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

  Widget _buildChoicePill({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return ClayBouncingButton(
      onTap: onTap,
      scaleDown: 0.95,
      decoration: BoxDecoration(
        color: isSelected
            ? AppColors.primary
            : AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(9999),
        border: Border.all(
          color: isSelected
              ? AppColors.primaryContainer
              : AppColors.surfaceContainer,
          width: 1.5,
        ),
        boxShadow: isSelected
            ? [
                const BoxShadow(
                  color: AppColors.onPrimaryFixedVariant,
                  offset: Offset(0, 3),
                  blurRadius: 0,
                ),
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.28),
                  offset: const Offset(0, 6),
                  blurRadius: 12,
                  spreadRadius: -2,
                ),
              ]
            : [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  offset: const Offset(0, 3),
                  blurRadius: 6,
                ),
              ],
      ),
      padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (isSelected) ...[
            const Icon(
              Icons.check_circle_rounded,
              size: 16,
              color: Colors.white,
            ),
            const SizedBox(width: 6),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.labelSm.copyWith(
                color: isSelected ? Colors.white : AppColors.onSurface,
                fontWeight: FontWeight.w800,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
