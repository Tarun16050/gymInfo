import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:gym_starter/data/app_state.dart';
import 'package:gym_starter/data/plan.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  final plan = Plan.parse(File('assets/data/plan.json').readAsStringSync());

  test('Monday to Saturday have 5 exercises each and Sunday is rest', () {
    expect(plan.days.length, 7);
    for (final d in plan.days.take(6)) {
      expect(d.items.length, 5, reason: d.day.en);
    }
    expect(plan.days.last.isRest, isTrue);
  });

  test('the weekly plan uses the 27 exercises of the SRS', () {
    final ids = {
      for (final d in plan.days)
        for (final i in d.items) i.exercise.id
    };
    expect(ids.length, 27);
  });

  test('every exercise is complete in both languages', () {
    final hindi = RegExp(r'[\u0900-\u097F]');
    for (final e in plan.exercises) {
      expect(e.stepsEn.length, 3, reason: e.id);
      expect(e.stepsHi.length, 3, reason: e.id);
      for (final t in [e.name, e.muscle, e.breathing, e.mistake]) {
        expect(t.en, isNotEmpty);
        expect(hindi.hasMatch(t.hi), isTrue, reason: '${e.id}: ${t.hi}');
      }
    }
  });

  test('every exercise has its video, two pictures and muscle map', () {
    for (final e in plan.exercises) {
      for (final f in [e.video, e.startImage, e.endImage, e.muscleMap]) {
        expect(File(f).existsSync(), isTrue, reason: f);
      }
    }
  });

  group('progress', () {
    late DateTime now;
    Future<AppState> open() async =>
        AppState(plan, await SharedPreferences.getInstance(), now: () => now);
    setUp(() {
      SharedPreferences.setMockInitialValues({});
      now = DateTime(2026, 12, 28, 9); // a Monday
    });

    test('today follows the phone date', () async {
      final s = await open();
      for (var i = 0; i < 7; i++) {
        now = DateTime(2026, 12, 28 + i, 23, 59);
        expect(s.todayIndex, i);
      }
    });

    test('starts in English with six workout days', () async {
      final s = await open();
      expect(s.lang, 'en');
      expect(s.workoutDays, [0, 1, 2, 3, 4, 5]);
    });

    test('easy start keeps Mon, Wed, Fri for two weeks only', () async {
      final s = await open();
      s.setEasyStart(true);
      expect(s.workoutDays, [0, 2, 4]);
      now = DateTime(2027, 1, 10); // Sunday of week 2
      expect(s.easyWeek, 2);
      now = DateTime(2027, 1, 11); // Monday of week 3
      expect(s.easyWeek, isNull);
      expect(s.workoutDays, [0, 1, 2, 3, 4, 5]);
    });

    test('ticks are saved and a new week starts empty', () async {
      var s = await open();
      for (final i in plan.days[0].items) {
        s.setDone(0, i.exercise.id, true);
      }
      s = await open();
      expect(s.dayComplete(0), isTrue);
      expect(s.daysComplete, 1);
      now = DateTime(2027, 1, 4);
      expect(s.doneCount(0), 0);
    });
  });
}
