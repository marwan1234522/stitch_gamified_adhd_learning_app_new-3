import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Bilingual (English / Arabic) string catalog for the Stitch ADHD Learning App.
class AppLocalizations {
  final Locale locale;

  const AppLocalizations(this.locale);

  bool get isArabic => locale.languageCode == 'ar';

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        const AppLocalizations(Locale('en'));
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  String _t(String en, String ar) => isArabic ? ar : en;

  // App Title
  String get appTitle => _t(
        'Stitch - Sensory ADHD Learning Adventure',
        'ستيتش - مغامرة التعلم الحسية',
      );

  // Language Toggle Labels
  String get languageSectionTitle => _t('App Language 🌐', 'لغة التطبيق 🌐');
  String get languageSectionSubtitle => _t(
        'Switch comfortably between English and Arabic',
        'بدّل بسهولة بين العربية والإنجليزية',
      );
  String get englishLabel => 'English';
  String get arabicLabel => 'العربية';
  String get englishShort => 'EN';
  String get arabicShort => 'العربية';

  // Bottom Navigation
  String get navHome => _t('Home', 'الرئيسية');
  String get navLearn => _t('Learn', 'تعلّم');
  String get navGames => _t('Games', 'الألعاب');
  String get navRewards => _t('Rewards', 'المكافآت');
  String get navProfile => _t('Profile', 'ملفي');

  // Welcome Mascot Overlay
  String get welcomeBadge => _t('Welcome, Explorer!', 'أهلاً بك يا مستكشف!');
  String get welcomeTitle => _t("Hi, Champ! I'm Pip 👋", 'مرحباً يا بطل! أنا بيب 👋');
  String get welcomeSubtitle => _t(
        'Ready for a calm learning adventure? No rush, no timers — just one fun step at a time!',
        'هل أنت مستعد لمغامرة تعلم هادئة؟ لا عجلة ولا مؤقت — خطوة ممتعة واحدة في كل مرة!',
      );
  String get calmPaceChip => _t('Calm Pace', 'وتيرة هادئة');
  String get earnStarsChip => _t('Earn Stars', 'اجمع النجوم');
  String get letsExploreCta => _t("Let's Explore!", 'هيا نستكشف!');
  String get mascotTapHint => _t('Tap Pip to say hi!', 'اضغط على بيب للترحيب!');
  List<String> get mascotCheers => isArabic
      ? const [
          'أنت رائع اليوم! ✨',
          'خطوة بخطوة، أنت بطل! 🌟',
          'مستعد لمغامرة هادئة؟ 🚀',
        ]
      : const [
          'Yay! You’ve got this! ✨',
          'One fun step at a time! 🌟',
          'Ready to shine today? 🚀',
        ];
  String get starMascotCheer => _t(
        'Super focus! Keep shining! ⭐',
        'تركيز رائع! واصل التألق! ⭐',
      );

  // Shared Star Chip & Snackbars
  String starChipSnack(int stars) => _t(
        '🌟 You have earned $stars Focus Stars! Great job!',
        '🌟 لقد جمعت $stars نجمة تركيز! عمل رائع!',
      );

  // Home Screen
  String get hiChamp => _t('Hi, Champ! 👋', 'مرحباً يا بطل! 👋');
  String levelExplorer(int level) =>
      _t('Level $level Explorer', 'مستكشف المستوى $level');
  String get notificationsCaughtUp => _t(
        '🔔 You are all caught up! Ready for adventure?',
        '🔔 لا توجد إشعارات جديدة! هل أنت مستعد للمغامرة؟',
      );

  // Daily Goal Card
  String get dailyGoal => _t('Daily Goal', 'هدف اليوم');
  String get keepItUp => _t('Keep it up!', 'أحسنت، واصل التقدم!');
  String get doingGreatToday =>
      _t("You're doing great today.", 'أداؤك رائع اليوم.');
  String get progressLabel => _t('Progress', 'التقدم');
  String lessonsDoneCount(int done, int target) => _t(
        '$done / $target Lessons Done',
        'تم إنجاز $done من $target دروس',
      );

  // Home Categories
  String get catMap => _t('Map', 'الخريطة');
  String get catMath => _t('Math', 'الرياضيات');
  String get catStories => _t('Stories', 'القصص');
  String get catArt => _t('Art', 'الفنون');

  // Adventure Path
  String get adventurePath => _t('Adventure Path', 'مسار المغامرة');
  String get adventurePathSubtitle => _t(
        'Tap a stepping stone island to play!',
        'اضغط على إحدى الجزر للبدء باللعب!',
      );
  String get chapter1 => _t('Chapter 1', 'الفصل 1');
  String get stage1Label => _t('Stage 1', 'المرحلة 1');
  String get jungleExplorerTitle =>
      _t('Jungle Explorer 🌴', 'مستكشف الأدغال 🌴');
  String get jungleExplorerSnack => _t(
        'Jungle Explorer 🌴 (Stage 1 Completed: 60%)',
        'مستكشف الأدغال 🌴 (المرحلة 1 مكتملة: 60%)',
      );
  String get stage2Label =>
      _t('Stage 2 • Numbers 1-10', 'المرحلة 2 • الأرقام 1-10');
  String get dinoMathTitle =>
      _t('Dino Math Quest 🦖', 'مهمة دينو للرياضيات 🦖');
  String get dinoMathSubtitle =>
      _t('Ready to jump in!', 'جاهز للانطلاق!');
  String get dinoMathLaunched =>
      _t('Dino Math Quest 🦖 Launched!', 'انطلقت مهمة دينو للرياضيات 🦖!');
  String get currentQuest => _t('Current Quest', 'المهمة الحالية');
  String get goAction => _t('Go', 'انطلق');
  String get stage3Label => _t('Stage 3 • Next Up', 'المرحلة 3 • التالي');
  String get starrySkyTitle => _t('Starry Sky 🚀', 'سماء النجوم 🚀');
  String get starrySkyLockedSnack => _t(
        'Complete Stage 2 to unlock Starry Sky 🚀!',
        'أكمل المرحلة 2 لفتح سماء النجوم 🚀!',
      );

  // Quick Actions & Streak
  String get resumeLabel => _t('Resume', 'متابعة');
  String get continueLearning => _t('Continue Learning', 'أكمل التعلم');
  String get sensoryReset => _t('Sensory Reset', 'استراحة حسية');
  String get takeCalmBreak => _t('Take a Calm Break 🧘', 'خذ استراحة هادئة 🧘');
  String streakDaysInRow(int days) =>
      _t('$days Days in a Row!', '$days أيام متتالية!');
  String get streakSubtitle =>
      _t('You are making super progress!', 'أنت تحقق تقدماً مذهلاً!');
  String get dayMon => _t('M', 'ن');
  String get dayTue => _t('T', 'ث');
  String get dayWed => _t('W', 'ر');

  // Calm Break Modal
  String get calmModalTitle => _t('Sensory Reset & Calm', 'استراحة حسية وهدوء');
  String get calmModalSubtitle => _t(
        'Follow the squishy breathing bubble at your own pace.',
        'اتبع فقاعة التنفس اللطيفة بالسرعة التي تناسبك.',
      );
  String get breatheIn => _t('Breathe in slowly...', 'تنفس ببطء للداخل...');
  String get breatheOut => _t('Gently breathe out...', 'أخرج النفس بلطف...');
  String get feelRefreshed => _t('I Feel Refreshed! 🌟', 'أشعر بالانتعاش! 🌟');

  // Learn Screen
  String get mathQuestHeader => _t('Math Quest', 'مهمة الرياضيات');
  String get readyToExploreMap =>
      _t('Ready to explore the map!', 'جاهز لاستكشاف الخريطة!');
  String get dailyDiscovery => _t('DAILY DISCOVERY', 'اكتشاف اليوم');
  String get letsMakeMathFun =>
      _t("Let's Make\nMath Fun!", 'لنجعل الرياضيات\nممتعة!');
  String get catAll => _t('All', 'الكل');
  String get catBasics => _t('Basics', 'الأساسيات');
  String get catNumbers => _t('Numbers', 'الأرقام');
  String get catShapes => _t('Shapes', 'الأشكال');

  // Lesson Modules
  String get lessonCountingTitle => _t('Counting Fun', 'متعة العد');
  String get lessonCountingSub =>
      _t('Learn numbers 1 to 10', 'تعلّم الأرقام من 1 إلى 10');
  String get lessonCountingQ =>
      _t('How many stars are in 3 + 2?', 'كم نجمة في 3 + 2؟');

  String get lessonAddSubTitle => _t('Add & Subtract', 'الجمع والطرح');
  String get lessonAddSubSub =>
      _t('Learn basic addition & minus', 'تعلّم الجمع والطرح البسيط');
  String get lessonAddSubQ => _t('What is 4 + 3?', 'ما ناتج 4 + 3؟');

  String get lessonShapesTitle => _t('Shapes Around Us', 'الأشكال من حولنا');
  String get lessonShapesSub => _t(
        'Explore circles, squares & more',
        'استكشف الدوائر والمربعات والمزيد',
      );
  String get lessonShapesQ => _t(
        'How many sides does a triangle have?',
        'كم ضلعاً للمثلث؟',
      );

  String get lessonPatternsTitle => _t('Patterns Play', 'لعبة الأنماط');
  String get lessonPatternsSub =>
      _t('Find and solve sequence puzzles', 'اكتشف وحل ألغاز التسلسل');
  String get lessonPatternsQ =>
      _t('What comes next: 🔵 🔴 🔵 ___?', 'ماذا يأتي بعد: 🔵 🔴 🔵 ___؟');

  String get lessonCorrectFeedback => _t(
        '🌟 Brilliant! +15 Focus Stars Earned!',
        '🌟 رائع! حصلت على +15 نجمة تركيز!',
      );
  String get lessonTryAgainFeedback => _t(
        '🌱 Nice try! Give it another go!',
        '🌱 محاولة جميلة! جرّب مرة أخرى!',
      );
  String get keepExploring => _t('Keep Exploring! 🚀', 'تابع الاستكشاف! 🚀');
  String get cancel => _t('Cancel', 'إلغاء');

  // Games Hub
  String get gamesHubTitle => _t('Games Hub 🎮', 'ركن الألعاب 🎮');
  String get welcomeToGamesHub =>
      _t('Welcome to Games Hub!', 'أهلاً بك في ركن الألعاب!');
  String get dailyAdventure => _t('Daily Adventure ✨', 'مغامرة اليوم ✨');
  String get brainPlayground => _t('Brain Playground', 'ملعب العقل');
  String get brainPlaygroundSub => _t(
        'Quick & fun focus games crafted for your happy brain!',
        'ألعاب تركيز سريعة وممتعة مصممة لعقلك السعيد!',
      );
  String get playNow => _t('Play Now', 'العب الآن');
  String get freeChoice => _t('Free Choice', 'اختيار حر');
  String get gameChipAll => _t('All 🌟', 'الكل 🌟');
  String get gameChipMemory => _t('Memory 🧩', 'الذاكرة 🧩');
  String get gameChipColor => _t('Color Calm 🎨', 'هدوء الألوان 🎨');
  String get gameChipPuzzles => _t('Puzzles 🔍', 'الألغاز 🔍');
  String get gameChipMath => _t('Math Action 🔢', 'تحدي الحساب 🔢');

  String get gameBubbleTitle => _t('Bubble Pop Calm', 'فرقعة الفقاعات الهادئة');
  String get gameBubbleSub =>
      _t('Pop numbers in gentle order', 'فرقع الأرقام بترتيب لطيف');
  String get tagZenSpeed => _t('Zen / Low Speed', 'هادئة / سرعة بطيئة');
  String get stars15 => _t('★ +15 Stars', '★ +15 نجمة');

  String get gameDinoTitle => _t('Dino Pattern Match', 'مطابقة أنماط دينو');
  String get gameDinoSub =>
      _t('Match colors & shapes with Dino', 'طابق الألوان والأشكال مع دينو');
  String get tagFocusBooster => _t('Focus Booster', 'معزز التركيز');
  String get stars20 => _t('★ +20 Stars', '★ +20 نجمة');

  String get gameMazeTitle => _t('Spatial Cosmic Maze', 'متاهة الفضاء الكونية');
  String get gameMazeSub =>
      _t('Guide the spaceship home safely', 'وجّه سفينة الفضاء بأمان');
  String get tagSpatialCalm => _t('Spatial Calm', 'هدوء مكاني');
  String get stars25 => _t('★ +25 Stars', '★ +25 نجمة');
  String get mazeSnack => _t(
        'Spatial Cosmic Maze ready for takeoff! 🚀',
        'متاهة الفضاء جاهزة للإقلاع! 🚀',
      );

  String get gameSoundTitle => _t('Sound Garden Harmony', 'حديقة الأصوات الهادئة');
  String get gameSoundSub =>
      _t('Tap soft musical notes to relax', 'اضغط النغمات اللطيفة للاسترخاء');
  String get tagSensoryAudio => _t('Sensory Audio', 'صوت مريح');
  String get gamesFooter => _t(
        '🌱 Zero rush • Relaxed play with no game-over pressure',
        '🌱 بلا استعجال • لعب مريح بدون ضغط الخسارة',
      );

  // Game Dialogs
  String get bubbleDialogSub => _t(
        'Pop the friendly bubbles in any order you like!',
        'فرقع الفقاعات اللطيفة بأي ترتيب تحبه!',
      );
  String get bubbleSuccess => _t(
        '🎉 All bubbles popped! +15 Stars Earned!',
        '🎉 فرقعت كل الفقاعات! +15 نجمة مكتسبة!',
      );
  String get playAgainBubble => _t('Play Again 🫧', 'العب مجدداً 🫧');
  String get done => _t('Done', 'تم');
  String get backToGames => _t('Back to Games', 'العودة للألعاب');

  String get dinoDialogSub => _t(
        'Follow Dino’s cozy sequence of colors!',
        'اتبع تسلسل ألوان دينو اللطيف!',
      );
  String get dinoSuccess => _t(
        '🌟 Pattern Complete! +20 Stars Earned!',
        '🌟 اكتمل النمط! +20 نجمة مكتسبة!',
      );
  String get playAgainDino => _t('Play Again 🦖', 'العب مجدداً 🦖');
  String get backToHub => _t('Back to Hub', 'العودة للقائمة');

  String get soundDialogSub => _t(
        'Tap the chime bars to play peaceful melodies',
        'اضغط قضبان الرنين لعزف ألحان هادئة',
      );
  String get soundSuccess => _t(
        '🌸 Peaceful Chimes Harmonized! +15 Stars!',
        '🌸 تناغمت الألحان الهادئة! +15 نجمة!',
      );
  String get doneMusic => _t('Done 🎶', 'تم 🎶');
  String get keepListening => _t('Keep Listening', 'استمر بالاستماع');

  // Rewards Screen
  String get rewardsHubTitle => _t('Rewards Hub', 'مركز المكافآت');
  String get rewardsSavedSnack =>
      _t('🌟 Rewards Hub saved!', '🌟 تم حفظ مركز المكافآت!');
  String get levelComplete => _t('Level Complete!', 'اكتمل المستوى!');
  String get heroStarTitle => _t(
        "Great Job,\nYou're a Star! ⭐",
        'عمل رائع،\nأنت نجم متألق! ⭐',
      );
  String get heroStarSub => _t(
        'Keep learning and earn awesome rewards.',
        'واصل التعلم واحصل على مكافآت مذهلة.',
      );
  String get dailyDopamineBoost =>
      _t('Daily Dopamine Boost Earned', 'تم كسب دفعة التحفيز اليومية');
  String get yourProgress => _t('Your Progress', 'تقدمك');
  String get statLessonsCompleted => _t('Lessons Completed', 'الدروس المكتملة');
  String get statCurrentStreak => _t('Current Streak', 'سلسلة الأيام');
  String statDays(int d) => _t('$d days', '$d أيام');
  String get statBadgesEarned => _t('Badges Earned', 'الأوسمة المكتسبة');
  String get badgesSection => _t('Badges', 'الأوسمة');
  String get seeAll => _t('See all', 'عرض الكل');
  String get allBadgesSnack => _t(
        'All 5 explorer badges are active & shiny!',
        'جميع أوسمة المستكشف الـ 5 نشطة ومتلألئة!',
      );
  String badgeUnlockedSnack(String title) => _t(
        '🏅 Unlocked: $title! Super learning star!',
        '🏅 تم فتح: $title! نجم تعلم خارق!',
      );
  String get badgeFirstSteps => _t('First Steps', 'الخطوات الأولى');
  String get badgeMathGenius => _t('Math Genius', 'عبقري الرياضيات');
  String get badgeScienceStar => _t('Science Star', 'نجم العلوم');
  String get badgeStoryLover => _t('Story Lover', 'محب القصص');
  String get weeklyChallenge => _t('Weekly Challenge', 'التحدي الأسبوعي');
  String get weeklyGoalText =>
      _t('Complete 10 lessons this week', 'أكمل 10 دروس هذا الأسبوع');
  String get weeklyCalmHint => _t(
        'Zero rush • Take breaks whenever you like!',
        'لا عجلة • خذ استراحة متى شئت!',
      );

  // Gift Box Dialog
  String get giftOpenedTitle => _t('Surprise Unlocked! 🎉', 'تم فتح المفاجأة! 🎉');
  String get giftPromptTitle =>
      _t('Tap to Open Your Gift! 🎁', 'اضغط لفتح هديتك! 🎁');
  String get giftOpenedSub => _t(
        'You received +50 Focus Stars & the Explorer Super Cape!',
        'حصلت على +50 نجمة تركيز وعباءة المستكشف الخارقة!',
      );
  String get giftPromptSub => _t(
        'A special reward for your steady weekly learning journey.',
        'مكافأة خاصة لرحلتك التعليمية المستمرة هذا الأسبوع.',
      );
  String get hooray => _t('Hooray! 🌟', 'رائع! 🌟');
  String get unwrapGift => _t('Unwrap Mystery Gift', 'افتح الهدية الغامضة');

  // Profile & Parent Zone
  String get profileTitle => _t('My Adventure Profile', 'ملف مغامرتي');
  String get profileActiveSnack =>
      _t('Profile active!', 'الملف الشخصي نشط!');
  String get explorerName => _t('Marion 🌟', 'ماريون 🌟');
  String get level2Badge =>
      _t('Level 2 Focus Explorer', 'مستكشف التركيز - المستوى 2');
  String get dailyStreakMaster =>
      _t('Daily Streak Master 🚀', 'بطل السلسلة اليومية 🚀');
  String get focusEnergyXp => _t('Focus Energy XP', 'طاقة التركيز XP');
  String xpToLevel3(int xp, int target) =>
      _t('$xp / $target XP to Level 3', '$xp / $target نقطة للمستوى 3');
  String get level2Label => _t('Level 2', 'المستوى 2');
  String get level3Label => _t('Level 3', 'المستوى 3');
  String get nextSpaceCadet =>
      _t('Next: Space Cadet Badge', 'التالي: وسام رائد الفضاء');
  String get totalStarsLabel => _t('Total Stars', 'مجموع النجوم');
  String get streakLabel => _t('Streak', 'السلسلة');
  String streakDaysCap(int d) => _t('$d Days', '$d أيام');
  String get questsWonLabel => _t('Quests Won', 'المهام المنجزة');
  String get sensoryPrefsTitle =>
      _t('Sensory & Focus Preferences 🎧', 'تفضيلات الحواس والتركيز 🎧');
  String get sensoryPrefsSub => _t(
        'Tailor visual pace and auditory calm',
        'خصّص سرعة العرض والهدوء السمعي',
      );
  String get calmModeTitle =>
      _t('Calm Mode (Reduce Animations)', 'الوضع الهادئ (تقليل الحركة)');
  String get calmModeSub =>
      _t('Softer motion for easy focus', 'حركة ألطف لتركيز أسهل');
  String get zenSoundsTitle =>
      _t('Background Zen Sounds', 'أصوات هدوء في الخلفية');
  String get zenSoundsSub =>
      _t('Gentle nature & white noise', 'أصوات طبيعة لطيفة وضوضاء بيضاء');
  String get takeBreakEvery => _t('Take a break every', 'خذ استراحة كل');
  String get recommended => _t('Recommended', 'موصى به');
  String minsLabel(int m) => _t('$m min', '$m د');
  String get parentDashboardTitle => _t('Parent Dashboard 🔒', 'لوحة الوالدين 🔒');
  String get secured => _t('Secured', 'محمي');
  String get parentDashboardSub => _t(
        'View focus time, milestone reports & adjust difficulty',
        'عرض وقت التركيز وتقارير الإنجاز وضبط الصعوبة',
      );
  String get enterParentZone =>
      _t('Enter Parent Zone (Hold 3s)', 'دخول منطقة الوالدين');

  // Parental Gate Dialog
  String get pinError => _t(
        'Please enter a 4-digit parent PIN (e.g., 1 2 3 4)',
        'الرجاء إدخال رمز PIN من 4 أرقام (مثلاً 1234)',
      );
  String get parentalVerification =>
      _t('Parental Verification', 'التحقق من الوالدين');
  String get enterPinPrompt => _t(
        'Enter your 4-digit PIN to access parent controls.',
        'أدخل رمز PIN من 4 أرقام للوصول إلى إعدادات الوالدين.',
      );
  String get unlock => _t('Unlock', 'فتح القفل');
  String get parentDashboardClean => _t('Parent Dashboard', 'لوحة الوالدين');
  String dailyTimeLimit(int mins) => _t(
        'Daily Focus Time Limit: $mins mins',
        'حد وقت التركيز اليومي: $mins دقيقة',
      );
  String get learningPaceDifficulty =>
      _t('Learning Pace Difficulty', 'مستوى صعوبة التعلم');
  String difficultyLabel(String mode) {
    switch (mode) {
      case 'Gentle':
        return _t('Gentle', 'لطيف');
      case 'Balanced':
        return _t('Balanced', 'متوازن');
      case 'Challenging':
        return _t('Challenging', 'متقدم');
      default:
        return mode;
    }
  }

  String get parentSettingsSaved => _t(
        'Parental settings saved successfully!',
        'تم حفظ إعدادات الوالدين بنجاح!',
      );
  String get saveAndClose => _t('Save & Close', 'حفظ وإغلاق');
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      locale.languageCode == 'en' || locale.languageCode == 'ar';

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(AppLocalizations(locale));
  }

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppLocalizations> old) =>
      false;
}

extension AppLocalizationContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
