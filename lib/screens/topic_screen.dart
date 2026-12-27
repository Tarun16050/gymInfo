import 'package:material_ui/material_ui.dart';

import '../data/app_state.dart';
import '../data/strings.dart';
import '../models/workout_day.dart';
import '../theme.dart';
import '../widgets/common.dart';

class TopicScreen extends StatelessWidget {
  const TopicScreen({super.key, required this.topic});
  final Topic topic;

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context), s = S.of(context);
    final c = GymColors.of(context);
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            BackLink(s.back),
            Text(topic.name.of(s.lang), style: heading(34)),
            const SizedBox(height: 8),
            for (final r in topic.rows)
              Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                    border: Border(bottom: BorderSide(color: c.line))),
                child: Row(children: [
                  if (r.exerciseId != null) ...[
                    ExerciseThumb(app.plan.byId[r.exerciseId]!.endImage,
                        size: 116, radius: 20),
                    const SizedBox(width: 16),
                  ],
                  Expanded(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(r.title.of(s.lang),
                              style: bold.copyWith(fontSize: 20, height: 1.25)),
                          const SizedBox(height: 3),
                          Text(r.body.of(s.lang)),
                        ]),
                  ),
                ]),
              ),
          ],
        ),
      ),
    );
  }
}
