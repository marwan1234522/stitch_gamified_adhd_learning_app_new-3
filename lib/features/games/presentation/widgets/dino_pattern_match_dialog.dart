import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/clay_bouncing_button.dart';
import '../../../../core/widgets/confetti_celebration.dart';
import '../../../../core/widgets/sensory_image.dart';
import '../../../../models/user_progress_state.dart';

/// Tactile pattern matching mini-game with Dino.
class DinoPatternMatchDialog extends StatefulWidget {
  const DinoPatternMatchDialog({super.key});

  static Future<void> show(BuildContext context) {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => const DinoPatternMatchDialog(),
    );
  }

  @override
  State<DinoPatternMatchDialog> createState() => _DinoPatternMatchDialogState();
}

class _DinoPatternMatchDialogState extends State<DinoPatternMatchDialog> {
  final List<Color> _pattern = [
    AppColors.secondaryContainer,
    AppColors.primary,
    AppColors.tertiaryStar,
  ];
  final List<String> _patternSymbols = ['🔷', '🟣', '⭐'];
  final List<Color> _userSequence = [];
  bool _isSuccess = false;

  void _tapColor(Color color) {
    if (_isSuccess) return;
    HapticFeedback.lightImpact();
    setState(() {
      _userSequence.add(color);
      if (_userSequence.length == _pattern.length) {
        bool matches = true;
        for (int i = 0; i < _pattern.length; i++) {
          if (_userSequence[i] != _pattern[i]) matches = false;
        }
        if (matches) {
          _isSuccess = true;
          userProgressState.addStars(20);
        } else {
          Future.delayed(const Duration(milliseconds: 500), () {
            if (mounted) setState(() => _userSequence.clear());
          });
        }
      }
    });
  }

  void _reset() {
    setState(() {
      _userSequence.clear();
      _isSuccess = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      child: ConfettiCelebration(
        isPlaying: _isSuccess,
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(32),
            border: Border.all(color: Colors.white, width: 2.0),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.2),
                offset: const Offset(0, 16),
                blurRadius: 32,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Mascot Header
              Container(
                width: 68,
                height: 68,
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.1),
                      offset: const Offset(0, 4),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: const SensoryImage(
                  assetPath: AppAssets.dinoMath,
                  fallbackIcon: Icons.pets_rounded,
                  fallbackColor: AppColors.secondary,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                '${context.l10n.gameDinoTitle} 🦖',
                textAlign: TextAlign.center,
                style: AppTypography.headlineSm.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                context.l10n.dinoDialogSub,
                textAlign: TextAlign.center,
                style: AppTypography.bodyMd.copyWith(color: AppColors.outline),
              ),
              const SizedBox(height: 18),
              // Target Sequence Display
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.surfaceContainer),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(_pattern.length, (idx) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _pattern[idx],
                          boxShadow: [
                            BoxShadow(
                              color: _pattern[idx].withOpacity(0.4),
                              offset: const Offset(0, 3),
                              blurRadius: 6,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            _patternSymbols[idx],
                            style: const TextStyle(fontSize: 16),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
              const SizedBox(height: 16),
              // User Input Feedback Dots
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (idx) {
                  final isFilled = idx < _userSequence.length;
                  final color = isFilled ? _userSequence[idx] : AppColors.surfaceContainer;

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: Container(
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: color,
                        border: Border.all(
                          color: isFilled ? Colors.white : AppColors.outlineVariant,
                          width: 1.5,
                        ),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 20),
              // Selectable Options
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildColorButton(AppColors.secondaryContainer, '🔷'),
                  const SizedBox(width: 12),
                  _buildColorButton(AppColors.primary, '🟣'),
                  const SizedBox(width: 12),
                  _buildColorButton(AppColors.tertiaryStar, '⭐'),
                ],
              ),
              const SizedBox(height: 22),
              if (_isSuccess) ...[
                Text(
                  context.l10n.dinoSuccess,
                  textAlign: TextAlign.center,
                  style: AppTypography.labelMd.copyWith(
                    color: AppColors.secondary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 14),
              ],
              Row(
                children: [
                  if (_isSuccess)
                    Expanded(
                      child: ClayBouncingButton.secondary(
                        onTap: _reset,
                        child: Center(
                          child: Text(
                            context.l10n.playAgainDino,
                            style: AppTypography.labelMd.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                    ),
                  if (_isSuccess) const SizedBox(width: 10),
                  Expanded(
                    child: ClayBouncingButton.primary(
                      onTap: () => Navigator.of(context).pop(),
                      child: Center(
                        child: Text(
                          _isSuccess
                              ? context.l10n.done
                              : context.l10n.backToHub,
                          style: AppTypography.labelMd.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildColorButton(Color color, String symbol) {
    return ClayBouncingButton(
      onTap: () => _tapColor(color),
      child: Container(
        width: 58,
        height: 58,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 2.5),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.35),
              offset: const Offset(0, 6),
              blurRadius: 12,
            ),
          ],
        ),
        child: Center(
          child: Text(
            symbol,
            style: const TextStyle(fontSize: 22),
          ),
        ),
      ),
    );
  }
}

