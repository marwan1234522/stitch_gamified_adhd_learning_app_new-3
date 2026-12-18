import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../models/user_progress_state.dart';
import 'app_colors.dart';

/// Typography definitions specifically formatted for ADHD and dyslexic young readers:
/// - English: Quicksand for Headlines/Labels & Nunito Sans for Body
/// - Arabic: Cairo for soft, legible geometric Arabic letterforms
class AppTypography {
  AppTypography._();

  static TextStyle _headingStyle({
    required double fontSize,
    required FontWeight fontWeight,
    required double height,
    required Color color,
    double? letterSpacing,
  }) {
    if (userProgressState.isArabic) {
      return GoogleFonts.cairo(
        fontSize: fontSize,
        fontWeight: fontWeight,
        height: height,
        color: color,
      );
    }
    return GoogleFonts.quicksand(
      fontSize: fontSize,
      fontWeight: fontWeight,
      height: height,
      letterSpacing: letterSpacing,
      color: color,
    );
  }

  static TextStyle _bodyStyle({
    required double fontSize,
    required FontWeight fontWeight,
    required double height,
    required Color color,
  }) {
    if (userProgressState.isArabic) {
      return GoogleFonts.cairo(
        fontSize: fontSize,
        fontWeight: fontWeight,
        height: height,
        color: color,
      );
    }
    return GoogleFonts.nunitoSans(
      fontSize: fontSize,
      fontWeight: fontWeight,
      height: height,
      color: color,
    );
  }

  static TextStyle get headlineXl => _headingStyle(
        fontSize: 36,
        fontWeight: FontWeight.w700,
        height: 44 / 36,
        color: AppColors.onSurface,
      );

  static TextStyle get headlineXlMobile => _headingStyle(
        fontSize: 26,
        fontWeight: FontWeight.w700,
        height: 32 / 26,
        color: AppColors.onSurface,
      );

  static TextStyle get headlineLg => _headingStyle(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        height: 32 / 24,
        color: AppColors.onSurface,
      );

  static TextStyle get headlineSm => _headingStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        height: 24 / 18,
        color: AppColors.onSurface,
      );

  static TextStyle get bodyLg => _bodyStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        height: 24 / 16,
        color: AppColors.onSurface,
      );

  static TextStyle get bodyMd => _bodyStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        height: 20 / 14,
        color: AppColors.onSurfaceVariant,
      );

  static TextStyle get labelMd => _headingStyle(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        height: 18 / 14,
        letterSpacing: 0.02 * 14,
        color: AppColors.onSurface,
      );

  static TextStyle get labelSm => _headingStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        height: 16 / 12,
        letterSpacing: 0.03 * 12,
        color: AppColors.onSurfaceVariant,
      );
}

