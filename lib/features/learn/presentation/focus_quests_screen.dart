import 'package:flutter/material.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/clay_decorations.dart';
import '../../../../core/widgets/ambient_playful_background.dart';
import '../../../../core/widgets/clay_bouncing_button.dart';
import '../../../../core/widgets/clay_pill.dart';
import '../../../../core/widgets/gentle_floating_widget.dart';
import '../../../../core/widgets/sensory_image.dart';
import '../../../../core/widgets/staggered_entrance.dart';
import '../../../../core/widgets/star_counter_chip.dart';
import '../../../../models/user_progress_state.dart';
import 'widgets/lesson_card.dart';
import 'widgets/lesson_interactive_dialog.dart';

/// Screen 2: Learn (Focus Quests / Math Adventure)
/// Follows tactile_clay_pastel tokens and focus_quests_learning_modules HTML/mockup.
class FocusQuestsScreen extends StatefulWidget {
  final VoidCallback? onBack;
  final bool isActive;

  const FocusQuestsScreen({
    super.key,
    this.onBack,
    this.isActive = true,
  });

  @override
  State<FocusQuestsScreen> createState() => _FocusQuestsScreenState();
}

class _FocusQuestsScreenState extends State<FocusQuestsScreen> {
  String _selectedCategoryKey = 'all';

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: userProgressState,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: AppColors.background,
          body: AmbientPlayfulBackground(
            primaryTint: AppColors.babyBlue,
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
                          child: _buildHeroBanner(context),
                        ),
                        const SizedBox(height: 16),
                        StaggeredEntrance(
                          index: 1,
                          isActive: widget.isActive,
                          child: _buildCategoryFilterPills(),
                        ),
                        const SizedBox(height: 18),
                        StaggeredEntrance(
                          index: 2,
                          isActive: widget.isActive,
                          child: _buildLessonCardsList(context),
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
        // Back Button
        ClayBouncingButton.icon(
          icon: const Icon(
            Icons.arrow_back_rounded,
            color: AppColors.onSurface,
            size: 22,
          ),
          backgroundColor: AppColors.surfaceContainerLowest,
          shadowColor: AppColors.outline,
          size: 44,
          onTap: widget.onBack ??
              () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      context.l10n.readyToExploreMap,
                      style: AppTypography.labelMd.copyWith(color: Colors.white),
                    ),
                    backgroundColor: AppColors.primary,
                    duration: const Duration(seconds: 1),
                  ),
                );
              },
        ),
        // Title pod
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLowest.withOpacity(0.9),
            borderRadius: BorderRadius.circular(9999),
            border: Border.all(
              color: AppColors.surfaceContainer.withOpacity(0.7),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                offset: const Offset(0, 3),
                blurRadius: 8,
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                context.l10n.mathQuestHeader,
                style: AppTypography.headlineSm.copyWith(
                  fontWeight: FontWeight.w800,
                  fontSize: 16,
                ),
              ),
              const SizedBox(width: 6),
              const Text('🧩', style: TextStyle(fontSize: 16)),
            ],
          ),
        ),
        // Star Score
        StarCounterChip(stars: userProgressState.stars),
      ],
    );
  }

  Widget _buildHeroBanner(BuildContext context) {
    return Container(
      decoration: ClayDecorations.skyHeroCard(radius: 28),
      padding: const EdgeInsets.all(20),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Row(
            children: [
              Expanded(
                flex: 6,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.75),
                        borderRadius: BorderRadius.circular(9999),
                      ),
                      child: Text(
                        context.l10n.dailyDiscovery,
                        style: AppTypography.labelSm.copyWith(
                          color: AppColors.onSecondaryContainer,
                          fontWeight: FontWeight.w800,
                          fontSize: 10,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      context.l10n.letsMakeMathFun,
                      style: AppTypography.headlineLg.copyWith(
                        color: AppColors.onSecondaryContainer,
                        fontWeight: FontWeight.w800,
                        height: 1.15,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(9999),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            offset: const Offset(0, 2),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: Text(
                        '2 + 3 = 5 ✨',
                        style: AppTypography.labelMd.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              // Floating 3D Chalkboard Monster
              Expanded(
                flex: 4,
                child: GentleFloatingWidget(
                  amplitude: 4.0,
                  enableBreathing: true,
                  child: SizedBox(
                    height: 120,
                    child: SensoryImage(
                      assetPath: AppAssets.chalkboardMonster,
                      fallbackIcon: Icons.calculate_rounded,
                      fallbackColor: AppColors.secondary,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryFilterPills() {
    final l10n = context.l10n;
    final categories = [
      {'key': 'all', 'label': l10n.catAll},
      {'key': 'basics', 'label': l10n.catBasics},
      {'key': 'numbers', 'label': l10n.catNumbers},
      {'key': 'shapes', 'label': l10n.catShapes},
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: categories.map((cat) {
          final key = cat['key']!;
          final isSelected = _selectedCategoryKey == key;
          return Padding(
            padding: const EdgeInsetsDirectional.only(end: 8.0),
            child: ClayPill(
              label: cat['label']!,
              isSelected: isSelected,
              onTap: () => setState(() => _selectedCategoryKey = key),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildLessonCardsList(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      children: [
        LessonCard(
          title: l10n.lessonCountingTitle,
          subtitle: l10n.lessonCountingSub,
          stepMetric: '8/10',
          progress: 0.80,
          assetPath: AppAssets.numbers123,
          barColor: AppColors.primary,
          badgeBg: AppColors.primaryFixed,
          badgeTextColor: AppColors.primary,
          floatPhaseOffset: 0.0,
          onTap: () {
            LessonInteractiveDialog.show(
              context,
              title: '${l10n.lessonCountingTitle} 🔢',
              subtitle: l10n.lessonCountingSub,
              assetPath: AppAssets.numbers123,
              question: l10n.lessonCountingQ,
              options: ['4', '5', '7'],
              correctAnswer: '5',
            );
          },
        ),
        const SizedBox(height: 12),
        LessonCard(
          title: l10n.lessonAddSubTitle,
          subtitle: l10n.lessonAddSubSub,
          stepMetric: '6/12',
          progress: 0.50,
          assetPath: AppAssets.operatorBlocks,
          barColor: AppColors.secondaryContainer,
          badgeBg: AppColors.secondaryFixed,
          badgeTextColor: AppColors.secondary,
          floatPhaseOffset: 0.25,
          onTap: () {
            LessonInteractiveDialog.show(
              context,
              title: '${l10n.lessonAddSubTitle} ➕➖',
              subtitle: l10n.lessonAddSubSub,
              assetPath: AppAssets.operatorBlocks,
              question: l10n.lessonAddSubQ,
              options: ['6', '7', '8'],
              correctAnswer: '7',
            );
          },
        ),
        const SizedBox(height: 12),
        LessonCard(
          title: l10n.lessonShapesTitle,
          subtitle: l10n.lessonShapesSub,
          stepMetric: '4/8',
          progress: 0.50,
          assetPath: AppAssets.geometricShapes,
          barColor: AppColors.primaryFixedDim,
          badgeBg: AppColors.surfaceContainer,
          badgeTextColor: AppColors.outline,
          floatPhaseOffset: 0.50,
          onTap: () {
            LessonInteractiveDialog.show(
              context,
              title: '${l10n.lessonShapesTitle} 🟡🔷',
              subtitle: l10n.lessonShapesSub,
              assetPath: AppAssets.geometricShapes,
              question: l10n.lessonShapesQ,
              options: ['3', '4', '5'],
              correctAnswer: '3',
            );
          },
        ),
        const SizedBox(height: 12),
        LessonCard(
          title: l10n.lessonPatternsTitle,
          subtitle: l10n.lessonPatternsSub,
          stepMetric: '3/6',
          progress: 0.50,
          assetPath: AppAssets.pieChartPatterns,
          barColor: AppColors.tertiaryFixedDim,
          badgeBg: AppColors.surfaceContainer,
          badgeTextColor: AppColors.outline,
          floatPhaseOffset: 0.75,
          onTap: () {
            LessonInteractiveDialog.show(
              context,
              title: '${l10n.lessonPatternsTitle} 🧩',
              subtitle: l10n.lessonPatternsSub,
              assetPath: AppAssets.pieChartPatterns,
              question: l10n.lessonPatternsQ,
              options: ['🔵', '🔴', '🟡'],
              correctAnswer: '🔴',
            );
          },
        ),
      ],
    );
  }
}

