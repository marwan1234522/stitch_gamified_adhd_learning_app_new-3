import 'package:flutter/material.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/ambient_playful_background.dart';
import '../../../../core/widgets/chunky_progress_bar.dart';
import '../../../../core/widgets/clay_bouncing_button.dart';
import '../../../../core/widgets/clay_card.dart';
import '../../../../core/widgets/confetti_celebration.dart';
import '../../../../core/widgets/gentle_floating_widget.dart';
import '../../../../core/widgets/sensory_image.dart';
import '../../../../core/widgets/staggered_entrance.dart';
import '../../../../core/widgets/star_counter_chip.dart';
import '../../../../models/user_progress_state.dart';
import 'widgets/gift_box_dialog.dart';

/// Screen 4: Rewards & Celebration (Celebration Rewards Profile)
/// Follows tactile_clay_pastel tokens and celebration_rewards_profile HTML/mockup.
class CelebrationRewardsScreen extends StatefulWidget {
  final VoidCallback? onBack;
  final bool isActive;

  const CelebrationRewardsScreen({
    super.key,
    this.onBack,
    this.isActive = true,
  });

  @override
  State<CelebrationRewardsScreen> createState() =>
      _CelebrationRewardsScreenState();
}

class _CelebrationRewardsScreenState extends State<CelebrationRewardsScreen> {
  bool _heroSparkleActive = false;

  void _triggerHeroSparkle() {
    setState(() => _heroSparkleActive = true);
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) setState(() => _heroSparkleActive = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: userProgressState,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: AppColors.background,
          body: AmbientPlayfulBackground(
            primaryTint: AppColors.warmApricot,
            secondaryTint: AppColors.softLilac,
            child: SafeArea(
              bottom: false,
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 110),
                physics: const BouncingScrollPhysics(),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 440),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _buildHeader(context),
                        const SizedBox(height: 18),
                        StaggeredEntrance(
                          index: 0,
                          isActive: widget.isActive,
                          child: _buildHeroCelebrationCard(context),
                        ),
                        const SizedBox(height: 20),
                        StaggeredEntrance(
                          index: 1,
                          isActive: widget.isActive,
                          child: _buildProgressStatsBento(),
                        ),
                        const SizedBox(height: 20),
                        StaggeredEntrance(
                          index: 2,
                          isActive: widget.isActive,
                          child: _buildBadgesGrid(context),
                        ),
                        const SizedBox(height: 20),
                        StaggeredEntrance(
                          index: 3,
                          isActive: widget.isActive,
                          child: _buildWeeklyChallengeCard(context),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        ClayBouncingButton.icon(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: AppColors.onSurface,
            size: 20,
          ),
          backgroundColor: AppColors.surfaceContainerLowest,
          shadowColor: AppColors.outline,
          size: 44,
          onTap: widget.onBack ??
              () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      context.l10n.rewardsSavedSnack,
                      style: AppTypography.labelMd.copyWith(color: Colors.white),
                    ),
                    backgroundColor: AppColors.primary,
                    duration: const Duration(seconds: 1),
                  ),
                );
              },
        ),
        Text(
          context.l10n.rewardsHubTitle,
          style: AppTypography.headlineSm.copyWith(
            fontWeight: FontWeight.w800,
            fontSize: 18,
          ),
        ),
        StarCounterChip(stars: userProgressState.stars),
      ],
    );
  }

  Widget _buildHeroCelebrationCard(BuildContext context) {
    return ConfettiCelebration(
      isPlaying: _heroSparkleActive,
      child: GestureDetector(
        onTap: _triggerHeroSparkle,
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerHighest.withOpacity(0.6),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
              color: Colors.white.withOpacity(0.7),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.white.withOpacity(0.95),
                offset: const Offset(-2, -3),
                blurRadius: 5,
              ),
              BoxShadow(
                color: AppColors.primary.withOpacity(0.12),
                offset: const Offset(0, 12),
                blurRadius: 24,
                spreadRadius: -4,
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceContainerLowest,
                            borderRadius: BorderRadius.circular(9999),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.04),
                                offset: const Offset(0, 1),
                                blurRadius: 3,
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.celebration_rounded,
                                size: 14,
                                color: AppColors.primary,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                context.l10n.levelComplete,
                                style: AppTypography.labelSm.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          context.l10n.heroStarTitle,
                          style: AppTypography.headlineXlMobile.copyWith(
                            fontWeight: FontWeight.w800,
                            color: AppColors.onSurface,
                            height: 1.15,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          context.l10n.heroStarSub,
                          style: AppTypography.bodyMd.copyWith(
                            color: AppColors.onSurfaceVariant,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Floating 3D Mascot Trophy Girl
                  const GentleFloatingWidget(
                    amplitude: 4.0,
                    enableBreathing: true,
                    child: SizedBox(
                      width: 110,
                      height: 110,
                      child: SensoryImage(
                        assetPath: AppAssets.trophyGirl,
                        fallbackIcon: Icons.emoji_events_rounded,
                        fallbackColor: AppColors.tertiaryStar,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              // Sparkle XP bar
              Container(
                padding: const EdgeInsets.only(top: 10),
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(
                      color: AppColors.surfaceContainer.withOpacity(0.7),
                      width: 1.2,
                    ),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          const Icon(
                            Icons.auto_awesome_rounded,
                            size: 16,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              context.l10n.dailyDopamineBoost,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.labelSm.copyWith(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '+50 XP',
                      style: AppTypography.labelSm.copyWith(
                        color: AppColors.onSurface,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressStatsBento() {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
          child: Text(
            l10n.yourProgress,
            style: AppTypography.headlineSm.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        ClayCard(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
          radius: 24,
          child: Row(
            children: [
              _buildStatColumn(
                title: l10n.statLessonsCompleted,
                count: '${userProgressState.lessonsCompleted}',
                icon: Icons.menu_book_rounded,
                iconBg: AppColors.primaryFixed,
                iconColor: AppColors.primary,
              ),
              Container(
                width: 1.2,
                height: 70,
                color: AppColors.surfaceContainer,
              ),
              _buildStatColumn(
                title: l10n.statCurrentStreak,
                count: l10n.statDays(userProgressState.streakDays),
                icon: Icons.local_fire_department_rounded,
                iconBg: AppColors.tertiaryFixed,
                iconColor: const Color(0xFFD97706),
                isStreak: true,
              ),
              Container(
                width: 1.2,
                height: 70,
                color: AppColors.surfaceContainer,
              ),
              _buildStatColumn(
                title: l10n.statBadgesEarned,
                count: '${userProgressState.badgesEarned}',
                icon: Icons.military_tech_rounded,
                iconBg: AppColors.secondaryFixed,
                iconColor: AppColors.secondary,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatColumn({
    required String title,
    required String count,
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    bool isStreak = false,
  }) {
    return Expanded(
      child: Column(
        children: [
          SizedBox(
            height: 32,
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: AppTypography.labelSm.copyWith(
                color: AppColors.onSurfaceVariant,
                fontSize: 11,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: iconBg,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  offset: const Offset(0, 3),
                  blurRadius: 6,
                ),
              ],
            ),
            child: Center(
              child: Icon(
                icon,
                color: iconColor,
                size: 22,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            count,
            style: AppTypography.headlineLg.copyWith(
              fontWeight: FontWeight.w800,
              fontSize: isStreak ? 18 : 22,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBadgesGrid(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 4),
              child: Text(
                l10n.badgesSection,
                style: AppTypography.headlineSm.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      l10n.allBadgesSnack,
                      style: AppTypography.labelMd.copyWith(color: Colors.white),
                    ),
                    backgroundColor: AppColors.primary,
                  ),
                );
              },
              child: Text(
                l10n.seeAll,
                style: AppTypography.labelMd.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildBadgeItem(
              title: l10n.badgeFirstSteps,
              icon: Icons.pets_rounded,
              bgColor: AppColors.primaryFixedDim.withOpacity(0.4),
              tokenColor: AppColors.primary,
              iconColor: Colors.white,
              floatPhase: 0.0,
            ),
            _buildBadgeItem(
              title: l10n.badgeMathGenius,
              customText: '123',
              bgColor: AppColors.tertiaryFixed.withOpacity(0.4),
              tokenColor: AppColors.tertiaryFixedDim,
              iconColor: AppColors.onTertiaryFixed,
              floatPhase: 0.25,
            ),
            _buildBadgeItem(
              title: l10n.badgeScienceStar,
              icon: Icons.science_rounded,
              bgColor: AppColors.secondaryFixed.withOpacity(0.4),
              tokenColor: AppColors.secondaryContainer,
              iconColor: AppColors.onSecondaryContainer,
              floatPhase: 0.50,
            ),
            _buildBadgeItem(
              title: l10n.badgeStoryLover,
              icon: Icons.auto_stories_rounded,
              bgColor: AppColors.surfaceContainerHigh,
              tokenColor: AppColors.primaryContainer,
              iconColor: Colors.white,
              floatPhase: 0.75,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBadgeItem({
    required String title,
    IconData? icon,
    String? customText,
    required Color bgColor,
    required Color tokenColor,
    required Color iconColor,
    double floatPhase = 0.0,
  }) {
    return Expanded(
      child: ClayBouncingButton(
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                context.l10n.badgeUnlockedSnack(title),
                style: AppTypography.labelMd.copyWith(color: Colors.white),
              ),
              backgroundColor: AppColors.primary,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              duration: const Duration(seconds: 1),
            ),
          );
        },
        child: Column(
          children: [
            GentleFloatingWidget(
              amplitude: 2.0,
              phaseOffset: floatPhase,
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 62,
                    height: 62,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: bgColor,
                      border: Border.all(color: Colors.white, width: 2.0),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withOpacity(0.12),
                          offset: const Offset(0, 6),
                          blurRadius: 12,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: tokenColor,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              offset: const Offset(0, 2),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                        child: Center(
                          child: icon != null
                              ? Icon(icon, color: iconColor, size: 22)
                              : Text(
                                  customText ?? '',
                                  style: AppTypography.headlineSm.copyWith(
                                    color: iconColor,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 14,
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ),
                  // Golden checkmark badge
                  Positioned(
                    bottom: -3,
                    child: Container(
                      width: 16,
                      height: 16,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFFBBF24),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.check_rounded,
                          color: Color(0xFF78350F),
                          size: 11,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTypography.labelSm.copyWith(
                color: AppColors.onSurface,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWeeklyChallengeCard(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
          child: Text(
            l10n.weeklyChallenge,
            style: AppTypography.headlineSm.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        ClayCard(
          padding: const EdgeInsets.all(16),
          radius: 24,
          child: Row(
            children: [
              // Friendly Floating 3D Green Creature
              const GentleFloatingWidget(
                amplitude: 2.8,
                phaseOffset: 0.35,
                child: SizedBox(
                  width: 54,
                  height: 54,
                  child: SensoryImage(
                    assetPath: AppAssets.greenCompanion,
                    fallbackIcon: Icons.pets_rounded,
                    fallbackColor: AppColors.gentleMint,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Challenge Info & Slider
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            l10n.weeklyGoalText,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.headlineSm.copyWith(
                              fontWeight: FontWeight.w800,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        Text(
                          '${userProgressState.weeklyLessonsDone}/${userProgressState.weeklyLessonsTarget}',
                          style: AppTypography.labelSm.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ChunkyProgressBar(
                      progress: userProgressState.weeklyProgress,
                      height: 12,
                      barColor: AppColors.primaryContainer,
                      trackColor: AppColors.surfaceContainer,
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(
                          Icons.eco_rounded,
                          size: 13,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            l10n.weeklyCalmHint,
                            style: AppTypography.bodyMd.copyWith(
                              fontSize: 11,
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              // 3D Pink Gift Box with gentle floating & ping badge
              GentleFloatingWidget(
                amplitude: 2.5,
                phaseOffset: 0.6,
                enableBreathing: true,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    ClayBouncingButton(
                      onTap: () => GiftBoxDialog.show(context),
                      child: Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFFB7185), Color(0xFFF43F5E)],
                          ),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.white, width: 2.0),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFF43F5E).withOpacity(0.3),
                              offset: const Offset(0, 4),
                              blurRadius: 10,
                            ),
                          ],
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.redeem_rounded,
                            color: Colors.white,
                            size: 22,
                          ),
                        ),
                      ),
                    ),
                    PositionedDirectional(
                      top: -3,
                      end: -3,
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFFF59E0B),
                          border: Border.all(color: Colors.white, width: 1.5),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
