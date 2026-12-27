import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_starter/data/app_state.dart';
import 'package:gym_starter/data/plan.dart';
import 'package:gym_starter/main.dart';
import 'package:gym_starter/models/workout_day.dart';
import 'package:gym_starter/screens/basics_screen.dart';
import 'package:gym_starter/screens/day_screen.dart';
import 'package:gym_starter/screens/exercise_screen.dart';
import 'package:gym_starter/screens/home_screen.dart';
import 'package:gym_starter/screens/library_screen.dart';
import 'package:gym_starter/screens/safety_screen.dart';
import 'package:gym_starter/screens/settings_screen.dart';
import 'package:gym_starter/screens/timer_screen.dart';
import 'package:gym_starter/screens/topic_screen.dart';
import 'package:gym_starter/screens/welcome_screen.dart';
import 'package:gym_starter/theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  final plan = Plan.parse(File('assets/data/plan.json').readAsStringSync());
  var vibrations = 0;

  Future<AppState> state(Map<String, Object> saved, {DateTime? now}) async {
    SharedPreferences.setMockInitialValues(saved);
    return AppState(plan, await SharedPreferences.getInstance(),
        now: () => now ?? DateTime(2026, 12, 28, 9));
  }

  setUpAll(() async {
    for (final (family, files) in [
      ('Anek', ['Anek-Regular', 'Anek-SemiBold', 'Anek-Bold']),
      ('AnekHead', ['AnekHead-Bold']),
    ]) {
      final l = FontLoader(family);
      for (final f in files) {
        l.addFont(Future.value(ByteData.sublistView(
            File('assets/fonts/$f.ttf').readAsBytesSync())));
      }
      await l.load();
    }
  });

  setUp(() {
    vibrations = 0;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(const MethodChannel('gym_starter/device'),
            (call) async {
      if (call.method == 'vibrate') vibrations++;
      return null;
    });
  });

  Future<void> settle(WidgetTester t) async {
    await t.pump();
    await t.pump(const Duration(milliseconds: 600));
  }

  void phone(WidgetTester t, Size size) {
    t.view.physicalSize = size;
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
  }

  testWidgets('first launch shows Welcome and Safety, the next one Home',
      (t) async {
    phone(t, const Size(390, 844));
    final app = await state({});
    await t.pumpWidget(GymApp(state: app));
    expect(find.byType(WelcomeScreen), findsOneWidget);
    await t.tap(find.text('Get started'));
    await settle(t);
    await t.tap(find.text('I understand'));
    await settle(t);
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.byType(SafetyScreen), findsNothing);

    final again = await state({'seenSafety': app.seenSafety});
    await t.pumpWidget(GymApp(key: UniqueKey(), state: again));
    expect(find.byType(HomeScreen), findsOneWidget);
  });

  testWidgets('a full Monday workout ends ticked', (t) async {
    phone(t, const Size(390, 844));
    final app = await state({'seenSafety': true});
    await t.pumpWidget(GymApp(state: app));
    await t.tap(find.text('Start workout'));
    await settle(t);
    await t.tap(find.text('Chest Press Machine'));
    await settle(t);
    for (final item in plan.days[0].items) {
      expect(find.text(item.exercise.name.en), findsWidgets);
      for (var n = 1; n <= item.sets; n++) {
        await t.tap(find.text('Finish set $n of ${item.sets}'));
        await settle(t);
        if (n < item.sets) {
          expect(find.byType(TimerScreen), findsOneWidget);
          await t.tap(find.text('End rest'));
          await settle(t);
        }
      }
    }
    expect(find.byType(DayScreen), findsOneWidget);
    expect(find.text('5 of 5 done'), findsOneWidget);
    expect(app.daysComplete, 1);
  });

  testWidgets('rest timer counts down, pauses and vibrates once at 0',
      (t) async {
    phone(t, const Size(390, 844));
    final app = await state({'seenSafety': true});
    await t.pumpWidget(AppScope(
        state: app,
        child: MaterialApp(
            theme: gymTheme(false),
            home: TimerScreen.rest(
                item: plan.days[0].items[0], seconds: 60, set: 2))));
    expect(find.text('1:00'), findsOneWidget);
    await t.pump(const Duration(seconds: 10));
    expect(find.text('0:50'), findsOneWidget);
    await t.tap(find.text('Pause'));
    await t.pump(const Duration(seconds: 30));
    expect(find.text('0:50'), findsOneWidget);
    await t.tap(find.text('Resume'));
    await t.pump(const Duration(seconds: 49));
    expect(vibrations, 0);
    await t.pump(const Duration(seconds: 2));
    await t.pump(const Duration(seconds: 5));
    expect(find.text('0:00'), findsOneWidget);
    expect(vibrations, 1);
    await t.tap(find.text('90 sec'));
    await t.pump();
    expect(find.text('1:30'), findsOneWidget);
    await t.pumpWidget(const SizedBox());
  });

  testWidgets('plank opens a countdown before the set counts', (t) async {
    phone(t, const Size(390, 844));
    final app = await state({'seenSafety': true});
    await t.pumpWidget(AppScope(
        state: app,
        child: MaterialApp(
            theme: gymTheme(false),
            home: ExerciseScreen(items: plan.days[3].items, index: 3, day: 3))));
    await t.tap(find.text('Start set 1 of 3'));
    await settle(t);
    expect(find.text('0:30'), findsOneWidget);
    await t.pump(const Duration(seconds: 31));
    await t.tap(find.text('Continue'));
    await settle(t);
    await settle(t);
    expect(find.text('Take a rest'), findsOneWidget);
    await t.tap(find.text('End rest'));
    await settle(t);
    expect(find.text('Start set 2 of 3'), findsOneWidget);
  });

  testWidgets('language switch, library search and filters', (t) async {
    phone(t, const Size(390, 844));
    final app = await state({'seenSafety': true});
    await t.pumpWidget(GymApp(state: app));
    expect(find.text('Monday'), findsWidgets);
    await t.tap(find.text('हिंदी'));
    await settle(t);
    expect(find.text('सोमवार'), findsWidgets);
    await t.tap(find.text('एक्सरसाइज़'));
    await settle(t);
    await t.enterText(find.byType(TextField), 'plank');
    await settle(t);
    expect(find.text('प्लैंक'), findsOneWidget);
    await t.enterText(find.byType(TextField), 'zzzz');
    await settle(t);
    expect(find.text('कोई एक्सरसाइज़ नहीं मिली। दूसरा नाम लिखें।'), findsOneWidget);
  });

  // Any overflow in these screens fails the test.
  final screens = <String, Widget Function()>{
    'welcome': () => const WelcomeScreen(),
    'safety': () => const SafetyScreen(),
    'home': () => const Scaffold(body: HomeScreen()),
    'day': () => DayScreen(day: plan.days[4]),
    'exercise': () => ExerciseScreen(
        items: [for (final e in plan.exercises) WorkoutItem.plain(e)],
        index: plan.exercises.indexWhere((e) => e.id == 'one_arm_row')),
    'rest': () => TimerScreen.rest(
        item: plan.days[3].items[0], seconds: 60, set: 2),
    'countdown': () => TimerScreen.exercise(
        item: plan.days[5].items[0], seconds: 900, set: 1),
    'library': () => const Scaffold(body: LibraryScreen()),
    'basics': () => const Scaffold(body: BasicsScreen()),
    'topic': () => TopicScreen(topic: plan.topics[2]),
    'settings': () => const SettingsScreen(),
  };
  for (final lang in ['en', 'hi']) {
    for (final (size, scale) in [
      (const Size(320, 568), 1.0),
      (const Size(320, 640), 1.6),
      (const Size(390, 844), 1.3),
      (const Size(800, 1280), 1.0),
    ]) {
      testWidgets('no cut-off text: $lang, ${size.width.toInt()}, x$scale',
          (t) async {
        phone(t, size);
        final app = await state({'seenSafety': true, 'lang': lang},
            now: DateTime(2026, 12, 31, 9));
        for (final e in screens.entries) {
          await t.pumpWidget(AppScope(
            state: app,
            child: MaterialApp(
              key: ValueKey(e.key),
              theme: gymTheme(false),
              builder: (c, child) => MediaQuery(
                  data: MediaQuery.of(c)
                      .copyWith(textScaler: TextScaler.linear(scale)),
                  child: child!),
              home: e.value(),
            ),
          ));
          await t.pump(const Duration(milliseconds: 300));
          expect(t.takeException(), isNull, reason: e.key);
        }
        await t.pumpWidget(const SizedBox());
      });
    }
  }
}
