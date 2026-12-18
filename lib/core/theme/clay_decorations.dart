import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Claymorphic decoration presets inspired by tactile_clay_pastel/DESIGN.md:
/// Dual-source lighting with specular white highlights and tinted ambient drop shadows.
class ClayDecorations {
  ClayDecorations._();

  /// Standard white tactile clay card decoration.
  static BoxDecoration card({
    Color backgroundColor = AppColors.surfaceContainerLowest,
    Color shadowColor = AppColors.primary,
    double radius = 24.0,
    Border? border,
  }) {
    return BoxDecoration(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(radius),
      border: border ??
          Border.all(
            color: Colors.white.withOpacity(0.85),
            width: 1.5,
          ),
      boxShadow: [
        // Top-left crisp specular white gleam
        BoxShadow(
          color: Colors.white.withOpacity(0.95),
          offset: const Offset(-2, -3),
          blurRadius: 4,
          spreadRadius: 0,
        ),
        // Bottom-right ambient tinted drop shadow
        BoxShadow(
          color: shadowColor.withOpacity(0.12),
          offset: const Offset(0, 12),
          blurRadius: 20,
          spreadRadius: -4,
        ),
      ],
    );
  }

  /// Lavender / Primary container clay card (used for Daily Goal & celebration hero).
  static BoxDecoration lavenderCard({
    double radius = 28.0,
  }) {
    return BoxDecoration(
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFF7073F6),
          AppColors.primaryContainer,
          AppColors.primary,
        ],
      ),
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(
        color: Colors.white.withOpacity(0.35),
        width: 1.5,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.white.withOpacity(0.4),
          offset: const Offset(-1, -2),
          blurRadius: 3,
        ),
        BoxShadow(
          color: AppColors.primary.withOpacity(0.35),
          offset: const Offset(0, 14),
          blurRadius: 24,
          spreadRadius: -4,
        ),
      ],
    );
  }

  /// Sky Blue hero card decoration (used on Learn & Games hero headers).
  static BoxDecoration skyHeroCard({
    double radius = 28.0,
  }) {
    return BoxDecoration(
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFF8CE1FE),
          AppColors.secondaryContainer,
          AppColors.surfaceContainerHigh,
        ],
      ),
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(
        color: Colors.white.withOpacity(0.7),
        width: 1.8,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.white.withOpacity(0.9),
          offset: const Offset(-2, -3),
          blurRadius: 5,
        ),
        BoxShadow(
          color: const Color(0xFF40C2FD).withOpacity(0.3),
          offset: const Offset(0, 14),
          blurRadius: 24,
          spreadRadius: -4,
        ),
      ],
    );
  }

  /// Primary Chunky Pill Button decoration (indigo with 3D bottom bevel).
  static BoxDecoration primaryButton({
    bool isPressed = false,
  }) {
    return BoxDecoration(
      color: AppColors.primary,
      borderRadius: BorderRadius.circular(9999),
      border: Border.all(
        color: Colors.white.withOpacity(0.35),
        width: 1.2,
      ),
      boxShadow: isPressed
          ? [
              const BoxShadow(
                color: AppColors.onPrimaryFixedVariant,
                offset: Offset(0, 1.5),
                blurRadius: 0,
              ),
              BoxShadow(
                color: AppColors.primary.withOpacity(0.2),
                offset: const Offset(0, 2),
                blurRadius: 4,
              ),
            ]
          : [
              const BoxShadow(
                color: AppColors.onPrimaryFixedVariant,
                offset: Offset(0, 4.0),
                blurRadius: 0,
              ),
              BoxShadow(
                color: Colors.white.withOpacity(0.5),
                offset: const Offset(-1, -2),
                blurRadius: 3,
              ),
              BoxShadow(
                color: AppColors.primary.withOpacity(0.38),
                offset: const Offset(0, 8),
                blurRadius: 16,
                spreadRadius: -2,
              ),
            ],
    );
  }

  /// Secondary Pill Button decoration (Milk white surface with clay drop shadow).
  static BoxDecoration secondaryButton({
    bool isPressed = false,
  }) {
    return BoxDecoration(
      color: AppColors.surfaceContainerLowest,
      borderRadius: BorderRadius.circular(9999),
      border: Border.all(
        color: AppColors.surfaceContainer,
        width: 1.5,
      ),
      boxShadow: isPressed
          ? [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.08),
                offset: const Offset(0, 2),
                blurRadius: 4,
              ),
            ]
          : [
              BoxShadow(
                color: Colors.white.withOpacity(0.95),
                offset: const Offset(-2, -2),
                blurRadius: 3,
              ),
              BoxShadow(
                color: AppColors.primary.withOpacity(0.12),
                offset: const Offset(0, 6),
                blurRadius: 14,
                spreadRadius: -2,
              ),
            ],
    );
  }

  /// Circular Icon Button pod (52px tactile floating pod).
  static BoxDecoration iconPod({
    Color backgroundColor = AppColors.surfaceContainerLowest,
    Color shadowColor = AppColors.primary,
    bool isPressed = false,
  }) {
    return BoxDecoration(
      color: backgroundColor,
      shape: BoxShape.circle,
      border: Border.all(
        color: Colors.white.withOpacity(0.9),
        width: 1.5,
      ),
      boxShadow: isPressed
          ? [
              BoxShadow(
                color: shadowColor.withOpacity(0.1),
                offset: const Offset(0, 2),
                blurRadius: 3,
              ),
            ]
          : [
              BoxShadow(
                color: Colors.white.withOpacity(0.95),
                offset: const Offset(-2, -2),
                blurRadius: 3,
              ),
              BoxShadow(
                color: shadowColor.withOpacity(0.15),
                offset: const Offset(0, 6),
                blurRadius: 12,
                spreadRadius: -2,
              ),
            ],
    );
  }

  /// Floating Nav Bar pill shell decoration.
  static BoxDecoration floatingNavBar() {
    return BoxDecoration(
      color: AppColors.surfaceContainerLowest.withOpacity(0.92),
      borderRadius: BorderRadius.circular(9999),
      border: Border.all(
        color: AppColors.surfaceContainerLow,
        width: 2.0,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.white.withOpacity(0.9),
          offset: const Offset(-2, -2),
          blurRadius: 4,
        ),
        BoxShadow(
          color: AppColors.primary.withOpacity(0.16),
          offset: const Offset(0, 12),
          blurRadius: 24,
          spreadRadius: -4,
        ),
      ],
    );
  }
}
