import 'dart:async';

import 'package:clock/clock.dart';
import 'package:material_ui/material_ui.dart';

import '../data/device.dart';
import '../data/strings.dart';
import '../models/workout_day.dart';
import '../theme.dart';
import '../widgets/common.dart';

/// Countdown for a rest, or for an exercise measured in time.
/// It counts to an end time, so it stays right if the phone sleeps.
class TimerScreen extends StatefulWidget {
  const TimerScreen.rest(
      {super.key, required this.item, required this.seconds, required this.set})
      : rest = true;
  const TimerScreen.exercise(
      {super.key, required this.item, required this.seconds, required this.set})
      : rest = false;

  final WorkoutItem item;
  final int seconds;
  final int set;
  final bool rest;

  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {
  late int _total = widget.seconds;
  late Duration _left = Duration(seconds: _total);
  DateTime? _end;
  Timer? _tick;

  @override
  void initState() {
    super.initState();
    Device.keepScreenOn(true);
    _run();
  }

  @override
  void dispose() {
    _tick?.cancel();
    Device.keepScreenOn(false);
    super.dispose();
  }

  void _run() {
    _end = clock.now().add(_left);
    _tick?.cancel();
    _tick = Timer.periodic(const Duration(milliseconds: 200), (_) {
      final left = _end!.difference(clock.now());
      if (left <= Duration.zero) {
        _tick?.cancel();
        _end = null;
        Device.vibrate();
      }
      setState(() => _left = left.isNegative ? Duration.zero : left);
    });
    setState(() {});
  }

  void _pause() {
    _tick?.cancel();
    setState(() {
      _left = _end!.difference(clock.now());
      if (_left.isNegative) _left = Duration.zero;
      _end = null;
    });
  }

  void _restart(int seconds) {
    _total = seconds;
    _left = Duration(seconds: seconds);
    _run();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final secs = (_left.inMilliseconds / 1000).ceil();
    final over = secs == 0;
    final time = '${secs ~/ 60}:${(secs % 60).toString().padLeft(2, '0')}';
    final e = widget.item.exercise;
    Pill length(int n) => Pill(s.sec(n),
        selected: _total == n,
        fill: _total == n ? Colors.white : GymColors.brand,
        ink: _total == n ? const Color(0xFF1A3BBD) : Colors.white,
        border: Colors.white,
        onTap: () => _restart(n));
    return Scaffold(
      backgroundColor: GymColors.brand,
      body: SafeArea(
        child: DefaultTextStyle.merge(
          style: const TextStyle(color: Colors.white),
          child: LayoutBuilder(
            builder: (context, box) => SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: box.maxHeight),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(children: [
                        Text(
                            over
                                ? s.timeUp
                                : widget.rest
                                    ? s.takeRest
                                    : e.name.of(s.lang),
                            textAlign: TextAlign.center,
                            style: heading(34)),
                        Text(
                            widget.rest
                                ? s.restTip
                                : e.breathing.of(s.lang),
                            textAlign: TextAlign.center),
                      ]),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 24),
                        child: SizedBox.square(
                          dimension: (box.maxWidth - 80).clamp(200, 290),
                          child: Stack(fit: StackFit.expand, children: [
                            CircularProgressIndicator(
                              value: _left.inMilliseconds / (_total * 1000),
                              strokeWidth: 16,
                              strokeCap: StrokeCap.round,
                              color: Colors.white,
                              backgroundColor: const Color(0xFF4365E4),
                            ),
                            Center(
                              child: Padding(
                                padding:
                                    const EdgeInsets.fromLTRB(34, 14, 34, 0),
                                child: FittedBox(
                                  child: Text(time,
                                      textScaler: TextScaler.noScaling,
                                      style: heading(88).copyWith(
                                          height: 1,
                                          fontFeatures: const [
                                            FontFeature.tabularFigures()
                                          ])),
                                ),
                              ),
                            ),
                          ]),
                        ),
                      ),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        alignment: WrapAlignment.center,
                        children: [
                          if (widget.rest) ...[length(60), length(90)],
                          if (!over)
                            Pill(_end == null ? s.resume : s.pause,
                                fill: GymColors.brand,
                                ink: Colors.white,
                                border: Colors.white,
                                onTap: _end == null ? _run : _pause),
                        ],
                      ),
                      const SizedBox(height: 28),
                      Column(children: [
                        if (widget.rest)
                          Container(
                            margin: const EdgeInsets.only(bottom: 16),
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                                color: const Color(0xFF1838B4),
                                borderRadius: BorderRadius.circular(20)),
                            child: Row(children: [
                              ExerciseThumb(e.endImage, size: 76),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(s.nextSet(
                                          widget.set, widget.item.sets)),
                                      Text(e.name.of(s.lang),
                                          style: bold.copyWith(
                                              fontSize: 19, height: 1.25)),
                                    ]),
                              ),
                            ]),
                          ),
                        PrimaryButton(
                            over
                                ? s.goOn
                                : widget.rest
                                    ? s.endRest
                                    : s.endSet,
                            onBlue: true,
                            onTap: () => Navigator.of(context).pop(true)),
                      ]),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
