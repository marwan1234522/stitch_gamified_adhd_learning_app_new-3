import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../models/user_progress_state.dart';
import '../theme/app_colors.dart';

/// Soft, low-arousal animated pastel background featuring gently drifting
/// organic shapes and slowly twinkling sparkles at low opacity.
/// Wrapped in [IgnorePointer] and [RepaintBoundary] to preserve 60fps
/// readability without interfering with taps or text contrast.
class AmbientPlayfulBackground extends StatefulWidget {
  final Widget child;
  final Color primaryTint;
  final Color secondaryTint;

  const AmbientPlayfulBackground({
    super.key,
    required this.child,
    this.primaryTint = AppColors.softLilac,
    this.secondaryTint = AppColors.babyBlue,
  });

  @override
  State<AmbientPlayfulBackground> createState() =>
      _AmbientPlayfulBackgroundState();
}

class _AmbientPlayfulBackgroundState extends State<AmbientPlayfulBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 14),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: IgnorePointer(
            child: RepaintBoundary(
              child: ListenableBuilder(
                listenable: Listenable.merge([_controller, userProgressState]),
                builder: (context, _) {
                  return CustomPaint(
                    painter: _AmbientPastelPainter(
                      progress: _controller.value,
                      calmMode: userProgressState.calmMode,
                      primaryTint: widget.primaryTint,
                      secondaryTint: widget.secondaryTint,
                    ),
                  );
                },
              ),
            ),
          ),
        ),
        widget.child,
      ],
    );
  }
}

class _AmbientPastelPainter extends CustomPainter {
  final double progress;
  final bool calmMode;
  final Color primaryTint;
  final Color secondaryTint;

  _AmbientPastelPainter({
    required this.progress,
    required this.calmMode,
    required this.primaryTint,
    required this.secondaryTint,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final angle = progress * 2 * math.pi;
    final motionScale = calmMode ? 0.55 : 1.0;

    // 1. Gently drifting soft pastel blobs
    _drawSoftOrb(
      canvas,
      Offset(
        w * 0.15 + math.sin(angle) * 18 * motionScale,
        h * 0.14 + math.cos(angle) * 14 * motionScale,
      ),
      w * 0.34,
      primaryTint.withOpacity(0.55),
    );

    _drawSoftOrb(
      canvas,
      Offset(
        w * 0.88 + math.cos(angle + 1.0) * 16 * motionScale,
        h * 0.38 + math.sin(angle + 0.7) * 20 * motionScale,
      ),
      w * 0.30,
      secondaryTint.withOpacity(0.50),
    );

    _drawSoftOrb(
      canvas,
      Offset(
        w * 0.22 + math.sin(angle + 2.2) * 14 * motionScale,
        h * 0.76 + math.cos(angle + 1.8) * 16 * motionScale,
      ),
      w * 0.28,
      AppColors.gentleMint.withOpacity(0.32),
    );

    _drawSoftOrb(
      canvas,
      Offset(
        w * 0.82 + math.cos(angle + 3.1) * 12 * motionScale,
        h * 0.86 + math.sin(angle + 2.5) * 12 * motionScale,
      ),
      w * 0.24,
      AppColors.warmApricot.withOpacity(0.30),
    );

    // 2. Slow, gentle twinkling pastel sparkles (no rapid strobing)
    final sparkles = [
      (Offset(w * 0.12, h * 0.28), 6.0, AppColors.primaryAlt, 0.0),
      (Offset(w * 0.86, h * 0.18), 7.5, AppColors.tertiaryStar, 1.3),
      (Offset(w * 0.90, h * 0.56), 5.5, AppColors.secondaryContainer, 2.4),
      (Offset(w * 0.10, h * 0.62), 6.5, AppColors.tertiaryStar, 3.7),
      (Offset(w * 0.78, h * 0.78), 6.0, AppColors.primaryAlt, 4.9),
    ];

    for (final s in sparkles) {
      final phase = angle + s.$4;
      final opacity = (0.16 + 0.22 * (0.5 + 0.5 * math.sin(phase))) *
          (calmMode ? 0.75 : 1.0);
      final driftY = math.sin(phase) * 5.0 * motionScale;
      final scale = 0.85 + 0.25 * (0.5 + 0.5 * math.cos(phase));
      _drawFourPointSparkle(
        canvas,
        Offset(s.$1.dx, s.$1.dy + driftY),
        s.$2 * scale,
        s.$3.withOpacity(opacity),
      );
    }
  }

  void _drawSoftOrb(Canvas canvas, Offset center, double radius, Color color) {
    final paint = Paint()
      ..shader = RadialGradient(
        colors: [
          color,
          color.withOpacity(0.0),
        ],
      ).createShader(Rect.fromCircle(center: center, radius: radius));
    canvas.drawCircle(center, radius, paint);
  }

  void _drawFourPointSparkle(
    Canvas canvas,
    Offset center,
    double r,
    Color color,
  ) {
    final paint = Paint()..color = color;
    final path = Path()
      ..moveTo(center.dx, center.dy - r)
      ..quadraticBezierTo(center.dx, center.dy, center.dx + r, center.dy)
      ..quadraticBezierTo(center.dx, center.dy, center.dx, center.dy + r)
      ..quadraticBezierTo(center.dx, center.dy, center.dx - r, center.dy)
      ..quadraticBezierTo(center.dx, center.dy, center.dx, center.dy - r)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _AmbientPastelPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.calmMode != calmMode ||
        oldDelegate.primaryTint != primaryTint ||
        oldDelegate.secondaryTint != secondaryTint;
  }
}
