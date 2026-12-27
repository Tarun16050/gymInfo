/// A text in both app languages.
class L10nText {
  const L10nText(this.en, this.hi);
  factory L10nText.fromJson(Map<String, dynamic> j) =>
      L10nText(j['en'] as String, j['hi'] as String);

  final String en;
  final String hi;

  String of(String lang) => lang == 'hi' ? hi : en;
}

class Exercise {
  Exercise.fromJson(Map<String, dynamic> j)
      : id = j['id'] as String,
        name = L10nText.fromJson(j['name']),
        group = j['group'] as String,
        muscle = L10nText.fromJson(j['muscle']),
        map = j['map'] as String,
        sets = j['sets'] as int,
        reps = L10nText.fromJson(j['reps']),
        restSec = j['restSec'] as int,
        seconds = j['seconds'] as int?,
        stepsEn = List<String>.from(j['steps']['en']),
        stepsHi = List<String>.from(j['steps']['hi']),
        breathing = L10nText.fromJson(j['breathing']),
        mistake = L10nText.fromJson(j['mistake']);

  final String id;
  final L10nText name;
  final String group;
  final L10nText muscle;
  final String map;
  final int sets;
  final L10nText reps;
  final int restSec;

  /// Set only for exercises that are measured in time, such as a plank.
  final int? seconds;
  final List<String> stepsEn;
  final List<String> stepsHi;
  final L10nText breathing;
  final L10nText mistake;

  List<String> steps(String lang) => lang == 'hi' ? stepsHi : stepsEn;

  String get video => 'assets/exercises/$id.mp4';
  String get startImage => 'assets/exercises/${id}_a.webp';
  String get endImage => 'assets/exercises/${id}_b.webp';
  String get muscleMap => 'assets/maps/map_$map.webp';
}
