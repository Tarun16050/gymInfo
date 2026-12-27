import 'package:material_ui/material_ui.dart';

import '../data/app_state.dart';
import '../data/strings.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'safety_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context), c = GymColors.of(context);
    return Scaffold(
      backgroundColor: GymColors.brand,
      body: Column(children: [
        Expanded(
          child: SafeArea(
            bottom: false,
            child: Stack(children: [
              Positioned.fill(
                child: Image.asset('assets/exercises/goblet_squat_b.webp',
                    fit: BoxFit.contain,
                    excludeFromSemantics: true,
                    errorBuilder: (_, _, _) => const SizedBox()),
              ),
              Positioned(
                top: 12,
                right: 20,
                child: Pill(s.otherLang,
                    semantics: s.otherLangLabel,
                    fill: GymColors.brand,
                    ink: Colors.white,
                    border: Colors.white,
                    onTap: AppScope.of(context).toggleLang),
              ),
            ]),
          ),
        ),
        Container(
          constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(context).height * .62),
          decoration: BoxDecoration(
              color: c.bg,
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(28))),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 30, 24, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Flexible(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(s.welcomeTitle, style: heading(37)),
                          const SizedBox(height: 12),
                          Text(s.welcomeBody,
                              style: TextStyle(color: c.muted)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),
                  PrimaryButton(s.start,
                      onTap: () => Navigator.of(context).push(MaterialPageRoute(
                          builder: (_) => const SafetyScreen()))),
                ],
              ),
            ),
          ),
        ),
      ]),
    );
  }
}
