import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/clay_bouncing_button.dart';
import '../../../../core/widgets/confetti_celebration.dart';
import '../../../../core/widgets/sensory_image.dart';
import '../../../../models/user_progress_state.dart';

/// Interactive math micro-quest with instant dopamine feedback.
class LessonInteractiveDialog extends StatefulWidget {
  final String title;
  final String subtitle;
  final String assetPath;
  final String question;
  final List<String> options;
  final String correctAnswer;

  const LessonInteractiveDialog({
    super.key,
    required this.title,
    required this.subtitle,
    required this.assetPath,
    this.question = 'What is 2 + 3?',
    this.options = const ['4', '5', '6'],
    this.correctAnswer = '5',
  });

  static Future<void> show(
    BuildContext context, {
    required String title,
    required String subtitle,
    required String assetPath,
    String question = 'What is 2 + 3?',
    List<String> options = const ['4', '5', '6'],
    String correctAnswer = '5',
  }) {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => LessonInteractiveDialog(
        title: title,
        subtitle: subtitle,
        assetPath: assetPath,
        question: question,
        options: options,
        correctAnswer: correctAnswer,
      ),
    );
  }

  @override
  State<LessonInteractiveDialog> createState() =>
      _LessonInteractiveDialogState();
}

class _LessonInteractiveDialogState extends State<LessonInteractiveDialog> {
  String? _selectedOption;
  bool _isAnswered = false;
  bool _isCorrect = false;

  void _chooseOption(String option) {
    if (_isAnswered) return;
    HapticFeedback.lightImpact();
    setState(() {
      _selectedOption = option;
      _isAnswered = true;
      _isCorrect = (option == widget.correctAnswer);
    });

    if (_isCorrect) {
      userProgressState.completeLesson();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      child: ConfettiCelebration(
        isPlaying: _isCorrect,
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
              // 3D Lesson Icon Pod
              Container(
                width: 72,
                height: 72,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.1),
                      offset: const Offset(0, 6),
                      blurRadius: 14,
                    ),
                  ],
                ),
                child: SensoryImage(
                  assetPath: widget.assetPath,
                  fallbackIcon: Icons.auto_awesome,
                  fallbackColor: AppColors.primary,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                widget.title,
                style: AppTypography.headlineSm.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                widget.subtitle,
                style: AppTypography.bodyMd.copyWith(color: AppColors.outline),
              ),
              const SizedBox(height: 20),
              // Question Pod
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.surfaceContainer),
                ),
                child: Text(
                  widget.question,
                  textAlign: TextAlign.center,
                  style: AppTypography.headlineLg.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Options
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: widget.options.map((option) {
                  final isSelected = _selectedOption == option;
                  Color btnColor = AppColors.surfaceContainerLowest;
                  Color textColor = AppColors.onSurface;

                  if (_isAnswered && isSelected) {
                    btnColor = _isCorrect ? AppColors.gentleMint : const Color(0xFFFFDAD6);
                    textColor = _isCorrect ? const Color(0xFF065F46) : AppColors.error;
                  }

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: ClayBouncingButton(
                      onTap: () => _chooseOption(option),
                      decoration: BoxDecoration(
                        color: btnColor,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected
                              ? (_isCorrect ? const Color(0xFF10B981) : AppColors.error)
                              : AppColors.surfaceContainer,
                          width: 2.0,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            offset: const Offset(0, 4),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 22,
                        vertical: 14,
                      ),
                      child: Text(
                        option,
                        style: AppTypography.headlineSm.copyWith(
                          color: textColor,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              // Feedback Message
              if (_isAnswered) ...[
                Text(
                  _isCorrect
                      ? context.l10n.lessonCorrectFeedback
                      : context.l10n.lessonTryAgainFeedback,
                  textAlign: TextAlign.center,
                  style: AppTypography.labelMd.copyWith(
                    color: _isCorrect ? const Color(0xFF059669) : AppColors.outline,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 16),
              ],
              ClayBouncingButton.primary(
                onTap: () => Navigator.of(context).pop(),
                child: Center(
                  child: Text(
                    _isAnswered
                        ? context.l10n.keepExploring
                        : context.l10n.cancel,
                    style: AppTypography.labelMd.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
