import 'package:material_ui/material_ui.dart';

import '../data/app_state.dart';
import '../data/strings.dart';
import '../theme.dart';
import 'topic_screen.dart';

const _icons = {
  'words': Icons.chat_bubble_outline_rounded,
  'first': Icons.backpack_outlined,
  'machines': Icons.fitness_center_rounded,
  'safety': Icons.shield_outlined,
  'food': Icons.water_drop_outlined,
  'manners': Icons.people_outline_rounded,
};

class BasicsScreen extends StatelessWidget {
  const BasicsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context), s = S.of(context);
    final c = GymColors.of(context);
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
      children: [
        Text(s.tabBasics, style: heading(34)),
        Text(s.basicsBody, style: TextStyle(color: c.muted)),
        const SizedBox(height: 14),
        for (final t in app.plan.topics)
          InkWell(
            onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => TopicScreen(topic: t))),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: c.line))),
              child: Row(children: [
                Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                      color: c.tint, borderRadius: BorderRadius.circular(17)),
                  child: Icon(_icons[t.id], color: c.blueText, size: 27),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(t.name.of(s.lang),
                            style: bold.copyWith(fontSize: 19, height: 1.25)),
                        Text(t.summary.of(s.lang),
                            style: TextStyle(color: c.muted)),
                      ]),
                ),
                Icon(Icons.chevron_right_rounded, color: c.muted, size: 26),
              ]),
            ),
          ),
      ],
    );
  }
}
