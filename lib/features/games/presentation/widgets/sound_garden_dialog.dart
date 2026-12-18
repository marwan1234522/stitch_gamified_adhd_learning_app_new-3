import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/clay_bouncing_button.dart';
import '../../../../core/widgets/confetti_celebration.dart';
import '../../../../models/user_progress_state.dart';

/// Sound Garden Harmony calming audio-visual synthesizer.
class SoundGardenDialog extends StatefulWidget {
  const SoundGardenDialog({super.key});

  static Future<void> show(BuildContext context) {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => const SoundGardenDialog(),
    );
  }

  @override
  State<SoundGardenDialog> createState() => _SoundGardenDialogState();
}

class _SoundGardenDialogState extends State<SoundGardenDialog> {
  final List<String> _notes = ['C', 'D', 'E', 'G', 'A'];
  final List<Color> _noteColors = [
    const Color(0xFF93C5FD),
    const Color(0xFFA7F3D0),
    const Color(0xFFFED7AA),
    const Color(0xFFDDD6FE),
    const Color(0xFFFBCFE8),
  ];
  int _tapCount = 0;
  bool _isHarvested = false;

  void _tapNote(int index) {
    HapticFeedback.selectionClick();
    setState(() {
      _tapCount++;
      if (_tapCount >= 5 && !_isHarvested) {
        _isHarvested = true;
        userProgressState.addStars(15);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      child: ConfettiCelebration(
        isPlaying: _isHarvested,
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
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Container(
                width: 60,
                height: 60,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.tertiaryFixed,
                ),
                child: const Center(
                  child: Icon(
                    Icons.music_note_rounded,
                    color: AppColors.tertiary,
                    size: 30,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                '${context.l10n.gameSoundTitle} 🎵',
                textAlign: TextAlign.center,
                style: AppTypography.headlineSm.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                context.l10n.soundDialogSub,
                textAlign: TextAlign.center,
                style: AppTypography.bodyMd.copyWith(color: AppColors.outline),
              ),
              const SizedBox(height: 24),
              // Chime Bars
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: List.generate(_notes.length, (i) {
                  final double barHeight = 80.0 + (i * 12.0);

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: GestureDetector(
                      onTap: () => _tapNote(i),
                      child: Container(
                        width: 44,
                        height: barHeight,
                        decoration: BoxDecoration(
                          color: _noteColors[i],
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(color: Colors.white, width: 2),
                          boxShadow: [
                            BoxShadow(
                              color: _noteColors[i].withOpacity(0.5),
                              offset: const Offset(0, 6),
                              blurRadius: 10,
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Container(
                                width: 8,
                                height: 8,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Text(
                                _notes[i],
                                style: AppTypography.labelMd.copyWith(
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.onSurface,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 24),
              if (_isHarvested) ...[
                Text(
                  context.l10n.soundSuccess,
                  textAlign: TextAlign.center,
                  style: AppTypography.labelMd.copyWith(
                    color: AppColors.tertiary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 14),
              ],
              ClayBouncingButton.primary(
                onTap: () => Navigator.of(context).pop(),
                child: Center(
                  child: Text(
                    _isHarvested
                        ? context.l10n.doneMusic
                        : context.l10n.keepListening,
                    style: AppTypography.labelMd.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

