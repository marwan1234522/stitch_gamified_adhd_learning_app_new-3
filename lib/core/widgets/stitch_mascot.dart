import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../models/user_progress_state.dart';
import '../constants/neurodiverse_curves.dart';
import '../theme/app_colors.dart';

/// Expressive, offline-ready vector mascot ("Pip") built with CustomPainter.
/// Styled to match the app's tactile clay pastel & vibrant purple palette,
/// featuring gentle floating, breathing, waving, natural slow eye blinks,
/// and an interactive joyful hop/tilt/wave reaction when tapped.
class StitchMascot extends StatefulWidget {
  final double size;
  final bool animate;
  final VoidCallback? onTap;

  const StitchMascot({
    super.key,
    this.size = 136.0,
    this.animate = true,
    this.onTap,
  });

  @override
  State<StitchMascot> createState() => _StitchMascotState();
}

class _StitchMascotState extends State<StitchMascot>
    with TickerProviderStateMixin {
  late final AnimationController _idleController;
  late final AnimationController _blinkController;
  late final AnimationController _tapReactionController;

  @override
  void initState() {
    super.initState();
    _idleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    );

    _blinkController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3600),
    );

    _tapReactionController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 680),
    );

    if (widget.animate) {
      _idleController.repeat();
      _blinkController.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant StitchMascot oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.animate && !_idleController.isAnimating) {
      _idleController.repeat();
      _blinkController.repeat();
    } else if (!widget.animate && _idleController.isAnimating) {
      _idleController.stop();
      _blinkController.stop();
    }
  }

  void _triggerTapReaction() {
    HapticFeedback.lightImpact();
    _tapReactionController.forward(from: 0.0);
    widget.onTap?.call();
  }

  @override
  void dispose() {
    _idleController.dispose();
    _blinkController.dispose();
    _tapReactionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _triggerTapReaction,
      behavior: HitTestBehavior.opaque,
      child: ListenableBuilder(
        listenable: Listenable.merge([
          _idleController,
          _blinkController,
          _tapReactionController,
          userProgressState,
        ]),
        builder: (context, _) {
          final calmFactor = userProgressState.calmMode ? 0.65 : 1.0;
          final t = _idleController.value;
          final rt = _tapReactionController.value;
          final isReacting = _tapReactionController.isAnimating;

          final wavePhase = math.sin(t * 2 * math.pi);
          final hopDy = isReacting ? -math.sin(rt * math.pi) * 10.0 : 0.0;
          final tiltAngle =
              isReacting ? math.sin(rt * 2 * math.pi) * 0.11 : wavePhase * 0.025 * calmFactor;
          final floatOffset =
              (widget.animate ? wavePhase * 5.0 * calmFactor : 0.0) + hopDy;
          final breathScale =
              (widget.animate ? 1.0 + math.sin(t * 2 * math.pi) * 0.02 * calmFactor : 1.0) +
                  (isReacting ? math.sin(rt * math.pi) * 0.08 : 0.0);

          final extraWave = isReacting ? math.sin(rt * 3 * math.pi) * 0.65 : 0.0;

          // Smooth natural blink near the end of the 3.6s cycle (0.88 -> 0.96)
          final bt = _blinkController.value;
          double blinkAmount = 0.0;
          if (widget.animate && bt > 0.88 && bt < 0.96) {
            final normalized = (bt - 0.88) / 0.08;
            blinkAmount = math.sin(normalized * math.pi);
          }

          final shadowScale = 1.0 - (floatOffset / 40.0);

          return SizedBox(
            width: widget.size,
            height: widget.size * 1.08,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Transform.translate(
                  offset: Offset(0, floatOffset),
                  child: Transform.rotate(
                    angle: tiltAngle,
                    child: Transform.scale(
                      scale: breathScale,
                      child: CustomPaint(
                        size: Size(widget.size, widget.size * 0.94),
                        painter: _PipMascotPainter(
                          waveValue:
                              (widget.animate ? wavePhase * calmFactor : 0.2) +
                                  extraWave,
                          blinkAmount: blinkAmount,
                          sparklePhase: t,
                          joyProgress: isReacting ? rt : 0.0,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 2),
                Transform.scale(
                  scale: shadowScale.clamp(0.80, 1.15),
                  child: Container(
                    width: widget.size * 0.56,
                    height: widget.size * 0.09,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(9999),
                      gradient: RadialGradient(
                        colors: [
                          AppColors.primary.withOpacity(0.18),
                          AppColors.primary.withOpacity(0.0),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _PipMascotPainter extends CustomPainter {
  final double waveValue;
  final double blinkAmount;
  final double sparklePhase;
  final double joyProgress;

  _PipMascotPainter({
    required this.waveValue,
    required this.blinkAmount,
    required this.sparklePhase,
    required this.joyProgress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w / 2;
    final cy = h * 0.54;

    // 1. Soft pastel halo behind Pip
    final haloPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          AppColors.primaryFixed.withOpacity(0.85),
          AppColors.secondaryFixed.withOpacity(0.35),
          AppColors.primaryFixed.withOpacity(0.0),
        ],
      ).createShader(Rect.fromCircle(center: Offset(cx, cy), radius: w * 0.48));
    canvas.drawCircle(Offset(cx, cy), w * 0.48, haloPaint);

    // 2. Gentle orbiting sparkles (smooth fade, no harsh strobe)
    _drawSparkle(
      canvas,
      Offset(w * 0.16, h * 0.24 + waveValue * 2.5),
      w * 0.048,
      AppColors.tertiaryStar.withOpacity(
        0.55 + 0.35 * math.sin(sparklePhase * 2 * math.pi),
      ),
    );
    _drawSparkle(
      canvas,
      Offset(w * 0.85, h * 0.20 - waveValue * 2.5),
      w * 0.042,
      AppColors.secondaryContainer.withOpacity(
        0.55 + 0.35 * math.cos(sparklePhase * 2 * math.pi),
      ),
    );
    _drawSparkle(
      canvas,
      Offset(w * 0.86, h * 0.68 + waveValue * 2.0),
      w * 0.032,
      AppColors.primaryAlt.withOpacity(
        0.45 + 0.30 * math.sin(sparklePhase * 2 * math.pi + 1.2),
      ),
    );

    // 3. Cute explorer antenna / tuft on top
    final tuftPaint = Paint()
      ..color = AppColors.primaryContainer
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.04
      ..strokeCap = StrokeCap.round;
    final tuftPath = Path()
      ..moveTo(cx, cy - h * 0.30)
      ..quadraticBezierTo(cx - w * 0.04, cy - h * 0.42, cx + w * 0.03, cy - h * 0.45);
    canvas.drawPath(tuftPath, tuftPaint);

    final starTipPaint = Paint()..color = AppColors.tertiaryStar;
    _drawStar(
      canvas,
      Offset(cx + w * 0.04, cy - h * 0.46),
      w * 0.068,
      w * 0.032,
      starTipPaint,
    );

    // 4. Left & right explorer headphones / soft ear puffs
    final earFill = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF7BD0FF), Color(0xFF40C2FD)],
      ).createShader(Rect.fromLTWH(0, 0, w, h));

    final earBorder = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.02;

    final leftEar = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(cx - w * 0.28, cy - h * 0.02),
        width: w * 0.13,
        height: h * 0.24,
      ),
      Radius.circular(w * 0.07),
    );
    final rightEar = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(cx + w * 0.28, cy - h * 0.02),
        width: w * 0.13,
        height: h * 0.24,
      ),
      Radius.circular(w * 0.07),
    );
    canvas.drawRRect(leftEar, earFill);
    canvas.drawRRect(leftEar, earBorder);
    canvas.drawRRect(rightEar, earFill);
    canvas.drawRRect(rightEar, earBorder);

    // 5. Left resting arm & Right waving arm
    final armPaint = Paint()
      ..color = const Color(0xFF6B6EF5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.085
      ..strokeCap = StrokeCap.round;

    // Left arm (cozy rest)
    canvas.drawLine(
      Offset(cx - w * 0.23, cy + h * 0.08),
      Offset(cx - w * 0.34, cy + h * 0.19 - waveValue * 1.5),
      armPaint,
    );

    // Right arm (friendly wave!)
    final waveAngle = -0.55 + waveValue * 0.28;
    final shoulder = Offset(cx + w * 0.23, cy + h * 0.06);
    final hand = Offset(
      shoulder.dx + math.cos(waveAngle) * (w * 0.15),
      shoulder.dy + math.sin(waveAngle) * (w * 0.15),
    );
    canvas.drawLine(shoulder, hand, armPaint);

    // Soft mint glove/paw tip on waving hand
    canvas.drawCircle(
      hand,
      w * 0.048,
      Paint()..color = AppColors.tertiaryFixed,
    );

    // 6. Feet (cute pastel shoes)
    final footPaint = Paint()..color = const Color(0xFF4648D4);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(cx - w * 0.12, cy + h * 0.33),
          width: w * 0.13,
          height: h * 0.09,
        ),
        Radius.circular(w * 0.05),
      ),
      footPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(cx + w * 0.12, cy + h * 0.33),
          width: w * 0.13,
          height: h * 0.09,
        ),
        Radius.circular(w * 0.05),
      ),
      footPaint,
    );

    // 7. Chubby tactile clay body (soft rounded blob/orb)
    final bodyRect = Rect.fromCenter(
      center: Offset(cx, cy),
      width: w * 0.56,
      height: h * 0.58,
    );
    final bodyRRect = RRect.fromRectAndRadius(
      bodyRect,
      Radius.circular(w * 0.26),
    );

    // Ambient bottom shadow under body
    canvas.drawRRect(
      bodyRRect.shift(Offset(0, h * 0.03)),
      Paint()
        ..color = AppColors.primary.withOpacity(0.24)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
    );

    final bodyPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFF8E91FF),
          Color(0xFF6063EE),
          Color(0xFF4648D4),
        ],
      ).createShader(bodyRect);
    canvas.drawRRect(bodyRRect, bodyPaint);

    // Soft pastel belly patch
    final bellyRect = Rect.fromCenter(
      center: Offset(cx, cy + h * 0.14),
      width: w * 0.36,
      height: h * 0.24,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(bellyRect, Radius.circular(w * 0.14)),
      Paint()..color = AppColors.surfaceContainerLow.withOpacity(0.95),
    );

    // Little gold explorer star badge on belly
    _drawStar(
      canvas,
      Offset(cx, cy + h * 0.14),
      w * 0.068,
      w * 0.032,
      Paint()..color = AppColors.tertiaryStar,
    );

    // Specular clay top-left highlight arc
    final highlightPaint = Paint()
      ..color = Colors.white.withOpacity(0.32)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.025
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(cx - w * 0.04, cy - h * 0.08),
        width: w * 0.38,
        height: h * 0.32,
      ),
      math.pi * 1.08,
      math.pi * 0.42,
      false,
      highlightPaint,
    );

    // 8. Rosy cheeks
    final cheekPaint = Paint()..color = const Color(0xFFFFB5A7).withOpacity(0.75);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx - w * 0.15, cy - h * 0.03),
        width: w * 0.08,
        height: h * 0.05,
      ),
      cheekPaint,
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx + w * 0.15, cy - h * 0.03),
        width: w * 0.08,
        height: h * 0.05,
      ),
      cheekPaint,
    );

    // 9. Expressive eyes with gentle blink & happy squint on tap
    final effectiveBlink =
        joyProgress > 0.1 && joyProgress < 0.75 ? 0.95 : blinkAmount;
    _drawEye(
      canvas,
      Offset(cx - w * 0.10, cy - h * 0.09),
      w * 0.045,
      effectiveBlink,
    );
    _drawEye(
      canvas,
      Offset(cx + w * 0.10, cy - h * 0.09),
      w * 0.045,
      effectiveBlink,
    );

    // 9b. Joy burst sparkles when tapped
    if (joyProgress > 0.0) {
      final burstOpacity = (1.0 - joyProgress).clamp(0.0, 1.0);
      final burstRadius = w * (0.28 + joyProgress * 0.24);
      final burstColors = [
        AppColors.tertiaryStar,
        AppColors.secondaryContainer,
        const Color(0xFFFF85A1),
        AppColors.primaryAlt,
      ];
      for (int i = 0; i < 6; i++) {
        final a = (i * math.pi / 3) + 0.3;
        final pt = Offset(
          cx + math.cos(a) * burstRadius,
          cy + math.sin(a) * burstRadius * 0.85,
        );
        _drawSparkle(
          canvas,
          pt,
          w * 0.048 * (1.0 - joyProgress * 0.4),
          burstColors[i % burstColors.length].withOpacity(burstOpacity * 0.9),
        );
      }
    }

    // 10. Warm friendly smile
    final smilePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.024
      ..strokeCap = StrokeCap.round;
    final smileRect = Rect.fromCenter(
      center: Offset(cx, cy - h * 0.03),
      width: w * 0.13,
      height: h * 0.08,
    );
    canvas.drawArc(smileRect, 0.15 * math.pi, 0.7 * math.pi, false, smilePaint);
  }

  void _drawEye(Canvas canvas, Offset center, double radius, double blink) {
    final openFactor = (1.0 - blink).clamp(0.1, 1.0);
    if (openFactor < 0.25) {
      // Closed happy arc during blink
      final closedPaint = Paint()
        ..color = AppColors.onPrimaryFixed
        ..style = PaintingStyle.stroke
        ..strokeWidth = radius * 0.55
        ..strokeCap = StrokeCap.round;
      canvas.drawArc(
        Rect.fromCenter(center: center, width: radius * 2.1, height: radius * 1.2),
        0,
        math.pi,
        false,
        closedPaint,
      );
      return;
    }

    // White eye background
    canvas.drawOval(
      Rect.fromCenter(
        center: center,
        width: radius * 2.1,
        height: radius * 2.3 * openFactor,
      ),
      Paint()..color = Colors.white,
    );

    // Dark indigo pupil
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(center.dx, center.dy + radius * 0.08),
        width: radius * 1.35,
        height: radius * 1.5 * openFactor,
      ),
      Paint()..color = const Color(0xFF1E1B4B),
    );

    // Catchlight gleam
    if (openFactor > 0.6) {
      canvas.drawCircle(
        Offset(center.dx - radius * 0.28, center.dy - radius * 0.25),
        radius * 0.36,
        Paint()..color = Colors.white,
      );
    }
  }

  void _drawSparkle(Canvas canvas, Offset center, double r, Color color) {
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

  void _drawStar(
    Canvas canvas,
    Offset center,
    double outerR,
    double innerR,
    Paint paint,
  ) {
    final path = Path();
    for (int i = 0; i < 10; i++) {
      final angle = -math.pi / 2 + (i * math.pi / 5);
      final r = i.isEven ? outerR : innerR;
      final pt = Offset(
        center.dx + math.cos(angle) * r,
        center.dy + math.sin(angle) * r,
      );
      if (i == 0) {
        path.moveTo(pt.dx, pt.dy);
      } else {
        path.lineTo(pt.dx, pt.dy);
      }
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _PipMascotPainter oldDelegate) {
    return oldDelegate.waveValue != waveValue ||
        oldDelegate.blinkAmount != blinkAmount ||
        oldDelegate.sparklePhase != sparklePhase ||
        oldDelegate.joyProgress != joyProgress;
  }
}

/// Optional constant helper reference for calm mascot durations.
const Duration kMascotEntranceDuration = NeurodiverseCurves.progressDuration;
