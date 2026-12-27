import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'data/app_state.dart';
import 'data/plan.dart';
import 'screens/shell.dart';
import 'screens/welcome_screen.dart';
import 'theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  final plan = await Plan.load();
  final prefs = await SharedPreferences.getInstance();
  runApp(GymApp(state: AppState(plan, prefs)));
}

class GymApp extends StatefulWidget {
  const GymApp({super.key, required this.state});
  final AppState state;

  @override
  State<GymApp> createState() => _GymAppState();
}

class _GymAppState extends State<GymApp> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) widget.state.refresh();
  }

  @override
  Widget build(BuildContext context) => AppScope(
        state: widget.state,
        child: Builder(builder: (context) {
          final app = AppScope.of(context);
          return MaterialApp(
            title: 'Gym Starter',
            debugShowCheckedModeBanner: false,
            theme: gymTheme(app.dark),
            home: app.seenSafety ? const Shell() : const WelcomeScreen(),
          );
        }),
      );
}
