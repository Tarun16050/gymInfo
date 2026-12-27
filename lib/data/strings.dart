import 'package:flutter/widgets.dart';

import 'app_state.dart';

/// All fixed texts of the app: English first, then Hindi.
class S {
  S(this.lang);
  static S of(BuildContext context) => S(AppScope.of(context).lang);

  final String lang;
  String _(String en, String hi) => lang == 'hi' ? hi : en;

  String get otherLang => _('हिंदी', 'English');
  String get otherLangLabel => _('Switch to Hindi', 'अंग्रेज़ी में बदलें');
  String get welcomeTitle => _('New to the gym? Start here.',
      'जिम में पहली बार? यहाँ से शुरू करें।');
  String get welcomeBody => _(
      'See each day’s workout, watch every move in 3D and follow three easy steps. No internet or login needed.',
      'हर दिन का वर्कआउट देखें, हर मूव 3D में समझें और तीन आसान स्टेप करें। इंटरनेट या लॉगिन नहीं चाहिए।');
  String get start => _('Get started', 'शुरू करें');

  String get safetyTitle => _('Read this first', 'पहले यह पढ़ें');
  String get doctorTitle => _('Ask a doctor before you start if you have:',
      'शुरू करने से पहले डॉक्टर से पूछें, अगर:');
  String get doctorBody => _(
      'Heart disease, blood pressure problems, diabetes, an old injury, recent surgery or a pregnancy.',
      'दिल की बीमारी, बीपी, डायबिटीज़, पुरानी चोट, हाल की सर्जरी या प्रेगनेंसी हो।');
  String get stopTitle =>
      _('Stop right away if you feel', 'तुरंत रुकें अगर');
  List<String> get stops => [
        _('Chest pain', 'छाती में दर्द हो'),
        _('Dizziness or fainting', 'चक्कर या बेहोशी लगे'),
        _('Serious trouble breathing', 'साँस लेने में बहुत तकलीफ़ हो'),
        _('Sharp pain in a joint', 'किसी जोड़ में तेज़ दर्द हो'),
      ];
  String get alwaysTitle => _('Every time', 'हमेशा');
  List<String> get always => [
        _('Start with a light weight', 'हल्के वज़न से शुरू करें'),
        _('Warm up before you lift', 'पहले वॉर्म-अप करें'),
        _('Ask a trainer if a machine is unclear',
            'मशीन समझ न आए तो ट्रेनर से पूछें'),
      ];
  String get understood => _('I understand', 'समझ गया');

  String get tabWorkout => _('Workout', 'वर्कआउट');
  String get tabLibrary => _('Exercises', 'एक्सरसाइज़');
  String get tabBasics => _('Gym basics', 'जिम की बातें');

  String get todaysWorkout => _('Today’s workout', 'आज का वर्कआउट');
  String easyWeek(int w) =>
      _('Easy start, week $w of 2', 'आसान शुरुआत, हफ़्ता $w/2');
  String dayMeta(int n) => _('$n exercises, 45–60 min', '$n एक्सरसाइज़, 45–60 मिनट');
  String get startWorkout => _('Start workout', 'वर्कआउट शुरू करें');
  String get continueWorkout => _('Continue workout', 'वर्कआउट जारी रखें');
  String get workoutDone => _('Workout done', 'वर्कआउट पूरा हुआ');
  String get restToday => _('Rest today', 'आज आराम करें');
  String get restBody => _('Take an easy walk, drink water and sleep well.',
      'हल्की वॉक करें, पानी पिएँ और अच्छी नींद लें।');
  String get yourWeek => _('Your week', 'आपका हफ़्ता');
  String weekCount(int a, int b) =>
      _('$a of $b workouts', '$b में से $a वर्कआउट');
  String get rest => _('Rest', 'आराम');
  String get done => _('Done', 'पूरा');
  String get todayTag => _('Today', 'आज');
  String get settings => _('Settings', 'सेटिंग');
  String get language => _('Language', 'भाषा');
  String get darkMode => _('Dark mode', 'डार्क मोड');
  String get easyStart => _('Easy start for 2 weeks', '2 हफ़्ते की आसान शुरुआत');
  String get easyStartBody => _(
      'Work out only on Monday, Wednesday and Friday for the first 2 weeks. Good if you are completely new.',
      'पहले 2 हफ़्ते सिर्फ़ सोमवार, बुधवार और शुक्रवार को वर्कआउट करें। बिल्कुल नए लोगों के लिए अच्छा है।');
  String get readSafety => _('Read the safety page', 'सुरक्षा पेज पढ़ें');

  String doneOf(int a, int b) => _('$a of $b done', '$b में से $a पूरी');
  String get warmUp => _('Warm-up', 'वॉर्म-अप');
  String get warmUpBody => _(
      '5–8 min easy walk or cycle, then arm and hip circles. Do 1 very light set of the first exercise.',
      '5–8 मिनट हल्की वॉक या साइकिल, फिर हाथ और कूल्हे गोल घुमाएँ। पहली एक्सरसाइज़ का 1 सेट बहुत हल्के वज़न से करें।');
  String get coolDown => _('Cool-down', 'कूल-डाउन');
  String get coolDownBody => _('5 min slow walk and light stretching',
      '5 मिनट धीमी वॉक और हल्की स्ट्रेचिंग');
  String markDone(String name) => _('Mark $name done', '$name पूरा करें');
  String markNotDone(String name) =>
      _('Mark $name not done', '$name को अधूरा करें');

  String get back => _('Back', 'वापस');
  String get video => _('Video', 'वीडियो');
  String get startPose => _('Start', 'शुरू');
  String get endPose => _('End', 'अंत');
  String get zoom => _('Zoom picture', 'तस्वीर बड़ी करें');
  String sets(int n) => _(n == 1 ? 'set' : 'sets', 'सेट');
  String get reps => _('reps', 'रेप');
  String get restShort => _('sec rest', 'सेकंड आराम');
  String get breathing => _('Breathing:', 'साँस:');
  String get avoid => _('Avoid:', 'गलती:');
  String muscles(String m) => _('Muscles worked: $m', 'मांसपेशियाँ: $m');
  String finishSet(int a, int b) =>
      _('Finish set $a of $b', 'सेट $a/$b पूरा करें');
  String startTimer(int a, int b) => b == 1
      ? _('Start timer', 'टाइमर शुरू करें')
      : _('Start set $a of $b', 'सेट $a/$b शुरू करें');
  String get next => _('Next', 'अगली');
  String get finish => _('Finish', 'खत्म');
  String get restTimer => _('Rest timer', 'आराम का टाइमर');

  String get takeRest => _('Take a rest', 'आराम करें');
  String get restTip => _('Breathe deeply and sip some water.',
      'गहरी साँस लें, थोड़ा पानी पिएँ।');
  String get timeUp => _('Time is up', 'समय पूरा हुआ');
  String get endRest => _('End rest', 'आराम खत्म करें');
  String get goOn => _('Continue', 'आगे बढ़ें');
  String get endSet => _('Finish set', 'सेट पूरा करें');
  String get pause => _('Pause', 'रोकें');
  String get resume => _('Resume', 'चलाएँ');
  String sec(int n) => _('$n sec', '$n सेकंड');
  String nextSet(int a, int b) => _('Next: set $a of $b', 'अगला: सेट $a/$b');

  String get allExercises => _('All exercises', 'सभी एक्सरसाइज़');
  String get search => _('Search exercises', 'एक्सरसाइज़ खोजें');
  String get none => _('No exercise found. Try another name.',
      'कोई एक्सरसाइज़ नहीं मिली। दूसरा नाम लिखें।');
  String group(String g) => switch (g) {
        'chest' => _('Chest', 'छाती'),
        'back' => _('Back', 'पीठ'),
        'shoulders' => _('Shoulders', 'कंधे'),
        'arms' => _('Arms', 'हाथ'),
        'legs' => _('Legs', 'पैर'),
        'core' => _('Core', 'कोर'),
        'cardio' => _('Cardio', 'कार्डियो'),
        'stretch' => _('Stretching', 'स्ट्रेचिंग'),
        _ => _('All', 'सभी'),
      };
  String get basicsBody =>
      _('A 5-minute read before you go.', 'जाने से पहले 5 मिनट में पढ़ लें।');
}
