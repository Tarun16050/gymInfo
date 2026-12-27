import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/exercise.dart';
import '../models/workout_day.dart';

/// Everything the app shows, read from assets/data/plan.json.
class Plan {
  Plan(this.exercises, this.days, this.topics)
      : byId = {for (final e in exercises) e.id: e};

  factory Plan.parse(String source) {
    final j = jsonDecode(source) as Map<String, dynamic>;
    final exercises = [
      for (final e in j['exercises'] as List) Exercise.fromJson(e),
    ];
    final byId = {for (final e in exercises) e.id: e};
    final days = <WorkoutDay>[];
    for (final (i, d) in (j['days'] as List).indexed) {
      days.add(WorkoutDay(
        index: i,
        day: L10nText.fromJson(d['day']),
        title: L10nText.fromJson(d['title']),
        note: d['note'] == null ? null : L10nText.fromJson(d['note']),
        items: [
          for (final it in d['items'] as List)
            WorkoutItem(
              byId[it['exerciseId']]!,
              it['sets'] as int? ?? byId[it['exerciseId']]!.sets,
              it['reps'] == null
                  ? byId[it['exerciseId']]!.reps
                  : L10nText.fromJson(it['reps']),
            ),
        ],
      ));
    }
    final topics = [
      for (final t in j['topics'] as List)
        Topic(
          t['id'] as String,
          L10nText.fromJson(t['name']),
          L10nText.fromJson(t['summary']),
          [
            for (final r in t['rows'] as List)
              TopicRow(L10nText.fromJson(r['title']),
                  L10nText.fromJson(r['body']), r['exerciseId'] as String?),
          ],
        ),
    ];
    return Plan(exercises, days, topics);
  }

  static Future<Plan> load() async =>
      Plan.parse(await rootBundle.loadString('assets/data/plan.json'));

  final List<Exercise> exercises;
  final Map<String, Exercise> byId;
  final List<WorkoutDay> days;
  final List<Topic> topics;
}
