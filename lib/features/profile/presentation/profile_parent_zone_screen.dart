import 'package:flutter/material.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/clay_decorations.dart';
import '../../../../core/widgets/ambient_playful_background.dart';
import '../../../../core/widgets/chunky_progress_bar.dart';
import '../../../../core/widgets/clay_bouncing_button.dart';
import '../../../../core/widgets/clay_card.dart';
import '../../../../core/widgets/gentle_floating_widget.dart';
import '../../../../core/widgets/language_toggle_button.dart';
import '../../../../core/widgets/sensory_image.dart';
import '../../../../core/widgets/staggered_entrance.dart';
import '../../../../models/user_progress_state.dart';
import 'widgets/parental_gate_dialog.dart';

/// Screen 5: Profile & Parent Zone (Explorer Profile & Sensory Preferences)
/// Follows tactile_clay_pastel tokens and profile_parent_zone HTML/mockup.
class ProfileParentZoneScreen extends StatefulWidget {
  final VoidCallback? onBack;
  final bool isActive;

  const ProfileParentZoneScreen({
    super.key,
    this.onBack,
    this.isActive = true,
  });

  @override
  State<ProfileParentZoneScreen> createState() =>
      _ProfileParentZoneScreenState();
}

class _ProfileParentZoneScreenState extends State<ProfileParentZoneScreen> {
  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: userProgressState,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: AppColors.background,
          body: AmbientPlayfulBackground(
            primaryTint: AppColors.softLilac,
            secondaryTint: AppColors.babyBlue,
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
                          child: _buildHeroProfileCard(context),
                        ),
                        const SizedBox(height: 18),
                        StaggeredEntrance(
                          index: 1,
                          isActive: widget.isActive,
                          child: _buildQuickStatsTrio(),
                        ),
                        const SizedBox(height: 18),
                        StaggeredEntrance(
                          index: 2,
                          isActive: widget.isActive,
                          child: const LanguageSelectorCard(),
                        ),
                        const SizedBox(height: 18),
                        StaggeredEntrance(
                          index: 3,
                          isActive: widget.isActive,
                          child: _buildSensoryPreferencesSection(),
                        ),
                        const SizedBox(height: 18),
                        StaggeredEntrance(
                          index: 4,
                          isActive: widget.isActive,
                          child: _buildParentalGateCard(context),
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
            Icons.arrow_back_rounded,
            color: AppColors.primary,
            size: 22,
          ),
          backgroundColor: AppColors.surfaceContainerLowest,
          shadowColor: AppColors.primary,
          size: 44,
          onTap: widget.onBack ??
              () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      context.l10n.profileActiveSnack,
                      style: AppTypography.labelMd.copyWith(color: Colors.white),
                    ),
                    backgroundColor: AppColors.primary,
                    duration: const Duration(seconds: 1),
                  ),
                );
              },
        ),
        Expanded(
          child: Text(
            context.l10n.profileTitle,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.headlineSm.copyWith(
              fontWeight: FontWeight.w800,
              fontSize: 18,
            ),
          ),
        ),
        ClayBouncingButton.icon(
          icon: const Icon(
            Icons.settings_rounded,
            color: AppColors.outline,
            size: 22,
          ),
          backgroundColor: AppColors.surfaceContainerLowest,
          shadowColor: AppColors.outline,
          size: 44,
          onTap: () => ParentalGateDialog.show(context),
        ),
      ],
    );
  }

  Widget _buildHeroProfileCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white,
            Color(0xFFF0F4FF),
          ],
        ),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: AppColors.surfaceContainerLowest,
          width: 2.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.white,
            offset: const Offset(-2, -3),
            blurRadius: 6,
          ),
          BoxShadow(
            color: AppColors.primary.withOpacity(0.12),
            offset: const Offset(0, 16),
            blurRadius: 32,
            spreadRadius: -8,
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              // Floating 3D Kid Explorer Avatar with Level 2 Badge
              GentleFloatingWidget(
                amplitude: 2.5,
                enableBreathing: true,
                child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 84,
                    height: 84,
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        colors: [
                          AppColors.primary,
                          AppColors.secondaryContainer,
                          AppColors.primaryFixed,
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withOpacity(0.2),
                          offset: const Offset(0, 8),
                          blurRadius: 20,
                        ),
                      ],
                    ),
                    child: ClipOval(
                      child: SensoryImage(
                        assetPath: AppAssets.explorerHeadphones,
                        fallbackIcon: Icons.face_rounded,
                        fallbackColor: AppColors.primary,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  PositionedDirectional(
                    bottom: -2,
                    end: -2,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppColors.tertiaryFixed,
                        borderRadius: BorderRadius.circular(9999),
                        border: Border.all(color: Colors.white, width: 2.0),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            offset: const Offset(0, 2),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.stars_rounded,
                            size: 13,
                            color: AppColors.tertiary,
                          ),
                          const SizedBox(width: 2),
                          Text(
                            '2',
                            style: AppTypography.labelSm.copyWith(
                              color: AppColors.onTertiaryFixed,
                              fontWeight: FontWeight.w800,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              ),
              const SizedBox(width: 16),
              // Name & Explorer Title
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.explorerName,
                      style: AppTypography.headlineLg.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.primaryFixed,
                        borderRadius: BorderRadius.circular(9999),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.explore_rounded,
                            size: 13,
                            color: AppColors.onPrimaryFixed,
                          ),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              context.l10n.level2Badge,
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
                    const SizedBox(height: 4),
                    Text(
                      context.l10n.dailyStreakMaster,
                      style: AppTypography.bodyMd.copyWith(
                        color: AppColors.outline,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          // XP Progress Track
          Container(
            padding: const EdgeInsets.only(top: 14),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: AppColors.surfaceContainer.withOpacity(0.7),
                  width: 1.2,
                ),
              ),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.bolt_rounded,
                          size: 16,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          context.l10n.focusEnergyXp,
                          style: AppTypography.labelSm.copyWith(
                            color: AppColors.onSurfaceVariant,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        context.l10n.xpToLevel3(
                          userProgressState.xp,
                          userProgressState.xpTarget,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.labelSm.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ChunkyProgressBar(
                  progress: userProgressState.xp / userProgressState.xpTarget,
                  height: 15,
                  barColor: AppColors.primary,
                  trackColor: AppColors.surfaceContainer,
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      context.l10n.level2Label,
                      style: AppTypography.labelSm.copyWith(
                        color: AppColors.outline,
                        fontSize: 11,
                      ),
                    ),
                    Flexible(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: Text(
                              context.l10n.nextSpaceCadet,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.labelSm.copyWith(
                                color: AppColors.primary,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.lock_rounded,
                            size: 12,
                            color: AppColors.primary,
                          ),
                        ],
                      ),
                    ),
                    Text(
                      context.l10n.level3Label,
                      style: AppTypography.labelSm.copyWith(
                        color: AppColors.outline,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStatsTrio() {
    final l10n = context.l10n;
    return Row(
      children: [
        // Total Stars
        Expanded(
          child: _buildTrioPod(
            title: l10n.totalStarsLabel,
            value: '${userProgressState.stars}',
            icon: Icons.hotel_class_rounded,
            iconColor: AppColors.tertiary,
            iconBg: AppColors.tertiaryFixed,
            cardBg: const Color(0xFFFFF9E6),
            borderColor: AppColors.tertiaryFixed.withOpacity(0.6),
            textColor: AppColors.onTertiaryFixed,
          ),
        ),
        const SizedBox(width: 10),
        // Streak
        Expanded(
          child: _buildTrioPod(
            title: l10n.streakLabel,
            value: l10n.streakDaysCap(userProgressState.streakDays),
            icon: Icons.local_fire_department_rounded,
            iconColor: const Color(0xFFD9531E),
            iconBg: const Color(0xFFFFE3D1),
            cardBg: const Color(0xFFFFF4ED),
            borderColor: const Color(0xFFFFD8C4),
            textColor: const Color(0xFF94310A),
          ),
        ),
        const SizedBox(width: 10),
        // Quests Won
        Expanded(
          child: _buildTrioPod(
            title: l10n.questsWonLabel,
            value: '${userProgressState.lessonsCompleted}',
            icon: Icons.emoji_events_rounded,
            iconColor: AppColors.primary,
            iconBg: AppColors.primaryFixed,
            cardBg: const Color(0xFFF7F6FF),
            borderColor: AppColors.primaryFixed,
            textColor: AppColors.onPrimaryFixed,
          ),
        ),
      ],
    );
  }

  Widget _buildTrioPod({
    required String title,
    required String value,
    required IconData icon,
    required Color iconColor,
    required Color iconBg,
    required Color cardBg,
    required Color borderColor,
    required Color textColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: iconColor.withOpacity(0.08),
            offset: const Offset(0, 6),
            blurRadius: 14,
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: iconBg,
            ),
            child: Center(
              child: Icon(icon, color: iconColor, size: 20),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: AppTypography.headlineSm.copyWith(
              color: textColor,
              fontWeight: FontWeight.w800,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            title,
            style: AppTypography.labelSm.copyWith(
              color: iconColor,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSensoryPreferencesSection() {
    final l10n = context.l10n;
    return ClayCard(
      padding: const EdgeInsets.all(20),
      radius: 26,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primaryFixed,
                ),
                child: const Center(
                  child: Icon(
                    Icons.headphones_rounded,
                    color: AppColors.primary,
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
                      l10n.sensoryPrefsTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.headlineSm.copyWith(
                        fontWeight: FontWeight.w800,
                        fontSize: 15,
                      ),
                    ),
                    Text(
                      l10n.sensoryPrefsSub,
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
          const SizedBox(height: 16),
          // Toggle 1: Calm Mode
          _buildToggleRow(
            title: l10n.calmModeTitle,
            subtitle: l10n.calmModeSub,
            value: userProgressState.calmMode,
            onChanged: (val) => userProgressState.toggleCalmMode(val),
          ),
          const Divider(height: 20, color: AppColors.surfaceContainer),
          // Toggle 2: Background Zen Sounds
          _buildToggleRow(
            title: l10n.zenSoundsTitle,
            subtitle: l10n.zenSoundsSub,
            value: userProgressState.backgroundZenSounds,
            onChanged: (val) => userProgressState.toggleZenSounds(val),
          ),
          const Divider(height: 20, color: AppColors.surfaceContainer),
          // Break reminder interval
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    const Icon(
                      Icons.timer_rounded,
                      size: 18,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        l10n.takeBreakEvery,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.labelMd.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.primaryFixed,
                  borderRadius: BorderRadius.circular(9999),
                ),
                child: Text(
                  l10n.recommended,
                  style: AppTypography.labelSm.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w800,
                    fontSize: 10,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [10, 15, 20].map((mins) {
              final isSelected = userProgressState.breakReminderMinutes == mins;
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ClayBouncingButton(
                    onTap: () => userProgressState.setBreakReminder(mins),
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
                              BoxShadow(
                                color: AppColors.primary.withOpacity(0.3),
                                offset: const Offset(0, 4),
                                blurRadius: 10,
                              ),
                            ]
                          : [],
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (isSelected) ...[
                            const Icon(
                              Icons.check_circle_rounded,
                              size: 14,
                              color: Colors.white,
                            ),
                            const SizedBox(width: 4),
                          ],
                          Text(
                            l10n.minsLabel(mins),
                            style: AppTypography.labelSm.copyWith(
                              color: isSelected
                                  ? Colors.white
                                  : AppColors.onSurface,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleRow({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTypography.headlineSm.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: AppTypography.bodyMd.copyWith(
                  color: AppColors.outline,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: () => onChanged(!value),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 56,
            height: 32,
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: value ? AppColors.primary : AppColors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(9999),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  offset: const Offset(0, 2),
                  blurRadius: 4,
                ),
              ],
            ),
            child: Align(
              alignment: value ? Alignment.centerRight : Alignment.centerLeft,
              child: Container(
                width: 26,
                height: 26,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x33000000),
                      offset: Offset(0, 2),
                      blurRadius: 4,
                    ),
                  ],
                ),
                child: Center(
                  child: value
                      ? const Icon(
                          Icons.check_rounded,
                          size: 14,
                          color: AppColors.primary,
                        )
                      : null,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildParentalGateCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFFEFF4FF),
            Color(0xFFE4ECFC),
          ],
        ),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(
          color: AppColors.primaryFixed,
          width: 2.0,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.12),
            offset: const Offset(0, 10),
            blurRadius: 24,
            spreadRadius: -4,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primaryFixed,
                ),
                child: const Center(
                  child: Icon(
                    Icons.security_rounded,
                    color: AppColors.primary,
                    size: 22,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            context.l10n.parentDashboardTitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.headlineSm.copyWith(
                              fontWeight: FontWeight.w800,
                              fontSize: 15,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 1.5,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceContainerLowest,
                            borderRadius: BorderRadius.circular(9999),
                          ),
                          child: Text(
                            context.l10n.secured,
                            style: AppTypography.labelSm.copyWith(
                              color: AppColors.primary,
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      context.l10n.parentDashboardSub,
                      style: AppTypography.bodyMd.copyWith(
                        color: AppColors.onSurfaceVariant,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ClayBouncingButton(
            onTap: () => ParentalGateDialog.show(context),
            decoration: ClayDecorations.primaryButton(),
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.lock_open_rounded,
                  color: Colors.white,
                  size: 18,
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    context.l10n.enterParentZone,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.headlineSm.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.arrow_forward_rounded,
                  color: Colors.white,
                  size: 18,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
