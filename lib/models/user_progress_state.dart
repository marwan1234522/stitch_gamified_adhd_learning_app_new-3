import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Central reactive model representing user progress, sensory settings,
/// locale persistence, and rewards.
class UserProgressState extends ChangeNotifier {
  static const String _localePrefKey = 'stitch_app_locale';

  Locale _locale = const Locale('en');
  int _stars = 120;
  int _xp = 350;
  int _xpTarget = 500;
  int _level = 1;
  final int _streakDays = 7;
  int _lessonsCompleted = 24;
  final int _badgesEarned = 5;

  // Daily Goal (e.g. "3 / 5 Lessons Done")
  int _dailyLessonsDone = 3;
  final int _dailyLessonsTarget = 5;

  // Weekly Challenge (e.g. "6 / 10 lessons this week")
  int _weeklyLessonsDone = 6;
  final int _weeklyLessonsTarget = 10;
  bool _isWeeklyGiftUnlocked = false;

  // Sensory Settings
  bool _calmMode = true; // Reduce animations
  bool _backgroundZenSounds = false;
  int _breakReminderMinutes = 15;

  // Getters
  Locale get locale => _locale;
  bool get isArabic => _locale.languageCode == 'ar';
  TextDirection get textDirection =>
      isArabic ? TextDirection.rtl : TextDirection.ltr;
  int get stars => _stars;
  int get xp => _xp;
  int get xpTarget => _xpTarget;
  int get level => _level;
  int get streakDays => _streakDays;
  int get lessonsCompleted => _lessonsCompleted;
  int get badgesEarned => _badgesEarned;
  int get dailyLessonsDone => _dailyLessonsDone;
  int get dailyLessonsTarget => _dailyLessonsTarget;
  double get dailyGoalProgress => _dailyLessonsDone / _dailyLessonsTarget;
  int get weeklyLessonsDone => _weeklyLessonsDone;
  int get weeklyLessonsTarget => _weeklyLessonsTarget;
  double get weeklyProgress => _weeklyLessonsDone / _weeklyLessonsTarget;
  bool get isWeeklyGiftUnlocked => _isWeeklyGiftUnlocked;
  bool get calmMode => _calmMode;
  bool get backgroundZenSounds => _backgroundZenSounds;
  int get breakReminderMinutes => _breakReminderMinutes;

  /// Loads persisted language selection from SharedPreferences on app startup.
  Future<void> loadSavedLocale() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedCode = prefs.getString(_localePrefKey);
      if (savedCode == 'ar' || savedCode == 'en') {
        if (_locale.languageCode != savedCode) {
          _locale = Locale(savedCode!);
          notifyListeners();
        }
      }
    } catch (_) {
      // Gracefully ignore persistence errors in unsupported test/sandbox hosts.
    }
  }

  /// Updates the active app locale and persists it locally across restarts.
  Future<void> setLocale(Locale newLocale) async {
    final normalizedCode = newLocale.languageCode == 'ar' ? 'ar' : 'en';
    if (_locale.languageCode == normalizedCode) return;

    _locale = Locale(normalizedCode);
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_localePrefKey, normalizedCode);
    } catch (_) {
      // Gracefully ignore persistence errors in unsupported test/sandbox hosts.
    }
  }

  /// Toggles cleanly between English ('en') and Arabic ('ar').
  Future<void> toggleLanguage() {
    return setLocale(isArabic ? const Locale('en') : const Locale('ar'));
  }

  void addStars(int count) {
    _stars += count;
    _xp += count * 2;
    if (_xp >= _xpTarget) {
      _level += 1;
      _xp = _xp - _xpTarget;
      _xpTarget += 250;
    }
    notifyListeners();
  }

  void completeLesson() {
    if (_dailyLessonsDone < _dailyLessonsTarget) {
      _dailyLessonsDone++;
    }
    if (_weeklyLessonsDone < _weeklyLessonsTarget) {
      _weeklyLessonsDone++;
    }
    _lessonsCompleted++;
    addStars(15);
  }

  void unlockWeeklyGift() {
    _isWeeklyGiftUnlocked = true;
    addStars(50);
  }

  void toggleCalmMode(bool value) {
    _calmMode = value;
    notifyListeners();
  }

  void toggleZenSounds(bool value) {
    _backgroundZenSounds = value;
    notifyListeners();
  }

  void setBreakReminder(int minutes) {
    _breakReminderMinutes = minutes;
    notifyListeners();
  }
}

/// Global singleton instance for easy app-wide access without heavy external DI.
final userProgressState = UserProgressState();
