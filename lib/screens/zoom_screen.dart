import 'package:material_ui/material_ui.dart';

import '../data/strings.dart';
import '../models/exercise.dart';
import '../theme.dart';
import '../widgets/exercise_player.dart';

/// Full-screen picture: pinch to zoom.
class ZoomScreen extends StatelessWidget {
  const ZoomScreen({super.key, required this.exercise, required this.view});
  final Exercise exercise;
  final PoseView view;

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: GymColors.stage,
        body: SafeArea(
          child: Stack(children: [
            Positioned.fill(
              child: InteractiveViewer(
                maxScale: 5,
                child: Center(
                    child: ExercisePlayer(exercise: exercise, view: view)),
              ),
            ),
            Positioned(
              left: 12,
              top: 12,
              child: IconButton(
                onPressed: () => Navigator.of(context).pop(),
                tooltip: S.of(context).back,
                constraints:
                    const BoxConstraints(minWidth: 48, minHeight: 48),
                style: IconButton.styleFrom(backgroundColor: Colors.white),
                icon: const Icon(Icons.close_rounded, color: Color(0xFF14161C)),
              ),
            ),
          ]),
        ),
      );
}
