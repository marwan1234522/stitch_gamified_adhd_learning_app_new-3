import 'package:flutter/material.dart';
import '../../models/user_progress_state.dart';

/// Subtle entrance wrapper combining [FadeTransition] and a slight upward
/// [SlideTransition] when screens or cards first appear.
/// Supports [isActive] so cards inside an [IndexedStack] animate cleanly the
/// first time their tab becomes visible.
class StaggeredEntrance extends StatefulWidget {
  final Widget child;
  final int index;
  final bool isActive;
  final Duration duration;
  final double slideOffsetY;

  const StaggeredEntrance({
    super.key,
    required this.child,
    this.index = 0,
    this.isActive = true,
    this.duration = const Duration(milliseconds: 380),
    this.slideOffsetY = 0.05,
  });

  @override
  State<StaggeredEntrance> createState() => _StaggeredEntranceState();
}

class _StaggeredEntranceState extends State<StaggeredEntrance>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;
  bool _hasPlayed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    final curved = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(curved);
    _slideAnimation = Tween<Offset>(
      begin: Offset(0, widget.slideOffsetY),
      end: Offset.zero,
    ).animate(curved);

    if (widget.isActive) {
      _schedulePlay();
    }
  }

  @override
  void didUpdateWidget(covariant StaggeredEntrance oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive && !_hasPlayed) {
      _schedulePlay();
    }
  }

  void _schedulePlay() {
    _hasPlayed = true;
    final staggerMs = (widget.index.clamp(0, 6)) *
        (userProgressState.calmMode ? 40 : 60);
    if (staggerMs == 0) {
      _controller.forward();
    } else {
      Future.delayed(Duration(milliseconds: staggerMs), () {
        if (mounted) {
          _controller.forward();
        }
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: widget.child,
      ),
    );
  }
}
