import 'package:flutter/material.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/ambient_playful_background.dart';
import '../../../../core/widgets/clay_bouncing_button.dart';
import '../../../../core/widgets/clay_pill.dart';
import '../../../../core/widgets/gentle_floating_widget.dart';
import '../../../../core/widgets/sensory_image.dart';
import '../../../../core/widgets/staggered_entrance.dart';
import '../../../../core/widgets/star_counter_chip.dart';
import '../../../../models/user_progress_state.dart';
import 'widgets/bubble_pop_game_dialog.dart';
import 'widgets/dino_pattern_match_dialog.dart';
import 'widgets/game_card.dart';
import 'widgets/sound_garden_dialog.dart';

/// Screen 3: Games (Brain Playground Games Hub)
/// Follows tactile_clay_pastel tokens and games_hub_brain_playground HTML/mockup.
class GamesHubScreen extends StatefulWidget {
  final VoidCallback? onBack;
  final bool isActive;

  const GamesHubScreen({
    super.key,
    this.onBack,
    this.isActive = true,
  });

  @override
  State<GamesHubScreen> createState() => _GamesHubScreenState();
}

class _GamesHubScreenState extends State<GamesHubScreen> {
  String _selectedCategoryKey = 'all';

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: userProgressState,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: AppColors.background,
          body: AmbientPlayfulBackground(
            primaryTint: AppColors.softLilac,
            secondaryTint: AppColors.gentleMint,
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
                          child: _buildCategoryFilterChips(),
                        ),
                        const SizedBox(height: 18),
                        StaggeredEntrance(
                          index: 2,
                          isActive: widget.isActive,
                          child: _buildGameCardsStack(context),
                        ),
                        const SizedBox(height: 18),
                        StaggeredEntrance(
                          index: 3,
                          isActive: widget.isActive,
                          child: _buildReassuranceFooter(),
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
                      context.l10n.welcomeToGamesHub,
                      style: AppTypography.labelMd.copyWith(color: Colors.white),
                    ),
                    backgroundColor: AppColors.primary,
                    duration: const Duration(seconds: 1),
                  ),
                );
              },
        ),
        Text(
          context.l10n.gamesHubTitle,
          style: AppTypography.headlineLg.copyWith(
            fontWeight: FontWeight.w800,
            fontSize: 20,
          ),
        ),
        StarCounterChip(stars: userProgressState.stars),
      ],
    );
  }

  Widget _buildHeroBanner(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primaryFixed,
            AppColors.surfaceContainerLow,
            AppColors.secondaryFixed,
          ],
        ),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: AppColors.surfaceContainerLowest.withOpacity(0.8),
          width: 2.0,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.18),
            offset: const Offset(0, 14),
            blurRadius: 28,
            spreadRadius: -6,
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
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
                        color: AppColors.surfaceContainerLowest.withOpacity(0.85),
                        borderRadius: BorderRadius.circular(9999),
                      ),
                      child: Text(
                        context.l10n.dailyAdventure,
                        style: AppTypography.labelSm.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      context.l10n.brainPlayground,
                      style: AppTypography.headlineLg.copyWith(
                        fontWeight: FontWeight.w800,
                        color: AppColors.onSurface,
                        fontSize: 22,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      context.l10n.brainPlaygroundSub,
                      style: AppTypography.bodyMd.copyWith(
                        color: AppColors.onSurfaceVariant,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              // Floating 3D Controller Mascot Avatar
              GentleFloatingWidget(
                amplitude: 3.5,
                enableBreathing: true,
                child: Container(
                  width: 72,
                  height: 72,
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.surfaceContainerLowest,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.2),
                        offset: const Offset(0, 8),
                        blurRadius: 18,
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: SensoryImage(
                      assetPath: AppAssets.controllerMascot,
                      fallbackIcon: Icons.sports_esports_rounded,
                      fallbackColor: AppColors.primary,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ClayBouncingButton.primary(
                onTap: () => BubblePopGameDialog.show(context),
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      context.l10n.playNow,
                      style: AppTypography.headlineSm.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Icon(
                      Icons.play_arrow_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                  ],
                ),
              ),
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
                  Text(
                    context.l10n.freeChoice,
                    style: AppTypography.labelSm.copyWith(
                      color: AppColors.onSurfaceVariant,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryFilterChips() {
    final l10n = context.l10n;
    final chips = [
      {'key': 'all', 'label': l10n.gameChipAll},
      {'key': 'memory', 'label': l10n.gameChipMemory},
      {'key': 'color', 'label': l10n.gameChipColor},
      {'key': 'puzzles', 'label': l10n.gameChipPuzzles},
      {'key': 'math', 'label': l10n.gameChipMath},
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: chips.map((c) {
          final key = c['key']!;
          final isSelected = _selectedCategoryKey == key;
          return Padding(
            padding: const EdgeInsetsDirectional.only(end: 8.0),
            child: ClayPill(
              label: c['label']!,
              isSelected: isSelected,
              onTap: () => setState(() => _selectedCategoryKey = key),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildGameCardsStack(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      children: [
        GameCard(
          title: l10n.gameBubbleTitle,
          subtitle: l10n.gameBubbleSub,
          sensoryTag: l10n.tagZenSpeed,
          starReward: l10n.stars15,
          icon: Icons.bubble_chart_rounded,
          iconBg: AppColors.secondaryFixed,
          iconColor: AppColors.secondary,
          floatPhaseOffset: 0.0,
          onPlay: () => BubblePopGameDialog.show(context),
        ),
        const SizedBox(height: 12),
        GameCard(
          title: l10n.gameDinoTitle,
          subtitle: l10n.gameDinoSub,
          sensoryTag: l10n.tagFocusBooster,
          starReward: l10n.stars20,
          icon: Icons.cruelty_free_rounded,
          iconBg: AppColors.surfaceContainerHigh,
          iconColor: AppColors.primary,
          floatPhaseOffset: 0.25,
          onPlay: () => DinoPatternMatchDialog.show(context),
        ),
        const SizedBox(height: 12),
        GameCard(
          title: l10n.gameMazeTitle,
          subtitle: l10n.gameMazeSub,
          sensoryTag: l10n.tagSpatialCalm,
          starReward: l10n.stars25,
          icon: Icons.rocket_launch_rounded,
          iconBg: AppColors.primaryFixed,
          iconColor: AppColors.primary,
          floatPhaseOffset: 0.50,
          onPlay: () {
            _showGameSnack(l10n.mazeSnack);
          },
        ),
        const SizedBox(height: 12),
        GameCard(
          title: l10n.gameSoundTitle,
          subtitle: l10n.gameSoundSub,
          sensoryTag: l10n.tagSensoryAudio,
          starReward: l10n.stars15,
          icon: Icons.music_note_rounded,
          iconBg: AppColors.tertiaryFixed,
          iconColor: AppColors.tertiary,
          floatPhaseOffset: 0.75,
          onPlay: () => SoundGardenDialog.show(context),
        ),
      ],
    );
  }

  Widget _buildReassuranceFooter() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.surfaceContainer),
      ),
      child: Center(
        child: Text(
          context.l10n.gamesFooter,
          textAlign: TextAlign.center,
          style: AppTypography.labelSm.copyWith(
            color: AppColors.onSurfaceVariant,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }

  void _showGameSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          msg,
          style: AppTypography.labelMd.copyWith(color: Colors.white),
        ),
        backgroundColor: AppColors.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}

