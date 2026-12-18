import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/constants/neurodiverse_curves.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/clay_bouncing_button.dart';
import '../../../../core/widgets/confetti_celebration.dart';
import '../../../../models/user_progress_state.dart';

/// Celebratory unlock modal for the weekly surprise gift box.
class GiftBoxDialog extends StatefulWidget {
  const GiftBoxDialog({super.key});

  static Future<void> show(BuildContext context) {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => const GiftBoxDialog(),
    );
  }

  @override
  State<GiftBoxDialog> createState() => _GiftBoxDialogState();
}

class _GiftBoxDialogState extends State<GiftBoxDialog>
    with SingleTickerProviderStateMixin {
  bool _isOpened = false;

  void _openBox() {
    if (_isOpened) return;
    HapticFeedback.heavyImpact();
    setState(() => _isOpened = true);
    userProgressState.unlockWeeklyGift();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      child: ConfettiCelebration(
        isPlaying: _isOpened,
        child: Container(
          padding: const EdgeInsets.all(26),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(32),
            border: Border.all(
              color: Colors.white.withOpacity(0.9),
              width: 2.0,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFE11D48).withOpacity(0.2),
                offset: const Offset(0, 16),
                blurRadius: 36,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Animated Gift Box Icon
              GestureDetector(
                onTap: _openBox,
                child: AnimatedScale(
                  scale: _isOpened ? 1.15 : 1.0,
                  duration: const Duration(milliseconds: 300),
                  curve: NeurodiverseCurves.bouncySpring,
                  child: Container(
                    width: 90,
                    height: 90,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFB7185), Color(0xFFF43F5E)],
                      ),
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(color: Colors.white, width: 2.5),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFF43F5E).withOpacity(0.4),
                          offset: const Offset(0, 10),
                          blurRadius: 20,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Icon(
                        _isOpened ? Icons.celebration_rounded : Icons.redeem_rounded,
                        color: Colors.white,
                        size: 44,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                _isOpened
                    ? context.l10n.giftOpenedTitle
                    : context.l10n.giftPromptTitle,
                textAlign: TextAlign.center,
                style: AppTypography.headlineSm.copyWith(
                  fontWeight: FontWeight.w800,
                  fontSize: 20,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                _isOpened
                    ? context.l10n.giftOpenedSub
                    : context.l10n.giftPromptSub,
                textAlign: TextAlign.center,
                style: AppTypography.bodyMd.copyWith(color: AppColors.outline),
              ),
              const SizedBox(height: 24),
              ClayBouncingButton.primary(
                onTap: _isOpened ? () => Navigator.of(context).pop() : _openBox,
                child: Center(
                  child: Text(
                    _isOpened ? context.l10n.hooray : context.l10n.unwrapGift,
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

