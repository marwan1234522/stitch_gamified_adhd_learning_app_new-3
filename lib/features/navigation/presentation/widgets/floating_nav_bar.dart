import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/constants/neurodiverse_curves.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/clay_decorations.dart';

/// Persistent floating bottom navigation bar with 5 tabs.
/// Chunky tactile capsule layout matching tactile_clay_pastel design tokens.
class FloatingNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTabSelected;

  const FloatingNavBar({
    super.key,
    required this.currentIndex,
    required this.onTabSelected,
  });

  List<_NavDestination> _buildDestinations(AppLocalizations l10n) => [
        _NavDestination(
          label: l10n.navHome,
          activeIcon: Icons.cottage_rounded,
          inactiveIcon: Icons.cottage_outlined,
        ),
        _NavDestination(
          label: l10n.navLearn,
          activeIcon: Icons.local_library_rounded,
          inactiveIcon: Icons.local_library_outlined,
        ),
        _NavDestination(
          label: l10n.navGames,
          activeIcon: Icons.sports_esports_rounded,
          inactiveIcon: Icons.sports_esports_outlined,
        ),
        _NavDestination(
          label: l10n.navRewards,
          activeIcon: Icons.military_tech_rounded,
          inactiveIcon: Icons.military_tech_outlined,
        ),
        _NavDestination(
          label: l10n.navProfile,
          activeIcon: Icons.person_rounded,
          inactiveIcon: Icons.person_outline_rounded,
        ),
      ];

  @override
  Widget build(BuildContext context) {
    final destinations = _buildDestinations(context.l10n);

    return SafeArea(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 440),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
        decoration: ClayDecorations.floatingNavBar(),
        child: Row(
          children: List.generate(destinations.length, (index) {
            final dest = destinations[index];
            final isActive = currentIndex == index;

            return Expanded(
              child: _NavBarItem(
                destination: dest,
                isActive: isActive,
                onTap: () {
                  if (!isActive) {
                    HapticFeedback.lightImpact();
                    onTabSelected(index);
                  }
                },
              ),
            );
          }),
        ),
      ),
    );
  }
}

class _NavDestination {
  final String label;
  final IconData activeIcon;
  final IconData inactiveIcon;

  const _NavDestination({
    required this.label,
    required this.activeIcon,
    required this.inactiveIcon,
  });
}

class _NavBarItem extends StatefulWidget {
  final _NavDestination destination;
  final bool isActive;
  final VoidCallback onTap;

  const _NavBarItem({
    required this.destination,
    required this.isActive,
    required this.onTap,
  });

  @override
  State<_NavBarItem> createState() => _NavBarItemState();
}

class _NavBarItemState extends State<_NavBarItem> {
  bool _isPressed = false;
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final activeDecoration = BoxDecoration(
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          AppColors.primaryFixed,
          Color(0xFFD6DCFF),
        ],
      ),
      borderRadius: BorderRadius.circular(9999),
      border: Border.all(
        color: Colors.white.withOpacity(0.85),
        width: 1.2,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.white.withOpacity(0.9),
          offset: const Offset(-1, -1),
          blurRadius: 2,
        ),
        BoxShadow(
          color: AppColors.primary.withOpacity(0.18),
          offset: const Offset(0, 4),
          blurRadius: 8,
          spreadRadius: -1,
        ),
      ],
    );

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTapDown: (_) {
          setState(() => _isPressed = true);
        },
        onTapUp: (_) {
          if (_isPressed) setState(() => _isPressed = false);
        },
        onTapCancel: () {
          if (_isPressed) setState(() => _isPressed = false);
        },
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _isPressed ? 0.90 : (_isHovered && !widget.isActive ? 1.04 : 1.0),
          duration: _isPressed
              ? NeurodiverseCurves.tapDuration
              : NeurodiverseCurves.releaseDuration,
          curve: _isPressed ? Curves.easeIn : NeurodiverseCurves.bouncySpring,
          child: AnimatedContainer(
            duration: NeurodiverseCurves.tabTransitionDuration,
            curve: Curves.easeInOutCubic,
            padding: const EdgeInsets.symmetric(
              horizontal: 4,
              vertical: 6,
            ),
            decoration: widget.isActive ? activeDecoration : null,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedScale(
                  scale: widget.isActive ? 1.14 : 1.0,
                  duration: NeurodiverseCurves.releaseDuration,
                  curve: NeurodiverseCurves.bouncySpring,
                  child: AnimatedSlide(
                    offset:
                        widget.isActive ? const Offset(0, -0.06) : Offset.zero,
                    duration: NeurodiverseCurves.tabTransitionDuration,
                    curve: Curves.easeOutCubic,
                    child: Icon(
                      widget.isActive
                          ? widget.destination.activeIcon
                          : widget.destination.inactiveIcon,
                      size: 22,
                      color: widget.isActive
                          ? AppColors.primary
                          : AppColors.outline,
                    ),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  widget.destination.label,
                  style: AppTypography.labelSm.copyWith(
                    fontSize: 11,
                    fontWeight:
                        widget.isActive ? FontWeight.w800 : FontWeight.w600,
                    color: widget.isActive
                        ? AppColors.onPrimaryFixed
                        : AppColors.outline,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
