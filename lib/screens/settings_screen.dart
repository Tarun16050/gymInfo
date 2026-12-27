import 'package:material_ui/material_ui.dart';

import '../data/app_state.dart';
import '../data/strings.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'topic_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context), s = S.of(context);
    final c = GymColors.of(context);
    final title = bold.copyWith(fontSize: 18);
    Pill lang(String code, String label) => Pill(label,
        selected: app.lang == code,
        fill: app.lang == code ? c.blue : c.card,
        ink: app.lang == code ? Colors.white : c.ink,
        border: app.lang == code ? c.blue : c.line,
        onTap: () => app.setLang(code));
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            BackLink(s.tabWorkout),
            Text(s.settings, style: heading(34)),
            const SizedBox(height: 20),
            Text(s.language, style: title),
            const SizedBox(height: 8),
            Wrap(spacing: 8, runSpacing: 8, children: [
              lang('en', 'English'),
              lang('hi', 'हिंदी'),
            ]),
            const SizedBox(height: 16),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(s.darkMode, style: title),
              value: app.dark,
              onChanged: app.setDark,
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(s.easyStart, style: title),
              subtitle: Text(s.easyStartBody,
                  style: TextStyle(color: c.muted, fontSize: 16)),
              value: app.easyStart,
              onChanged: app.setEasyStart,
            ),
            const SizedBox(height: 16),
            SecondaryButton(s.readSafety,
                onTap: () => Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => TopicScreen(
                        topic: app.plan.topics
                            .firstWhere((t) => t.id == 'safety'))))),
          ],
        ),
      ),
    );
  }
}
