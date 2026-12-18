import 'package:flutter/material.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/clay_decorations.dart';
import '../../../../core/widgets/ambient_playful_background.dart';
import '../../../../core/widgets/clay_bouncing_button.dart';
import '../../../../core/widgets/clay_card.dart';
import '../../../../core/widgets/clay_pill.dart';
import '../../../../core/widgets/gentle_floating_widget.dart';
import '../../../../core/widgets/sensory_image.dart';
import '../../../../core/widgets/staggered_entrance.dart';
import '../../../../core/widgets/star_counter_chip.dart';
import '../../../../models/user_progress_state.dart';
import 'widgets/adventure_path_node.dart';
import 'widgets/calm_break_modal.dart';
import 'widgets/daily_goal_card.dart';

/// Screen 1: Home (Adventure Map Screen)
/// Follows tactile_clay_pastel design tokens and home_adventure_map HTML/mockup.
class HomeAdventureMapScreen extends StatefulWidget {
  final ValueChanged<int>? onNavigateTab;
  final VoidCallback? onShowWelcome;
  final bool isActive;

  const HomeAdventureMapScreen({
    super.key,
    this.onNavigateTab,
    this.onShowWelcome,
    this.isActive = true,
  });

  @override
  State<HomeAdventureMapScreen> createState() => _HomeAdventureMapScreenState();
}

class _HomeAdventureMapScreenState extends State<HomeAdventureMapScreen> {
  String _selectedCategoryKey = 'map';

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: userProgressState,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: AppColors.background,
          body: AmbientPlayfulBackground(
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
                          child: const DailyGoalCard(),
                        ),
                        const SizedBox(height: 16),
                        StaggeredEntrance(
                          index: 1,
                          isActive: widget.isActive,
                          child: _buildSensoryCategoryFilters(),
                        ),
                        const SizedBox(height: 16),
                        StaggeredEntrance(
                          index: 2,
                          isActive: widget.isActive,
                          child: _buildAdventurePathCard(context),
                        ),
                        const SizedBox(height: 16),
                        StaggeredEntrance(
                          index: 3,
                          isActive: widget.isActive,
                          child: _buildQuickActionChoices(context),
                        ),
                        const SizedBox(height: 16),
                        StaggeredEntrance(
                          index: 4,
                          isActive: widget.isActive,
                          child: _buildWeeklyStreakStrip(),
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
        // Avatar + Greeting
        Expanded(
          child: Row(
            children: [
              ClayBouncingButton(
                onTap: widget.onShowWelcome,
                scaleDown: 0.90,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [
                            AppColors.primaryFixed,
                            AppColors.surfaceContainerLowest,
                            AppColors.secondaryFixed,
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.12),
                            offset: const Offset(0, 4),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                      child: ClipOval(
                        child: SensoryImage(
                          assetPath: AppAssets.avatarKid,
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
                        width: 18,
                        height: 18,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primary,
                        ),
                        child: Center(
                          child: Text(
                            '${userProgressState.level}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.hiChamp,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.headlineSm.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 1),
                    Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.secondaryContainer,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            context.l10n.levelExplorer(userProgressState.level),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.labelSm.copyWith(
                              color: AppColors.outline,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        // Trailing Stars & Notification Pod
        Row(
          children: [
            StarCounterChip(stars: userProgressState.stars),
            const SizedBox(width: 8),
            ClayBouncingButton.icon(
              icon: const Icon(
                Icons.notifications_rounded,
                color: AppColors.primary,
                size: 20,
              ),
              backgroundColor: AppColors.surfaceContainerLow,
              shadowColor: AppColors.primary,
              size: 40,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      context.l10n.notificationsCaughtUp,
                      style: AppTypography.labelMd.copyWith(color: Colors.white),
                    ),
                    backgroundColor: AppColors.primary,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                );
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSensoryCategoryFilters() {
    final l10n = context.l10n;
    final filters = [
      {'key': 'map', 'name': l10n.catMap, 'icon': Icons.explore_rounded},
      {'key': 'math', 'name': l10n.catMath, 'icon': Icons.calculate_rounded},
      {'key': 'stories', 'name': l10n.catStories, 'icon': Icons.auto_stories_rounded},
      {'key': 'art', 'name': l10n.catArt, 'icon': Icons.palette_rounded},
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: filters.map((f) {
          final key = f['key'] as String;
          final isSelected = _selectedCategoryKey == key;
          return Padding(
            padding: const EdgeInsetsDirectional.only(end: 8.0),
            child: ClayPill(
              label: f['name'] as String,
              icon: Icon(
                f['icon'] as IconData,
                size: 18,
                color: isSelected ? Colors.white : AppColors.primary,
              ),
              isSelected: isSelected,
              onTap: () {
                setState(() => _selectedCategoryKey = key);
                if (key == 'math' && widget.onNavigateTab != null) {
                  widget.onNavigateTab!(1); // Go to Learn tab
                }
              },
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildAdventurePathCard(BuildContext context) {
    final l10n = context.l10n;
    return ClayCard(
      padding: const EdgeInsets.all(20),
      radius: 28,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.adventurePath,
                      style: AppTypography.headlineSm.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.adventurePathSubtitle,
                      style: AppTypography.bodyMd.copyWith(
                        color: AppColors.outline,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(9999),
                ),
                child: Text(
                  l10n.chapter1,
                  style: AppTypography.labelSm.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Island Node 1: Completed / in-progress
          AdventurePathNode(
            stageLabel: l10n.stage1Label,
            title: l10n.jungleExplorerTitle,
            assetPath: AppAssets.lionSafari,
            state: AdventureNodeState.completed,
            progress: 0.60,
            onTap: () {
              _showNodePlaySnack(l10n.jungleExplorerSnack);
            },
          ),
          const SteppingDotsConnector(isPulsing: true),
          // Island Node 2: Current Active Quest
          AdventurePathNode(
            stageLabel: l10n.stage2Label,
            title: l10n.dinoMathTitle,
            subtitle: l10n.dinoMathSubtitle,
            assetPath: AppAssets.dinoMath,
            state: AdventureNodeState.active,
            onTap: () {
              if (widget.onNavigateTab != null) {
                widget.onNavigateTab!(1); // Navigate directly to Learn screen
              } else {
                _showNodePlaySnack(l10n.dinoMathLaunched);
              }
            },
          ),
          const SteppingDotsConnector(isPulsing: false),
          // Island Node 3: Locked
          AdventurePathNode(
            stageLabel: l10n.stage3Label,
            title: l10n.starrySkyTitle,
            assetPath: AppAssets.rocketSpace,
            state: AdventureNodeState.locked,
            onTap: () {
              _showNodePlaySnack(l10n.starrySkyLockedSnack);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionChoices(BuildContext context) {
    final l10n = context.l10n;
    return Row(
      children: [
        // Continue Learning
        Expanded(
          child: ClayBouncingButton(
            onTap: () {
              if (widget.onNavigateTab != null) {
                widget.onNavigateTab!(1);
              }
            },
            decoration: ClayDecorations.primaryButton(),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.2),
                  ),
                  child: const Center(
                    child: GentleFloatingWidget(
                      amplitude: 1.8,
                      enableBreathing: true,
                      child: Icon(
                        Icons.play_arrow_rounded,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  l10n.resumeLabel,
                  style: AppTypography.labelSm.copyWith(
                    color: AppColors.primaryFixed,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  l10n.continueLearning,
                  style: AppTypography.headlineSm.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        // Take a Calm Break
        Expanded(
          child: ClayBouncingButton(
            onTap: () => CalmBreakModal.show(context),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: Colors.white.withOpacity(0.8),
                width: 1.2,
              ),
              boxShadow: [
                const BoxShadow(
                  color: AppColors.secondaryContainer,
                  offset: Offset(0, 3.5),
                  blurRadius: 0,
                ),
                BoxShadow(
                  color: AppColors.secondary.withOpacity(0.12),
                  offset: const Offset(0, 6),
                  blurRadius: 14,
                ),
              ],
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.surfaceContainerLowest,
                  ),
                  child: const Center(
                    child: GentleFloatingWidget(
                      amplitude: 1.8,
                      phaseOffset: 0.45,
                      enableBreathing: true,
                      child: Icon(
                        Icons.self_improvement_rounded,
                        color: AppColors.secondary,
                        size: 22,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  l10n.sensoryReset,
                  style: AppTypography.labelSm.copyWith(
                    color: AppColors.secondary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  l10n.takeCalmBreak,
                  style: AppTypography.headlineSm.copyWith(
                    color: AppColors.onSecondaryContainer,
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildWeeklyStreakStrip() {
    final l10n = context.l10n;
    return ClayCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      radius: 20,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.tertiaryFixed,
                  ),
                  child: const Center(
                    child: GentleFloatingWidget(
                      amplitude: 2.0,
                      enableBreathing: true,
                      child: Icon(
                        Icons.local_fire_department_rounded,
                        color: AppColors.tertiary,
                        size: 22,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.streakDaysInRow(userProgressState.streakDays),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.headlineSm.copyWith(
                          fontWeight: FontWeight.w800,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 1),
                      Text(
                        l10n.streakSubtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.bodyMd.copyWith(
                          color: AppColors.outline,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          // Day tags
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildDayBadge(l10n.dayMon, isCompleted: true),
              const SizedBox(width: 4),
              _buildDayBadge(l10n.dayTue, isCompleted: true),
              const SizedBox(width: 4),
              _buildDayBadge(l10n.dayWed, isCompleted: true),
              const SizedBox(width: 4),
              _buildDayBadge('★', isCompleted: true, isStar: true),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDayBadge(String label, {required bool isCompleted, bool isStar = false}) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isStar ? AppColors.secondaryContainer : AppColors.primary,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            offset: const Offset(0, 1),
            blurRadius: 2,
          ),
        ],
      ),
      child: Center(
        child: Text(
          label,
          style: TextStyle(
            color: isStar ? AppColors.onSecondaryContainer : Colors.white,
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  void _showNodePlaySnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: AppTypography.labelMd.copyWith(color: Colors.white),
        ),
        backgroundColor: AppColors.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}
