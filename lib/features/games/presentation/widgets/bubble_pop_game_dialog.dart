import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/constants/neurodiverse_curves.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/clay_bouncing_button.dart';
import '../../../../core/widgets/confetti_celebration.dart';
import '../../../../models/user_progress_state.dart';

/// Zen Bubble Pop game with zero game-over anxiety.
class BubblePopGameDialog extends StatefulWidget {
  const BubblePopGameDialog({super.key});

  static Future<void> show(BuildContext context) {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => const BubblePopGameDialog(),
    );
  }

  @override
  State<BubblePopGameDialog> createState() => _BubblePopGameDialogState();
}

class _BubblePopGameDialogState extends State<BubblePopGameDialog> {
  final List<int> _bubbles = [1, 2, 3, 4, 5];
  final Set<int> _popped = {};
  bool _isAllPopped = false;

  void _popBubble(int number) {
    if (_popped.contains(number)) return;
    HapticFeedback.lightImpact();
    setState(() {
      _popped.add(number);
      if (_popped.length == _bubbles.length) {
        _isAllPopped = true;
        userProgressState.addStars(15);
      }
    });
  }

  void _reset() {
    setState(() {
      _popped.clear();
      _isAllPopped = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      child: ConfettiCelebration(
        isPlaying: _isAllPopped,
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(32),
            border: Border.all(
              color: Colors.white.withOpacity(0.9),
              width: 2.0,
            ),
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
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.bubble_chart_rounded,
                    color: AppColors.secondary,
                    size: 26,
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      context.l10n.gameBubbleTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.headlineSm.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                context.l10n.bubbleDialogSub,
                textAlign: TextAlign.center,
                style: AppTypography.bodyMd.copyWith(color: AppColors.outline),
              ),
              const SizedBox(height: 24),
              // Bubble Row
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 12,
                runSpacing: 12,
                children: _bubbles.map((bubbleNum) {
                  final isPopped = _popped.contains(bubbleNum);

                  return GestureDetector(
                    onTap: () => _popBubble(bubbleNum),
                    child: AnimatedScale(
                      scale: isPopped ? 0.75 : 1.0,
                      duration: const Duration(milliseconds: 200),
                      curve: NeurodiverseCurves.bouncySpring,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        width: 58,
                        height: 58,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isPopped
                              ? AppColors.surfaceContainerHigh.withOpacity(0.4)
                              : Colors.white,
                          border: Border.all(
                            color: isPopped
                                ? AppColors.outlineVariant
                                : AppColors.secondaryContainer,
                            width: 2.0,
                          ),
                          boxShadow: isPopped
                              ? []
                              : [
                                  BoxShadow(
                                    color: AppColors.secondaryContainer.withOpacity(0.35),
                                    offset: const Offset(0, 6),
                                    blurRadius: 12,
                                  ),
                                  BoxShadow(
                                    color: Colors.white.withOpacity(0.9),
                                    offset: const Offset(-2, -2),
                                    blurRadius: 4,
                                  ),
                                ],
                        ),
                        child: Center(
                          child: Text(
                            isPopped ? '✨' : '$bubbleNum',
                            style: AppTypography.headlineSm.copyWith(
                              fontWeight: FontWeight.w800,
                              color: isPopped
                                  ? AppColors.outline
                                  : AppColors.secondary,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),
              if (_isAllPopped) ...[
                Text(
                  context.l10n.bubbleSuccess,
                  textAlign: TextAlign.center,
                  style: AppTypography.labelMd.copyWith(
                    color: AppColors.secondary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 16),
              ],
              Row(
                children: [
                  if (_isAllPopped)
                    Expanded(
                      child: ClayBouncingButton.secondary(
                        onTap: _reset,
                        child: Center(
                          child: Text(
                            context.l10n.playAgainBubble,
                            style: AppTypography.labelMd.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                    ),
                  if (_isAllPopped) const SizedBox(width: 10),
                  Expanded(
                    child: ClayBouncingButton.primary(
                      onTap: () => Navigator.of(context).pop(),
                      child: Center(
                        child: Text(
                          _isAllPopped
                              ? context.l10n.done
                              : context.l10n.backToGames,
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
}
