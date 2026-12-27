import 'package:material_ui/material_ui.dart';

import '../data/app_state.dart';
import '../data/strings.dart';
import '../models/workout_day.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'exercise_screen.dart';

class DayScreen extends StatelessWidget {
  const DayScreen({super.key, required this.day});
  final WorkoutDay day;

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context), s = S.of(context);
    final c = GymColors.of(context);
    Widget band(String title, String body) => Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
          decoration: BoxDecoration(
              color: c.tint, borderRadius: BorderRadius.circular(16)),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: bold),
            Text(body, style: const TextStyle(height: 1.3)),
          ]),
        );
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            BackLink(day.day.of(s.lang)),
            Text(day.title.of(s.lang), style: heading(32)),
            Text(s.doneOf(app.doneCount(day.index), day.items.length),
                style: TextStyle(color: c.muted)),
            if (day.note != null) Text(day.note!.of(s.lang)),
            const SizedBox(height: 12),
            band(s.warmUp, s.warmUpBody),
            for (final (i, item) in day.items.indexed) ...[
              const SizedBox(height: 10),
              _ItemCard(day: day, index: i, item: item),
            ],
            const SizedBox(height: 10),
            band(s.coolDown, s.coolDownBody),
          ],
        ),
      ),
    );
  }
}

class _ItemCard extends StatelessWidget {
  const _ItemCard({required this.day, required this.index, required this.item});
  final WorkoutDay day;
  final int index;
  final WorkoutItem item;

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context), s = S.of(context);
    final c = GymColors.of(context);
    final e = item.exercise;
    final name = e.name.of(s.lang);
    final done = app.isDone(day.index, e.id);
    return Material(
      color: c.card,
      shape: RoundedRectangleBorder(
          side: BorderSide(color: c.line),
          borderRadius: BorderRadius.circular(20)),
      clipBehavior: Clip.antiAlias,
      child: Row(children: [
        Expanded(
          child: InkWell(
            onTap: () => Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => ExerciseScreen(
                    items: day.items, index: index, day: day.index))),
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: Row(children: [
                ExerciseThumb(e.endImage, size: 84),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(name,
                            style: bold.copyWith(fontSize: 18, height: 1.2)),
                        const SizedBox(height: 2),
                        Text(item.scheme(s.lang),
                            style: TextStyle(color: c.muted)),
                      ]),
                ),
              ]),
            ),
          ),
        ),
        IconButton(
          onPressed: () => app.setDone(day.index, e.id, !done),
          tooltip: done ? s.markNotDone(name) : s.markDone(name),
          constraints: const BoxConstraints(minWidth: 60, minHeight: 60),
          iconSize: 40,
          icon: Icon(
              done
                  ? Icons.check_circle_rounded
                  : Icons.radio_button_unchecked_rounded,
              color: done ? c.blue : c.muted),
        ),
      ]),
    );
  }
}
