import 'package:flutter/material.dart';
import '../../../../core/constants/neurodiverse_curves.dart';
import '../../home/presentation/home_adventure_map_screen.dart';
import '../../learn/presentation/focus_quests_screen.dart';
import '../../games/presentation/games_hub_screen.dart';
import '../../rewards/presentation/celebration_rewards_screen.dart';
import '../../profile/presentation/profile_parent_zone_screen.dart';
import 'widgets/floating_nav_bar.dart';
import 'widgets/welcome_mascot_overlay.dart';

/// Main scaffold with persistent floating bottom navigation bar
/// and a welcoming mascot launch entrance.
class MainNavigationScreen extends StatefulWidget {
  final bool showWelcomeOnLaunch;

  const MainNavigationScreen({
    super.key,
    this.showWelcomeOnLaunch = true,
  });

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;
  late bool _showWelcomeOverlay;

  @override
  void initState() {
    super.initState();
    _showWelcomeOverlay = widget.showWelcomeOnLaunch;
  }

  void _onTabSelected(int index) {
    if (_currentIndex != index) {
      setState(() => _currentIndex = index);
    }
  }

  void _dismissWelcome() {
    if (_showWelcomeOverlay) {
      setState(() => _showWelcomeOverlay = false);
    }
  }

  Widget _buildTabWrapper({
    required bool isActive,
    required Widget child,
  }) {
    return TickerMode(
      enabled: isActive,
      child: AnimatedOpacity(
        opacity: isActive ? 1.0 : 0.0,
        duration: NeurodiverseCurves.tabTransitionDuration,
        curve: Curves.easeOutCubic,
        child: AnimatedSlide(
          offset: isActive ? Offset.zero : const Offset(0, 0.02),
          duration: NeurodiverseCurves.tabTransitionDuration,
          curve: Curves.easeOutCubic,
          child: child,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      _buildTabWrapper(
        isActive: _currentIndex == 0,
        child: HomeAdventureMapScreen(
          isActive: _currentIndex == 0 && !_showWelcomeOverlay,
          onNavigateTab: _onTabSelected,
          onShowWelcome: () => setState(() => _showWelcomeOverlay = true),
        ),
      ),
      _buildTabWrapper(
        isActive: _currentIndex == 1,
        child: FocusQuestsScreen(
          isActive: _currentIndex == 1,
          onBack: () => _onTabSelected(0),
        ),
      ),
      _buildTabWrapper(
        isActive: _currentIndex == 2,
        child: GamesHubScreen(
          isActive: _currentIndex == 2,
          onBack: () => _onTabSelected(0),
        ),
      ),
      _buildTabWrapper(
        isActive: _currentIndex == 3,
        child: CelebrationRewardsScreen(
          isActive: _currentIndex == 3,
          onBack: () => _onTabSelected(0),
        ),
      ),
      _buildTabWrapper(
        isActive: _currentIndex == 4,
        child: ProfileParentZoneScreen(
          isActive: _currentIndex == 4,
          onBack: () => _onTabSelected(0),
        ),
      ),
    ];

    return Scaffold(
      body: Stack(
        children: [
          IndexedStack(
            index: _currentIndex,
            children: screens,
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: FloatingNavBar(
              currentIndex: _currentIndex,
              onTabSelected: _onTabSelected,
            ),
          ),
          if (_showWelcomeOverlay)
            Positioned.fill(
              child: WelcomeMascotOverlay(
                onDismiss: _dismissWelcome,
              ),
            ),
        ],
      ),
    );
  }
}

