import 'package:material_ui/material_ui.dart';

import '../data/app_state.dart';
import '../data/strings.dart';
import '../theme.dart';
import '../widgets/common.dart';

class SafetyScreen extends StatelessWidget {
  const SafetyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context), c = GymColors.of(context);
    Widget row(IconData icon, Color color, String text) => Padding(
          padding: const EdgeInsets.only(top: 10),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(width: 12),
            Expanded(
                child: Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(text))),
          ]),
        );
    return Scaffold(
      body: SafeArea(
        child: Column(children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 16),
              children: [
                Text(s.safetyTitle, style: heading(36)),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                      color: c.warn, borderRadius: BorderRadius.circular(20)),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(s.doctorTitle,
                            style: bold.copyWith(fontSize: 20, height: 1.25)),
                        const SizedBox(height: 6),
                        Text(s.doctorBody),
                      ]),
                ),
                const SizedBox(height: 24),
                Text(s.stopTitle, style: bold.copyWith(fontSize: 21)),
                for (final t in s.stops)
                  row(Icons.close_rounded, const Color(0xFFE02414), t),
                const SizedBox(height: 24),
                Text(s.alwaysTitle, style: bold.copyWith(fontSize: 21)),
                for (final t in s.always)
                  row(Icons.check_rounded, c.blueText, t),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
            child: PrimaryButton(s.understood, onTap: () {
              AppScope.of(context).acceptSafety();
              Navigator.of(context).popUntil((r) => r.isFirst);
            }),
          ),
        ]),
      ),
    );
  }
}
