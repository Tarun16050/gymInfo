import 'package:material_ui/material_ui.dart';

import '../data/app_state.dart';
import '../data/strings.dart';
import '../models/exercise.dart';
import '../models/workout_day.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'exercise_screen.dart';

const _groups = [
  'all', 'chest', 'back', 'shoulders', 'arms', 'legs', 'core', 'cardio',
  'stretch', //
];

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  String _query = '';
  String _group = 'all';

  /// Searches both languages, whatever the app language is.
  bool _matches(Exercise e) {
    if (_group != 'all' && e.group != _group) return false;
    final text =
        '${e.name.en} ${e.name.hi} ${e.muscle.en} ${e.muscle.hi}'.toLowerCase();
    return _query
        .toLowerCase()
        .split(RegExp(r'[\s\-]+'))
        .every((w) => text.contains(w));
  }

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context), s = S.of(context);
    final c = GymColors.of(context);
    final found = app.plan.exercises.where(_matches).toList();
    final border = OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: c.line, width: 1.5));
    return CustomScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
          sliver: SliverList.list(children: [
            Text(s.allExercises, style: heading(34)),
            const SizedBox(height: 12),
            TextField(
              onChanged: (v) => setState(() => _query = v.trim()),
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: s.search,
                hintStyle: TextStyle(color: c.muted),
                prefixIcon: Icon(Icons.search_rounded, color: c.muted),
                filled: true,
                fillColor: c.card,
                enabledBorder: border,
                focusedBorder: border.copyWith(
                    borderSide: BorderSide(color: c.blue, width: 2)),
              ),
            ),
          ]),
        ),
        SliverToBoxAdapter(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(children: [
              for (final g in _groups)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Pill(s.group(g),
                      selected: g == _group,
                      fill: g == _group ? c.ink : c.card,
                      ink: g == _group ? c.bg : c.ink,
                      border: g == _group ? c.ink : c.line,
                      onTap: () => setState(() => _group = g)),
                ),
            ]),
          ),
        ),
        if (found.isEmpty)
          SliverPadding(
            padding: const EdgeInsets.all(20),
            sliver: SliverToBoxAdapter(
                child: Text(s.none, style: TextStyle(color: c.muted))),
          ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
          sliver: SliverGrid.builder(
            gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 240,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              mainAxisExtent: 156 + MediaQuery.textScalerOf(context).scale(68),
            ),
            itemCount: found.length,
            itemBuilder: (context, i) {
              final e = found[i];
              return InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () => Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => ExerciseScreen(
                        items: [for (final x in found) WorkoutItem.plain(x)],
                        index: i))),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                          height: 150,
                          width: double.infinity,
                          child: ExerciseThumb(e.endImage, radius: 20)),
                      const SizedBox(height: 6),
                      Flexible(
                        child: Text(e.name.of(s.lang),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: bold.copyWith(height: 1.2)),
                      ),
                      Text(e.muscle.of(s.lang),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              fontSize: 15, height: 1.3, color: c.muted)),
                    ]),
              );
            },
          ),
        ),
      ],
    );
  }
}
