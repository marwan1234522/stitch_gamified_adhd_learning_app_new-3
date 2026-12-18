import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Resilient image widget for tactile character avatars and 3D icons.
/// Tries local assets first, with graceful fallback to custom clay icons
/// so the UI never displays broken image glyphs or jarring error popups.
class SensoryImage extends StatelessWidget {
  final String assetPath;
  final double? width;
  final double? height;
  final BoxFit fit;
  final IconData fallbackIcon;
  final Color fallbackColor;
  final String? heroTag;

  const SensoryImage({
    super.key,
    required this.assetPath,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
    this.fallbackIcon = Icons.auto_awesome,
    this.fallbackColor = AppColors.primary,
    this.heroTag,
  });

  @override
  Widget build(BuildContext context) {
    Widget imageWidget = Image.asset(
      assetPath,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        return _buildFallback();
      },
    );

    if (heroTag != null) {
      imageWidget = Hero(
        tag: heroTag!,
        child: imageWidget,
      );
    }

    return imageWidget;
  }

  Widget _buildFallback() {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: fallbackColor.withOpacity(0.12),
        shape: BoxShape.circle,
        border: Border.all(
          color: fallbackColor.withOpacity(0.2),
          width: 1.5,
        ),
      ),
      child: Center(
        child: Icon(
          fallbackIcon,
          color: fallbackColor,
          size: (width != null && height != null) ? (width! * 0.5) : 28,
        ),
      ),
    );
  }
}

