import 'package:material_ui/material_ui.dart';

import '../data/app_state.dart';
import '../data/strings.dart';
import '../models/workout_day.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/exercise_player.dart';
import 'timer_screen.dart';
import 'zoom_screen.dart';

/// One exercise. [day] is null when it was opened from the library.
class ExerciseScreen extends StatefulWidget {
  const ExerciseScreen(
      {super.key, required this.items, required this.index, this.day});
  final List<WorkoutItem> items;
  final int index;
  final int? day;

  @override
  State<ExerciseScreen> createState() => _ExerciseScreenState();
}

class _ExerciseScreenState extends State<ExerciseScreen> {
  late int _index = widget.index;
  int _set = 1;
  PoseView _view = PoseView.video;
  bool _motionChecked = false;
  final _scroll = ScrollController();

  WorkoutItem get _item => widget.items[_index];
  bool get _last => _index == widget.items.length - 1;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_motionChecked) {
      _motionChecked = true;
      if (MediaQuery.disableAnimationsOf(context)) _view = PoseView.end;
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _next() {
    if (_last) {
      Navigator.of(context).pop();
      return;
    }
    if (_scroll.hasClients) _scroll.jumpTo(0);
    setState(() {
      _index++;
      _set = 1;
    });
  }

  Future<void> _finishSet() async {
    final e = _item.exercise;
    if (e.seconds != null) {
      final finished = await Navigator.of(context).push<bool>(MaterialPageRoute(
          builder: (_) => TimerScreen.exercise(
              item: _item, seconds: e.seconds!, set: _set)));
      if (finished != true || !mounted) return;
    }
    if (_set >= _item.sets) {
      if (widget.day != null) {
        AppScope.of(context).setDone(widget.day!, e.id, true);
      }
      _next();
      return;
    }
    setState(() => _set++);
    await _rest();
  }

  Future<void> _rest() => Navigator.of(context).push<bool>(MaterialPageRoute(
      builder: (_) => TimerScreen.rest(
          item: _item, seconds: _item.exercise.restSec, set: _set)));

  @override
  Widget build(BuildContext context) {
    final s = S.of(context), c = GymColors.of(context);
    final e = _item.exercise;
    final size = MediaQuery.sizeOf(context);
    final stage = (size.height * .44).clamp(220.0, size.width);
    final reps = _item.reps.of(s.lang);
    final counted = RegExp(r'^[\d\-]+$').hasMatch(reps);
    TextSpan fact(String big, String small) => TextSpan(children: [
          TextSpan(text: big, style: bold),
          TextSpan(text: ' $small'),
        ]);
    Widget view(PoseView v, String label) => Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Pill(label,
              selected: _view == v,
              fill: _view == v ? GymColors.brand : Colors.white,
              ink: _view == v ? Colors.white : const Color(0xFF14161C),
              border: Colors.transparent,
              onTap: () => setState(() => _view = v)),
        );
    return Scaffold(
      body: Column(children: [
        Expanded(
          child: ListView(
            controller: _scroll,
            padding: EdgeInsets.zero,
            children: [
              Container(
                color: GymColors.stage,
                padding: EdgeInsets.only(top: MediaQuery.paddingOf(context).top),
                child: SizedBox(
                  height: stage,
                  child: Stack(children: [
                    Positioned.fill(
                      child: Semantics(
                        button: true,
                        label: s.zoom,
                        child: GestureDetector(
                          onTap: () => Navigator.of(context).push(
                              MaterialPageRoute(
                                  builder: (_) =>
                                      ZoomScreen(exercise: e, view: _view))),
                          child: Center(
                              child: ExercisePlayer(exercise: e, view: _view)),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 12,
                      top: 12,
                      child: IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        tooltip: s.back,
                        constraints: const BoxConstraints(
                            minWidth: 48, minHeight: 48),
                        style: IconButton.styleFrom(
                            backgroundColor: Colors.white),
                        icon: const Icon(Icons.chevron_left_rounded,
                            size: 30, color: Color(0xFF14161C)),
                      ),
                    ),
                    Positioned(
                      right: 12,
                      top: 12,
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            view(PoseView.video, s.video),
                            view(PoseView.start, s.startPose),
                            view(PoseView.end, s.endPose),
                          ]),
                    ),
                  ]),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(e.name.of(s.lang), style: heading(30)),
                    const SizedBox(height: 4),
                    Wrap(spacing: 18, children: [
                      if (_item.sets > 1)
                        Text.rich(fact('${_item.sets}', s.sets(_item.sets))),
                      Text.rich(fact(reps, counted ? s.reps : '')),
                      if (_item.sets > 1)
                        Text.rich(fact('${e.restSec}', s.restShort)),
                    ]),
                    const SizedBox(height: 12),
                    Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(children: [
                              for (final (i, t) in e.steps(s.lang).indexed)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 9),
                                  child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CircleAvatar(
                                          radius: 14,
                                          backgroundColor: c.tint,
                                          child: Padding(
                                            padding:
                                                const EdgeInsets.only(top: 3),
                                            child: Text('${i + 1}',
                                                textScaler:
                                                    TextScaler.noScaling,
                                                style: bold.copyWith(
                                                    fontSize: 15,
                                                    height: 1,
                                                    color: c.blueText)),
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: Padding(
                                            padding:
                                                const EdgeInsets.only(top: 3),
                                            child: Text(t,
                                                style: const TextStyle(
                                                    height: 1.3)),
                                          ),
                                        ),
                                      ]),
                                ),
                            ]),
                          ),
                          const SizedBox(width: 12),
                          SizedBox(
                            width: 126,
                            child: Column(children: [
                              Image.asset(e.muscleMap,
                                  height: 115,
                                  semanticLabel:
                                      s.muscles(e.muscle.of(s.lang)),
                                  errorBuilder: (_, _, _) =>
                                      const SizedBox(height: 115)),
                              const SizedBox(height: 4),
                              Text(e.muscle.of(s.lang),
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                      fontSize: 15, height: 1.2)),
                            ]),
                          ),
                        ]),
                    Divider(color: c.line, height: 24),
                    Text.rich(fact(s.breathing, e.breathing.of(s.lang))),
                    const SizedBox(height: 4),
                    Text.rich(fact(s.avoid, e.mistake.of(s.lang))),
                    const SizedBox(height: 12),
                    if (_item.sets > 1)
                      SecondaryButton(s.restTimer, onTap: _rest),
                  ],
                ),
              ),
            ],
          ),
        ),
        Container(
          decoration: BoxDecoration(
              color: c.bg, border: Border(top: BorderSide(color: c.line))),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
              child: Row(children: [
                Expanded(
                  flex: 2,
                  child: PrimaryButton(
                      e.seconds != null
                          ? s.startTimer(_set, _item.sets)
                          : s.finishSet(_set, _item.sets),
                      onTap: _finishSet),
                ),
                const SizedBox(width: 10),
                Expanded(
                    child: SecondaryButton(_last ? s.finish : s.next,
                        onTap: _next)),
              ]),
            ),
          ),
        ),
      ]),
    );
  }
}
