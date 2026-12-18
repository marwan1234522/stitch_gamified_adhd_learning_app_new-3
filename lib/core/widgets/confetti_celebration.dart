import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Gentle, sensory-friendly celebration particles without harsh strobes.
class ConfettiCelebration extends StatefulWidget {
  final Widget child;
  final bool isPlaying;

  const ConfettiCelebration({
    super.key,
    required this.child,
    this.isPlaying = false,
  });

  @override
  State<ConfettiCelebration> createState() => _ConfettiCelebrationState();
}

class _ConfettiCelebrationState extends State<ConfettiCelebration>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<_Particle> _particles = [];
  final math.Random _random = math.Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..addListener(() => setState(() {}));

    if (widget.isPlaying) {
      _startBurst();
    }
  }

  @override
  void didUpdateWidget(covariant ConfettiCelebration oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPlaying && !oldWidget.isPlaying) {
      _startBurst();
    }
  }

  void _startBurst() {
    _particles.clear();
    final colors = [
      AppColors.tertiaryStar,
      AppColors.primary,
      AppColors.secondaryContainer,
      AppColors.gentleMint,
      const Color(0xFFFF85A1),
      AppColors.primaryFixedDim,
    ];

    for (int i = 0; i < 30; i++) {
      final angle = _random.nextDouble() * 2 * math.pi;
      final speed = 80.0 + _random.nextDouble() * 140.0;
      _particles.add(
        _Particle(
          color: colors[i % colors.length],
          vx: math.cos(angle) * speed,
          vy: math.sin(angle) * speed,
          size: 6.0 + _random.nextDouble() * 8.0,
          isStar: i % 3 == 0,
        ),
      );
    }
    _controller.forward(from: 0.0);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        widget.child,
        if (_controller.isAnimating)
          Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(
                painter: _ParticlePainter(
                  particles: _particles,
                  progress: _controller.value,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _Particle {
  final Color color;
  final double vx;
  final double vy;
  final double size;
  final bool isStar;

  _Particle({
    required this.color,
    required this.vx,
    required this.vy,
    required this.size,
    required this.isStar,
  });
}

class _ParticlePainter extends CustomPainter {
  final List<_Particle> particles;
  final double progress;

  _ParticlePainter({
    required this.particles,
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final paint = Paint()..style = PaintingStyle.fill;

    for (final p in particles) {
      final double dx = center.dx + p.vx * progress;
      final double dy = center.dy + p.vy * progress + (80 * progress * progress);
      final double opacity = (1.0 - progress).clamp(0.0, 1.0);
      paint.color = p.color.withOpacity(opacity);

      if (p.isStar) {
        // Draw miniature soft diamond/star
        final path = Path()
          ..moveTo(dx, dy - p.size)
          ..lineTo(dx + p.size * 0.7, dy)
          ..lineTo(dx, dy + p.size)
          ..lineTo(dx - p.size * 0.7, dy)
          ..close();
        canvas.drawPath(path, paint);
      } else {
        canvas.drawCircle(Offset(dx, dy), p.size / 2, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _ParticlePainter oldDelegate) => true;
}

