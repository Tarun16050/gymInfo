import 'package:material_ui/material_ui.dart';

import '../data/app_state.dart';
import '../data/strings.dart';
import '../models/workout_day.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'day_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context), s = S.of(context);
    final c = GymColors.of(context);
    final week = app.workoutDays;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
      children: [
        Row(children: [
          Expanded(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(app.today.day.of(s.lang), style: heading(34)),
                  Text(
                      app.easyWeek == null
                          ? s.todaysWorkout
                          : s.easyWeek(app.easyWeek!),
                      style: TextStyle(color: c.muted)),
                ]),
          ),
          Pill(s.otherLang,
              semantics: s.otherLangLabel, onTap: app.toggleLang),
          const SizedBox(width: 8),
          IconButton(
            onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SettingsScreen())),
            tooltip: s.settings,
            constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
            style: IconButton.styleFrom(
                backgroundColor: c.card,
                side: BorderSide(color: c.line, width: 1.5)),
            icon: Icon(Icons.settings_rounded, color: c.ink, size: 23),
          ),
        ]),
        const SizedBox(height: 18),
        _TodayCard(day: app.today, rest: app.isRestDay(app.todayIndex)),
        const SizedBox(height: 20),
        Row(children: [
          Expanded(
              child: Text(s.yourWeek, style: bold.copyWith(fontSize: 21))),
          Text(s.weekCount(app.daysComplete, week.length),
              style: TextStyle(color: c.muted)),
        ]),
        const SizedBox(height: 8),
        ExcludeSemantics(
          child: Row(children: [
            for (final (n, i) in week.indexed) ...[
              if (n > 0) const SizedBox(width: 6),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    minHeight: 8,
                    value: app.doneCount(i) / app.plan.days[i].items.length,
                    color: c.blue,
                    backgroundColor: c.line,
                  ),
                ),
              ),
            ],
          ]),
        ),
        const SizedBox(height: 12),
        for (final d in app.plan.days) _DayRow(day: d),
      ],
    );
  }
}

void _open(BuildContext context, WorkoutDay day) => Navigator.of(context)
    .push(MaterialPageRoute(builder: (_) => DayScreen(day: day)));

class _TodayCard extends StatelessWidget {
  const _TodayCard({required this.day, required this.rest});
  final WorkoutDay day;
  final bool rest;

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context), s = S.of(context);
    final done = app.doneCount(day.index);
    final picture = rest
        ? 'assets/exercises/cat_cow_b.webp'
        : day.items.first.exercise.endImage;
    return Container(
      constraints: const BoxConstraints(minHeight: 262),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
          color: GymColors.brand, borderRadius: BorderRadius.circular(26)),
      child: Stack(children: [
        Positioned(
          right: rest ? -30 : -44,
          top: 6,
          width: 250,
          height: 250,
          child: Image.asset(picture,
              excludeFromSemantics: true,
              errorBuilder: (_, _, _) => const SizedBox()),
        ),
        Padding(
          padding: const EdgeInsets.all(20),
          child: DefaultTextStyle.merge(
            style: const TextStyle(color: Colors.white),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ConstrainedBox(
                  constraints: BoxConstraints(
                      minHeight: rest ? 0 : 158, maxWidth: rest ? 250 : 178),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(rest ? s.restToday : day.title.of(s.lang),
                            style: heading(31)),
                        const SizedBox(height: 6),
                        Text(rest ? s.restBody : s.dayMeta(day.items.length)),
                      ]),
                ),
                if (!rest) ...[
                  const SizedBox(height: 12),
                  IntrinsicWidth(
                    child: PrimaryButton(
                      app.dayComplete(day.index)
                          ? s.workoutDone
                          : done > 0
                              ? s.continueWorkout
                              : s.startWorkout,
                      onBlue: true,
                      onTap: () => _open(context, day),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ]),
    );
  }
}

class _DayRow extends StatelessWidget {
  const _DayRow({required this.day});
  final WorkoutDay day;

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context), s = S.of(context);
    final c = GymColors.of(context);
    final rest = app.isRestDay(day.index);
    final isToday = day.index == app.todayIndex;
    final done = app.dayComplete(day.index);
    return InkWell(
      onTap: day.isRest ? null : () => _open(context, day),
      child: Container(
        constraints: const BoxConstraints(minHeight: 60),
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration:
            BoxDecoration(border: Border(top: BorderSide(color: c.line))),
        child: Row(children: [
          Expanded(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(day.day.of(s.lang),
                      style: bold.copyWith(
                          height: 1.25,
                          color: isToday
                              ? c.blueText
                              : rest
                                  ? c.muted
                                  : c.ink)),
                  Text(rest && !day.isRest ? s.rest : day.title.of(s.lang),
                      style: TextStyle(color: c.muted, height: 1.3)),
                ]),
          ),
          if (done)
            Icon(Icons.check_circle_rounded, color: c.blue, semanticLabel: s.done)
          else if (isToday)
            Text(s.todayTag, style: bold.copyWith(color: c.blueText)),
          if (!day.isRest)
            Icon(Icons.chevron_right_rounded, color: c.muted, size: 26),
        ]),
      ),
    );
  }
}
