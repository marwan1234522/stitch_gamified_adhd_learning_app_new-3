import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stitch_learning_app/core/widgets/language_toggle_button.dart';
import 'package:stitch_learning_app/core/widgets/stitch_mascot.dart';
import 'package:stitch_learning_app/features/welcome/presentation/welcome_screen.dart';
import 'package:stitch_learning_app/main.dart';
import 'package:stitch_learning_app/models/user_progress_state.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await userProgressState.setLocale(const Locale('en'));
  });

  testWidgets(
      'App launches on WelcomeScreen, navigates to main tabs, and toggles EN/AR with RTL',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const StitchAdhdLearningApp());
    await tester.pump(const Duration(milliseconds: 1000));

    // 0. Dedicated Welcome Screen on launch & interactive tap reaction
    expect(find.byType(WelcomeScreen), findsOneWidget);
    expect(find.byType(StitchMascot), findsOneWidget);
    expect(find.text("Hi, Champ! I'm Pip 👋"), findsOneWidget);
    expect(find.text("Let's Explore!"), findsOneWidget);

    await tester.tap(find.byType(StitchMascot));
    await tester.pump(const Duration(milliseconds: 350));
    expect(find.text('Yay! You’ve got this! ✨'), findsOneWidget);

    // Navigate cleanly into the existing main app screen
    await tester.tap(find.text("Let's Explore!"));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byType(WelcomeScreen), findsNothing);

    // 1. Home tab (Tab 0 - LTR)
    expect(find.text('Hi, Champ! 👋'), findsOneWidget);
    expect(find.text('Daily Goal'), findsOneWidget);
    expect(find.text('Adventure Path'), findsOneWidget);
    expect(find.text('Dino Math Quest 🦖'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.text('Adventure Path'))),
      TextDirection.ltr,
    );

    // 2. Learn tab (Tab 1)
    await tester.tap(find.byIcon(Icons.local_library_outlined));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Math Quest'), findsOneWidget);
    expect(find.text("Let's Make\nMath Fun!"), findsOneWidget);
    expect(find.text('Counting Fun'), findsOneWidget);
    expect(find.text('Add & Subtract'), findsOneWidget);

    // 3. Games tab (Tab 2)
    await tester.tap(find.byIcon(Icons.sports_esports_outlined));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Games Hub 🎮'), findsOneWidget);
    expect(find.text('Brain Playground'), findsOneWidget);
    expect(find.text('Bubble Pop Calm'), findsOneWidget);
    expect(find.text('Dino Pattern Match'), findsOneWidget);

    // 4. Rewards tab (Tab 3)
    await tester.tap(find.byIcon(Icons.military_tech_outlined));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Rewards Hub'), findsOneWidget);
    expect(find.text("Great Job,\nYou're a Star! ⭐"), findsOneWidget);
    expect(find.text('Lessons Completed'), findsOneWidget);
    expect(find.text('Badges'), findsOneWidget);
    expect(find.text('First Steps'), findsOneWidget);
    expect(find.text('Math Genius'), findsOneWidget);

    // 5. Profile tab (Tab 4) + Language Toggle (EN -> AR)
    await tester.tap(find.byIcon(Icons.person_outline_rounded));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('My Adventure Profile'), findsOneWidget);
    expect(find.byType(LanguageSelectorCard), findsOneWidget);

    final arButton = find.text('AR  •  العربية');
    await Scrollable.ensureVisible(
      tester.element(arButton),
      alignment: 0.4,
    );
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(arButton);
    await tester.pump(const Duration(milliseconds: 500));

    expect(userProgressState.locale, const Locale('ar'));
    expect(find.text('ملف مغامرتي'), findsOneWidget);
    expect(find.text('الرئيسية'), findsOneWidget);
    expect(find.text('تعلّم'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.text('ملف مغامرتي'))),
      TextDirection.rtl,
    );

    // Switch to Home tab in Arabic & verify translated layout
    await tester.tap(find.byIcon(Icons.cottage_outlined));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('مرحباً يا بطل! 👋'), findsOneWidget);
    expect(find.text('هدف اليوم'), findsOneWidget);
    expect(find.text('مسار المغامرة'), findsOneWidget);

    // Verify locale persistence across simulated restart
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('stitch_app_locale'), 'ar');

    // Test state update & star counter bounce
    final beforeStars = userProgressState.stars;
    userProgressState.addStars(15);
    await tester.pump(const Duration(milliseconds: 400));
    expect(userProgressState.stars, beforeStars + 15);
  });

  test('loadSavedLocale restores persisted Arabic locale', () async {
    SharedPreferences.setMockInitialValues({'stitch_app_locale': 'ar'});
    await userProgressState.loadSavedLocale();
    expect(userProgressState.locale, const Locale('ar'));
    expect(userProgressState.textDirection, TextDirection.rtl);
  });
}
