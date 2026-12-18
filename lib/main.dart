import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/localization/app_localizations.dart';
import 'core/theme/app_theme.dart';
import 'features/welcome/presentation/welcome_screen.dart';
import 'models/user_progress_state.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await userProgressState.loadSavedLocale();

  // Set system UI overlay style for seamless, distraction-free edge-to-edge
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  runApp(const StitchAdhdLearningApp());
}

class StitchAdhdLearningApp extends StatelessWidget {
  const StitchAdhdLearningApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: userProgressState,
      builder: (context, _) {
        return MaterialApp(
          title: 'Stitch - Sensory ADHD Learning Adventure',
          debugShowCheckedModeBanner: false,
          locale: userProgressState.locale,
          supportedLocales: const [
            Locale('en'),
            Locale('ar'),
          ],
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          builder: (context, child) {
            return Directionality(
              textDirection: userProgressState.textDirection,
              child: child ?? const SizedBox.shrink(),
            );
          },
          theme: AppTheme.lightTheme,
          scrollBehavior: const MaterialScrollBehavior().copyWith(
            physics: const BouncingScrollPhysics(),
          ),
          home: const WelcomeScreen(),
        );
      },
    );
  }
}
