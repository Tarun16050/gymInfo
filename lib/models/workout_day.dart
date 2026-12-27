import 'exercise.dart';

/// One exercise as it is done on a given day: a day can change sets and reps.
class WorkoutItem {
  const WorkoutItem(this.exercise, this.sets, this.reps);
  WorkoutItem.plain(this.exercise)
      : sets = exercise.sets,
        reps = exercise.reps;

  final Exercise exercise;
  final int sets;
  final L10nText reps;

  String scheme(String lang) =>
      sets == 1 ? reps.of(lang) : '$sets × ${reps.of(lang)}';
}

class WorkoutDay {
  const WorkoutDay({
    required this.index,
    required this.day,
    required this.title,
    required this.items,
    this.note,
  });

  /// 0 is Monday, 6 is Sunday.
  final int index;
  final L10nText day;
  final L10nText title;
  final L10nText? note;
  final List<WorkoutItem> items;

  bool get isRest => items.isEmpty;
}

class TopicRow {
  const TopicRow(this.title, this.body, this.exerciseId);
  final L10nText title;
  final L10nText body;
  final String? exerciseId;
}

class Topic {
  const Topic(this.id, this.name, this.summary, this.rows);
  final String id;
  final L10nText name;
  final L10nText summary;
  final List<TopicRow> rows;
}
