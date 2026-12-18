import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/clay_bouncing_button.dart';

/// Interactive guided breathing exercise for sensory resets and emotional regulation.
class CalmBreakModal extends StatefulWidget {
  const CalmBreakModal({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const CalmBreakModal(),
    );
  }

  @override
  State<CalmBreakModal> createState() => _CalmBreakModalState();
}

class _CalmBreakModalState extends State<CalmBreakModal>
    with SingleTickerProviderStateMixin {
  late AnimationController _breatheController;
  late Animation<double> _scaleAnimation;
  bool _isInhaling = true;

  @override
  void initState() {
    super.initState();
    _breatheController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..addStatusListener((status) {
        if (status == AnimationStatus.forward) {
          HapticFeedback.lightImpact();
          setState(() => _isInhaling = true);
        } else if (status == AnimationStatus.reverse) {
          HapticFeedback.lightImpact();
          setState(() => _isInhaling = false);
        }
      });

    _scaleAnimation = Tween<double>(begin: 0.75, end: 1.25).animate(
      CurvedAnimation(
        parent: _breatheController,
        curve: Curves.easeInOutSine,
      ),
    );

    _breatheController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _breatheController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final breathePrompt = _isInhaling ? l10n.breatheIn : l10n.breatheOut;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(36)),
        boxShadow: [
          BoxShadow(
            color: Color(0x334648D4),
            offset: Offset(0, -8),
            blurRadius: 30,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag handle pill
          Container(
            width: 48,
            height: 5,
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(9999),
            ),
          ),
          const SizedBox(height: 20),
          // Heading
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.self_improvement_rounded,
                color: AppColors.secondary,
                size: 26,
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  l10n.calmModalTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.headlineSm.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppColors.onSurface,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            l10n.calmModalSubtitle,
            textAlign: TextAlign.center,
            style: AppTypography.bodyMd.copyWith(color: AppColors.outline),
          ),
          const SizedBox(height: 36),
          // Squishy breathing bubble
          AnimatedBuilder(
            animation: _scaleAnimation,
            builder: (context, child) {
              return Transform.scale(
                scale: _scaleAnimation.value,
                child: Container(
                  width: 140,
                  height: 140,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const RadialGradient(
                      colors: [
                        AppColors.gentleMint,
                        Color(0xFFBAE6FD),
                        AppColors.secondaryFixedDim,
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.secondaryContainer.withOpacity(0.35),
                        blurRadius: 28,
                        spreadRadius: 4,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.7),
                      ),
                      child: const Center(
                        child: Text(
                          '🌱',
                          style: TextStyle(fontSize: 24),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 36),
          // Prompt Text
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: Text(
              breathePrompt,
              key: ValueKey(breathePrompt),
              style: AppTypography.headlineSm.copyWith(
                color: AppColors.secondary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 28),
          // Done Button
          ClayBouncingButton.primary(
            onTap: () => Navigator.of(context).pop(),
            child: Center(
              child: Text(
                l10n.feelRefreshed,
                style: AppTypography.labelMd.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
