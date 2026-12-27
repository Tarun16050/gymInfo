import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/workout_day.dart';
import 'plan.dart';

/// Settings and progress. Everything stays on the phone.
class AppState extends ChangeNotifier {
  AppState(this.plan, this._prefs, {DateTime Function()? now})
      : _now = now ?? DateTime.now {
    _lang = _prefs.getString('lang') ?? 'en';
    _dark = _prefs.getBool('dark') ?? false;
    _easyStart = _prefs.getBool('easyStart') ?? false;
    _seenSafety = _prefs.getBool('seenSafety') ?? false;
    final easy = _prefs.getString('easyStartFrom');
    _easyFrom = easy == null ? null : DateTime.tryParse(easy);
    final saved = _prefs.getString('done');
    if (saved != null) {
      (jsonDecode(saved) as Map<String, dynamic>).forEach((k, v) {
        _done[k] = Set<String>.from(v as List);
      });
    }
  }

  final Plan plan;
  final SharedPreferences _prefs;
  final DateTime Function() _now;

  late String _lang;
  late bool _dark;
  late bool _easyStart;
  late bool _seenSafety;
  DateTime? _easyFrom;
  final Map<String, Set<String>> _done = {};

  String get lang => _lang;
  bool get dark => _dark;
  bool get easyStart => _easyStart;
  bool get seenSafety => _seenSafety;

  DateTime get _today {
    final n = _now();
    return DateTime(n.year, n.month, n.day);
  }

  DateTime _mondayOf(DateTime d) =>
      DateTime(d.year, d.month, d.day - (d.weekday - 1));

  /// 0 is Monday, 6 is Sunday.
  int get todayIndex => _today.weekday - 1;
  WorkoutDay get today => plan.days[todayIndex];

  /// Week number of the easy start, or null when it is off or finished.
  int? get easyWeek {
    final from = _easyFrom;
    if (!_easyStart || from == null) return null;
    final a = _mondayOf(from), b = _mondayOf(_today);
    final days = DateTime.utc(b.year, b.month, b.day)
        .difference(DateTime.utc(a.year, a.month, a.day))
        .inDays;
    final week = days ~/ 7 + 1;
    return week >= 1 && week <= 2 ? week : null;
  }

  /// In the easy start only Monday, Wednesday and Friday are workout days.
  bool isRestDay(int index) =>
      plan.days[index].isRest || (easyWeek != null && index.isOdd);

  String _key(int day) {
    final m = _mondayOf(_today);
    String two(int n) => n.toString().padLeft(2, '0');
    return '${m.year}-${two(m.month)}-${two(m.day)}:$day';
  }

  Set<String> _doneOn(int day) => _done[_key(day)] ?? const {};
  bool isDone(int day, String id) => _doneOn(day).contains(id);
  int doneCount(int day) =>
      plan.days[day].items.where((i) => isDone(day, i.exercise.id)).length;
  bool dayComplete(int day) =>
      !plan.days[day].isRest &&
      doneCount(day) == plan.days[day].items.length;

  List<int> get workoutDays =>
      [for (var i = 0; i < 7; i++) if (!isRestDay(i)) i];
  int get daysComplete => workoutDays.where(dayComplete).length;

  void setDone(int day, String id, bool value) {
    final set = _done.putIfAbsent(_key(day), () => {});
    value ? set.add(id) : set.remove(id);
    _prefs.setString(
        'done', jsonEncode(_done.map((k, v) => MapEntry(k, v.toList()))));
    notifyListeners();
  }

  void setLang(String value) {
    _lang = value;
    _prefs.setString('lang', value);
    notifyListeners();
  }

  void toggleLang() => setLang(_lang == 'en' ? 'hi' : 'en');

  void setDark(bool value) {
    _dark = value;
    _prefs.setBool('dark', value);
    notifyListeners();
  }

  void setEasyStart(bool value) {
    _easyStart = value;
    _prefs.setBool('easyStart', value);
    if (value) {
      _easyFrom = _today;
      _prefs.setString('easyStartFrom', _today.toIso8601String());
    }
    notifyListeners();
  }

  void acceptSafety() {
    _seenSafety = true;
    _prefs.setBool('seenSafety', true);
    notifyListeners();
  }

  /// Called when the app comes back to the front: the date may have changed.
  void refresh() => notifyListeners();
}

class AppScope extends InheritedNotifier<AppState> {
  const AppScope({super.key, required AppState state, required super.child})
      : super(notifier: state);

  static AppState of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppScope>()!.notifier!;
}
