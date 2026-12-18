import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/constants/neurodiverse_curves.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/ambient_playful_background.dart';
import '../../../core/widgets/clay_bouncing_button.dart';
import '../../../core/widgets/gentle_floating_widget.dart';
import '../../../core/widgets/language_toggle_button.dart';
import '../../../core/widgets/stitch_mascot.dart';
import '../../../models/user_progress_state.dart';
import '../../navigation/presentation/main_navigation_screen.dart';

/// Dedicated Welcome Screen shown when the app opens.
/// Features an expressive animated mascot ("Pip") with smooth scale-in and
/// gentle bobbing/breathing motion, surrounded by soft pastel clay badges,
/// EN/AR language switching (with RTL/LTR support), and a snappy continue CTA.
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with TickerProviderStateMixin {
  late final AnimationController _entryController;
  late final AnimationController _haloController;

  late final Animation<double> _headerFade;
  late final Animation<double> _mascotScale;
  late final Animation<double> _mascotFade;
  late final Animation<Offset> _textSlide;
  late final Animation<double> _textFade;
  late final Animation<Offset> _ctaSlide;
  late final Animation<double> _ctaFade;

  int _cheerIndex = -1;
  bool _isNavigating = false;

  @override
  void initState() {
    super.initState();
    _entryController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 950),
    );

    _haloController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3200),
    )..repeat(reverse: true);

    _headerFade = CurvedAnimation(
      parent: _entryController,
      curve: const Interval(0.0, 0.45, curve: Curves.easeOut),
    );

    _mascotScale = Tween<double>(begin: 0.72, end: 1.0).animate(
      CurvedAnimation(
        parent: _entryController,
        curve: const Interval(0.05, 0.70, curve: Curves.easeOutBack),
      ),
    );

    _mascotFade = CurvedAnimation(
      parent: _entryController,
      curve: const Interval(0.05, 0.50, curve: Curves.easeOut),
    );

    _textSlide = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entryController,
        curve: const Interval(0.32, 0.80, curve: Curves.easeOutCubic),
      ),
    );

    _textFade = CurvedAnimation(
      parent: _entryController,
      curve: const Interval(0.32, 0.78, curve: Curves.easeOut),
    );

    _ctaSlide = Tween<Offset>(
      begin: const Offset(0, 0.12),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entryController,
        curve: const Interval(0.48, 1.0, curve: Curves.easeOutCubic),
      ),
    );

    _ctaFade = CurvedAnimation(
      parent: _entryController,
      curve: const Interval(0.48, 0.96, curve: Curves.easeOut),
    );

    _entryController.forward();
  }

  @override
  void dispose() {
    _entryController.dispose();
    _haloController.dispose();
    super.dispose();
  }

  void _enterApp() {
    if (_isNavigating) return;
    _isNavigating = true;
    HapticFeedback.lightImpact();

    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 380),
        pageBuilder: (context, animation, secondaryAnimation) {
          return const MainNavigationScreen(showWelcomeOnLaunch: false);
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final curved = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          );
          return FadeTransition(
            opacity: curved,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.03),
                end: Offset.zero,
              ).animate(curved),
              child: child,
            ),
          );
        },
      ),
    );
  }

  void _cycleMascotCheer(AppLocalizations l10n) {
    setState(() {
      _cheerIndex = (_cheerIndex + 1) % l10n.mascotCheers.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: userProgressState,
      builder: (context, _) {
        final l10n = context.l10n;

        return Scaffold(
          backgroundColor: AppColors.background,
          body: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFF3F2FF),
                  AppColors.background,
                  Color(0xFFEEF6FF),
                ],
              ),
            ),
            child: AmbientPlayfulBackground(
              primaryTint: AppColors.primaryFixed,
              secondaryTint: AppColors.secondaryFixed,
              child: SafeArea(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 16,
                      ),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: (constraints.maxHeight - 32).clamp(0.0, double.infinity),
                        ),
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 420),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // Top bar: welcome explorer pill + EN/AR toggle
                                FadeTransition(
                                  opacity: _headerFade,
                                  child: _buildTopBar(l10n),
                                ),
                                const SizedBox(height: 18),

                                // Centerpiece: Mascot hero + surrounding floating badges
                                _buildMascotHeroStage(l10n),
                                const SizedBox(height: 14),

                                // Reactive speech / tap prompt pill
                                _buildCheerPill(l10n),
                                const SizedBox(height: 16),

                                // Greeting headline & calm subtitle
                                FadeTransition(
                                  opacity: _textFade,
                                  child: SlideTransition(
                                    position: _textSlide,
                                    child: _buildGreetingText(l10n),
                                  ),
                                ),
                                const SizedBox(height: 16),

                                // Rounded sensory reassurance chips
                                FadeTransition(
                                  opacity: _textFade,
                                  child: _buildHighlightChips(l10n),
                                ),
                                const SizedBox(height: 24),

                                // Clear primary Start / Explore CTA
                                FadeTransition(
                                  opacity: _ctaFade,
                                  child: SlideTransition(
                                    position: _ctaSlide,
                                    child: _buildStartButton(l10n),
                                  ),
                                ),
                                const SizedBox(height: 8),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTopBar(AppLocalizations l10n) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLowest.withOpacity(0.92),
              borderRadius: BorderRadius.circular(9999),
              border: Border.all(
                color: AppColors.primaryFixed,
                width: 1.4,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.08),
                  offset: const Offset(0, 4),
                  blurRadius: 10,
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const GentleFloatingWidget(
                  amplitude: 1.4,
                  enableBreathing: true,
                  child: Icon(
                    Icons.auto_awesome_rounded,
                    size: 15,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    l10n.welcomeBadge,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.labelSm.copyWith(
                      color: AppColors.onPrimaryFixed,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
        const LanguageToggleButton(),
      ],
    );
  }

  Widget _buildMascotHeroStage(AppLocalizations l10n) {
    return SizedBox(
      width: 310,
      height: 256,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          // Soft breathing pastel & purple halo rings behind Pip
          AnimatedBuilder(
            animation: _haloController,
            builder: (context, _) {
              final calmFactor = userProgressState.calmMode ? 0.55 : 1.0;
              final wave = math.sin(_haloController.value * math.pi);
              final outerScale = 1.0 + (wave * 0.045 * calmFactor);

              return Transform.scale(
                scale: outerScale,
                child: Container(
                  width: 214,
                  height: 214,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        AppColors.primaryFixed.withOpacity(0.75),
                        AppColors.secondaryFixed.withOpacity(0.40),
                        AppColors.primary.withOpacity(0.0),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),

          // Inner clay pastel orb housing Pip
          FadeTransition(
            opacity: _mascotFade,
            child: ScaleTransition(
              scale: _mascotScale,
              child: Container(
                width: 184,
                height: 184,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.white,
                      AppColors.softLilac,
                      AppColors.babyBlue,
                    ],
                  ),
                  border: Border.all(
                    color: Colors.white,
                    width: 3.2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.white.withOpacity(0.95),
                      offset: const Offset(-3, -3),
                      blurRadius: 8,
                    ),
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.18),
                      offset: const Offset(0, 16),
                      blurRadius: 30,
                      spreadRadius: -4,
                    ),
                  ],
                ),
                child: Center(
                  child: StitchMascot(
                    size: 146,
                    onTap: () => _cycleMascotCheer(l10n),
                  ),
                ),
              ),
            ),
          ),

          // 4 surrounding floating clay badges (RTL-aware with PositionedDirectional)
          PositionedDirectional(
            top: 12,
            start: 10,
            child: _buildSurroundingBadge(
              intervalStart: 0.22,
              phaseOffset: 0.0,
              icon: Icons.star_rounded,
              iconColor: AppColors.tertiaryStar,
              bgColor: AppColors.tertiaryFixed,
              onTap: () => _cycleMascotCheer(l10n),
            ),
          ),
          PositionedDirectional(
            top: 18,
            end: 8,
            child: _buildSurroundingBadge(
              intervalStart: 0.32,
              phaseOffset: 0.25,
              icon: Icons.spa_rounded,
              iconColor: const Color(0xFF059669),
              bgColor: AppColors.gentleMint,
              onTap: () => _cycleMascotCheer(l10n),
            ),
          ),
          PositionedDirectional(
            bottom: 18,
            start: 14,
            child: _buildSurroundingBadge(
              intervalStart: 0.42,
              phaseOffset: 0.52,
              icon: Icons.extension_rounded,
              iconColor: AppColors.primary,
              bgColor: AppColors.primaryFixed,
              onTap: () => _cycleMascotCheer(l10n),
            ),
          ),
          PositionedDirectional(
            bottom: 12,
            end: 14,
            child: _buildSurroundingBadge(
              intervalStart: 0.52,
              phaseOffset: 0.78,
              icon: Icons.rocket_launch_rounded,
              iconColor: AppColors.secondary,
              bgColor: AppColors.secondaryFixed,
              onTap: () => _cycleMascotCheer(l10n),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSurroundingBadge({
    required double intervalStart,
    required double phaseOffset,
    required IconData icon,
    required Color iconColor,
    required Color bgColor,
    required VoidCallback onTap,
  }) {
    final end = (intervalStart + 0.42).clamp(0.0, 1.0);
    final popScale = Tween<double>(begin: 0.4, end: 1.0).animate(
      CurvedAnimation(
        parent: _entryController,
        curve: Interval(intervalStart, end, curve: Curves.easeOutBack),
      ),
    );
    final fade = CurvedAnimation(
      parent: _entryController,
      curve: Interval(intervalStart, (intervalStart + 0.30).clamp(0.0, 1.0)),
    );

    return FadeTransition(
      opacity: fade,
      child: ScaleTransition(
        scale: popScale,
        child: GentleFloatingWidget(
          amplitude: 3.2,
          phaseOffset: phaseOffset,
          enableBreathing: true,
          child: ClayBouncingButton.icon(
            icon: Icon(icon, color: iconColor, size: 22),
            size: 48,
            backgroundColor: bgColor,
            shadowColor: iconColor,
            onTap: onTap,
          ),
        ),
      ),
    );
  }

  Widget _buildCheerPill(AppLocalizations l10n) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 260),
      transitionBuilder: (child, anim) => FadeTransition(
        opacity: anim,
        child: ScaleTransition(scale: anim, child: child),
      ),
      child: Container(
        key: ValueKey('welcome_cheer_$_cheerIndex'),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: _cheerIndex >= 0
              ? AppColors.tertiaryFixed.withOpacity(0.9)
              : AppColors.surfaceContainerLowest.withOpacity(0.9),
          borderRadius: BorderRadius.circular(9999),
          border: Border.all(
            color: Colors.white,
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.08),
              offset: const Offset(0, 4),
              blurRadius: 10,
            ),
          ],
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
          ),
        ),
      ),
    );
  }

  Widget _buildGreetingText(AppLocalizations l10n) {
    return Column(
      children: [
        Text(
          l10n.welcomeTitle,
          textAlign: TextAlign.center,
          style: AppTypography.headlineXlMobile.copyWith(
            fontSize: 28,
            fontWeight: FontWeight.w800,
            color: AppColors.onSurface,
          ),
        ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            l10n.welcomeSubtitle,
            textAlign: TextAlign.center,
            style: AppTypography.bodyLg.copyWith(
              color: AppColors.onSurfaceVariant,
              fontSize: 15,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHighlightChips(AppLocalizations l10n) {
    return Wrap(
      spacing: 10,
      runSpacing: 8,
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
        _buildInfoChip(
          icon: Icons.explore_rounded,
          label: l10n.adventurePath,
          bgColor: AppColors.primaryFixed,
          fgColor: AppColors.onPrimaryFixed,
        ),
      ],
    );
  }

  Widget _buildInfoChip({
    required IconData icon,
    required String label,
    required Color bgColor,
    required Color fgColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(9999),
        border: Border.all(
          color: Colors.white.withOpacity(0.85),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            offset: const Offset(0, 3),
            blurRadius: 6,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: fgColor),
          const SizedBox(width: 5),
          Text(
            label,
            style: AppTypography.labelSm.copyWith(
              color: fgColor,
              fontWeight: FontWeight.w800,
              fontSize: 11.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStartButton(AppLocalizations l10n) {
    return ClayBouncingButton.primary(
      onTap: _enterApp,
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            l10n.letsExploreCta,
            style: AppTypography.headlineSm.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 17,
            ),
          ),
          const SizedBox(width: 10),
          const GentleFloatingWidget(
            amplitude: 1.5,
            duration: NeurodiverseCurves.mascotCycleDuration,
            child: Icon(
              Icons.rocket_launch_rounded,
              color: Colors.white,
              size: 22,
            ),
          ),
        ],
      ),
    );
  }
}
