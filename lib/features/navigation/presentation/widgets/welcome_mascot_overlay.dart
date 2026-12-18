import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/constants/neurodiverse_curves.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/clay_bouncing_button.dart';
import '../../../../core/widgets/language_toggle_button.dart';
import '../../../../core/widgets/stitch_mascot.dart';

/// Polished, low-arousal Welcome Mascot Overlay shown on app launch.
/// Introduces Pip, the friendly explorer buddy, with gentle floating/breathing
/// motion, reassuring neurodiverse messaging, and quick dismiss/continue actions.
class WelcomeMascotOverlay extends StatefulWidget {
  final VoidCallback onDismiss;

  const WelcomeMascotOverlay({
    super.key,
    required this.onDismiss,
  });

  @override
  State<WelcomeMascotOverlay> createState() => _WelcomeMascotOverlayState();
}

class _WelcomeMascotOverlayState extends State<WelcomeMascotOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _entranceController;
  late final Animation<double> _backdropFade;
  late final Animation<double> _cardFade;
  late final Animation<double> _cardScale;
  late final Animation<Offset> _cardSlide;
  bool _isDismissing = false;
  int _cheerIndex = -1;

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 420),
      reverseDuration: const Duration(milliseconds: 260),
    );

    _backdropFade = CurvedAnimation(
      parent: _entranceController,
      curve: Curves.easeOut,
    );

    _cardFade = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.1, 1.0, curve: Curves.easeOut),
    );

    _cardScale = Tween<double>(begin: 0.92, end: 1.0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: NeurodiverseCurves.bouncySpring,
      ),
    );

    _cardSlide = Tween<Offset>(
      begin: const Offset(0, 0.06),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: Curves.easeOutCubic,
      ),
    );

    _entranceController.forward();
  }

  Future<void> _handleDismiss() async {
    if (_isDismissing) return;
    _isDismissing = true;
    HapticFeedback.lightImpact();
    await _entranceController.reverse();
    if (mounted) {
      widget.onDismiss();
    }
  }

  @override
  void dispose() {
    _entranceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _backdropFade,
      child: GestureDetector(
        onTap: _handleDismiss,
        child: Container(
          color: AppColors.background.withOpacity(0.84),
          child: SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 390),
                  child: GestureDetector(
                    // Prevent taps inside the card from passing to backdrop
                    onTap: () {},
                    child: FadeTransition(
                      opacity: _cardFade,
                      child: SlideTransition(
                        position: _cardSlide,
                        child: ScaleTransition(
                          scale: _cardScale,
                          child: _buildWelcomeCard(),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomeCard() {
    final l10n = context.l10n;

    return Container(
      padding: const EdgeInsets.fromLTRB(22, 18, 22, 24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.surfaceContainerLowest,
            Color(0xFFF3F5FF),
          ],
        ),
        borderRadius: BorderRadius.circular(32),
        border: Border.all(
          color: Colors.white,
          width: 2.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.white.withOpacity(0.95),
            offset: const Offset(-3, -3),
            blurRadius: 8,
          ),
          BoxShadow(
            color: AppColors.primary.withOpacity(0.18),
            offset: const Offset(0, 18),
            blurRadius: 36,
            spreadRadius: -6,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Top row: welcome pill + compact language toggle + quick close pod
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primaryFixed,
                    borderRadius: BorderRadius.circular(9999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.auto_awesome_rounded,
                        size: 14,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 5),
                      Flexible(
                        child: Text(
                          l10n.welcomeBadge,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.labelSm.copyWith(
                            color: AppColors.onPrimaryFixed,
                            fontWeight: FontWeight.w800,
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 6),
              const LanguageToggleButton(),
              const SizedBox(width: 6),
              ClayBouncingButton.icon(
                icon: const Icon(
                  Icons.close_rounded,
                  size: 18,
                  color: AppColors.outline,
                ),
                size: 36,
                backgroundColor: AppColors.surfaceContainerLow,
                shadowColor: AppColors.outline,
                onTap: _handleDismiss,
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Soft pastel circular stage behind Pip (interactive on tap!)
          Container(
            width: 164,
            height: 164,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const RadialGradient(
                colors: [
                  AppColors.softLilac,
                  AppColors.babyBlue,
                ],
              ),
              border: Border.all(
                color: Colors.white,
                width: 3.0,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.14),
                  offset: const Offset(0, 10),
                  blurRadius: 20,
                  spreadRadius: -4,
                ),
              ],
            ),
            child: Center(
              child: StitchMascot(
                size: 132,
                onTap: () {
                  setState(() {
                    _cheerIndex = (_cheerIndex + 1) % l10n.mascotCheers.length;
                  });
                },
              ),
            ),
          ),
          const SizedBox(height: 10),
          // Friendly reactive speech/hint pill when Pip is tapped
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 260),
            transitionBuilder: (child, anim) => FadeTransition(
              opacity: anim,
              child: ScaleTransition(scale: anim, child: child),
            ),
            child: Container(
              key: ValueKey('pip_cheer_$_cheerIndex'),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: _cheerIndex >= 0
                    ? AppColors.tertiaryFixed.withOpacity(0.8)
                    : AppColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(9999),
                border: Border.all(
                  color: Colors.white,
                  width: 1.2,
                ),
              ),
              child: Text(
                _cheerIndex >= 0
                    ? l10n.mascotCheers[_cheerIndex]
                    : l10n.mascotTapHint,
                style: AppTypography.labelSm.copyWith(
                  color: _cheerIndex >= 0
                      ? AppColors.onTertiaryFixed
                      : AppColors.primary,
                  fontWeight: FontWeight.w800,
                  fontSize: 11,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            l10n.welcomeTitle,
            textAlign: TextAlign.center,
            style: AppTypography.headlineLg.copyWith(
              fontWeight: FontWeight.w800,
              color: AppColors.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.welcomeSubtitle,
            textAlign: TextAlign.center,
            style: AppTypography.bodyMd.copyWith(
              color: AppColors.onSurfaceVariant,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 18),
          // Gentle focus reassurance pills
          Wrap(
            spacing: 8,
            runSpacing: 6,
            alignment: WrapAlignment.center,
            children: [
              _buildInfoChip(
                icon: Icons.spa_rounded,
                label: l10n.calmPaceChip,
                bgColor: AppColors.gentleMint,
                fgColor: const Color(0xFF065F46),
              ),
              _buildInfoChip(
                icon: Icons.star_rounded,
                label: l10n.earnStarsChip,
                bgColor: AppColors.tertiaryFixed,
                fgColor: AppColors.onTertiaryFixed,
              ),
            ],
          ),
          const SizedBox(height: 22),
          // Primary tactile continue CTA
          ClayBouncingButton.primary(
            onTap: _handleDismiss,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  l10n.letsExploreCta,
                  style: AppTypography.headlineSm.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.rocket_launch_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoChip({
    required IconData icon,
    required String label,
    required Color bgColor,
    required Color fgColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(9999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: fgColor),
          const SizedBox(width: 4),
          Text(
            label,
            style: AppTypography.labelSm.copyWith(
              color: fgColor,
              fontWeight: FontWeight.w800,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}
