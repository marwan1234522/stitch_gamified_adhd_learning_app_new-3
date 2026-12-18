import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/clay_bouncing_button.dart';

/// Parental lock security PIN dialog and Parent Zone dashboard modal.
class ParentalGateDialog extends StatefulWidget {
  const ParentalGateDialog({super.key});

  static Future<void> show(BuildContext context) {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => const ParentalGateDialog(),
    );
  }

  @override
  State<ParentalGateDialog> createState() => _ParentalGateDialogState();
}

class _ParentalGateDialogState extends State<ParentalGateDialog> {
  final TextEditingController _pinController = TextEditingController();
  bool _isUnlocked = false;
  double _screenTimeLimit = 30.0;
  String _difficulty = 'Balanced';

  void _verifyPin() {
    // Demo PIN is 1234 or any 4 digits
    if (_pinController.text.length == 4) {
      HapticFeedback.lightImpact();
      setState(() => _isUnlocked = true);
    } else {
      HapticFeedback.vibrate();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            context.l10n.pinError,
            style: AppTypography.labelMd.copyWith(color: Colors.white),
          ),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(32),
          border: Border.all(color: Colors.white, width: 2.0),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.2),
              offset: const Offset(0, 16),
              blurRadius: 32,
            ),
          ],
        ),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: _isUnlocked ? _buildParentDashboard(context) : _buildPinGate(context),
        ),
      ),
    );
  }

  Widget _buildPinGate(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primaryFixed,
          ),
          child: const Center(
            child: Icon(
              Icons.security_rounded,
              color: AppColors.primary,
              size: 32,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          context.l10n.parentalVerification,
          style: AppTypography.headlineSm.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          context.l10n.enterPinPrompt,
          textAlign: TextAlign.center,
          style: AppTypography.bodyMd.copyWith(color: AppColors.outline),
        ),
        const SizedBox(height: 20),
        // PIN input display
        Container(
          width: 180,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.primaryContainer, width: 2.0),
          ),
          child: TextField(
            controller: _pinController,
            keyboardType: TextInputType.number,
            obscureText: true,
            maxLength: 4,
            textAlign: TextAlign.center,
            style: AppTypography.headlineLg.copyWith(
              letterSpacing: 16,
              fontWeight: FontWeight.w800,
            ),
            decoration: const InputDecoration(
              counterText: '',
              border: InputBorder.none,
              hintText: '••••',
              hintStyle: TextStyle(letterSpacing: 16),
            ),
            onChanged: (val) {
              if (val.length == 4) _verifyPin();
            },
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: ClayBouncingButton.secondary(
                onTap: () => Navigator.of(context).pop(),
                child: Center(
                  child: Text(
                    context.l10n.cancel,
                    style: AppTypography.labelMd.copyWith(
                      color: AppColors.outline,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ClayBouncingButton.primary(
                onTap: _verifyPin,
                child: Center(
                  child: Text(
                    context.l10n.unlock,
                    style: AppTypography.labelMd.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildParentDashboard(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.verified_user_rounded,
                  color: AppColors.primary,
                  size: 24,
                ),
                const SizedBox(width: 8),
                Text(
                  context.l10n.parentDashboardClean,
                  style: AppTypography.headlineSm.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            IconButton(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.close_rounded),
            ),
          ],
        ),
        const SizedBox(height: 14),
        // Daily Focus Time Limit
        Text(
          context.l10n.dailyTimeLimit(_screenTimeLimit.toInt()),
          style: AppTypography.labelMd.copyWith(
            color: AppColors.onSurface,
            fontWeight: FontWeight.w700,
          ),
        ),
        Slider(
          value: _screenTimeLimit,
          min: 15,
          max: 60,
          divisions: 3,
          activeColor: AppColors.primary,
          inactiveColor: AppColors.surfaceContainerHigh,
          onChanged: (val) => setState(() => _screenTimeLimit = val),
        ),
        const SizedBox(height: 12),
        // Learning Pace Mode
        Text(
          context.l10n.learningPaceDifficulty,
          style: AppTypography.labelMd.copyWith(
            color: AppColors.onSurface,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: ['Gentle', 'Balanced', 'Challenging'].map((mode) {
            final isSelected = _difficulty == mode;
            return Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: ClayBouncingButton(
                  onTap: () => setState(() => _difficulty = mode),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primary
                        : AppColors.surfaceContainerLowest,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.surfaceContainer,
                    ),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Center(
                    child: Text(
                      context.l10n.difficultyLabel(mode),
                      style: AppTypography.labelSm.copyWith(
                        color: isSelected ? Colors.white : AppColors.onSurface,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 20),
        ClayBouncingButton.primary(
          onTap: () {
            Navigator.of(context).pop();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  context.l10n.parentSettingsSaved,
                  style: AppTypography.labelMd.copyWith(color: Colors.white),
                ),
                backgroundColor: AppColors.primary,
              ),
            );
          },
          child: Center(
            child: Text(
              context.l10n.saveAndClose,
              style: AppTypography.labelMd.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
