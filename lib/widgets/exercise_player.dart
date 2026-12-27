import 'package:material_ui/material_ui.dart';
import 'package:video_player/video_player.dart';

import '../models/exercise.dart';
import '../theme.dart';

enum PoseView { video, start, end }

/// Shows the looping 3D video, or the start or end pose.
/// The end pose stays visible while the video loads or if it cannot play.
class ExercisePlayer extends StatefulWidget {
  const ExercisePlayer({super.key, required this.exercise, required this.view});
  final Exercise exercise;
  final PoseView view;

  @override
  State<ExercisePlayer> createState() => _ExercisePlayerState();
}

class _ExercisePlayerState extends State<ExercisePlayer> {
  VideoPlayerController? _video;
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    _open();
  }

  Future<void> _open() async {
    final v = VideoPlayerController.asset(
      widget.exercise.video,
      videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true),
    );
    _video = v;
    try {
      await v.initialize();
      await v.setVolume(0);
      await v.setLooping(true);
      if (!mounted || _video != v) return;
      setState(() => _ready = true);
      _sync();
    } catch (_) {
      // Keep showing the still picture.
    }
  }

  void _sync() {
    if (!_ready) return;
    widget.view == PoseView.video ? _video?.play() : _video?.pause();
  }

  @override
  void didUpdateWidget(ExercisePlayer old) {
    super.didUpdateWidget(old);
    if (old.exercise.id != widget.exercise.id) {
      _video?.dispose();
      _ready = false;
      _open();
    } else if (old.view != widget.view) {
      _sync();
    }
  }

  @override
  void dispose() {
    _video?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final e = widget.exercise;
    final still = widget.view == PoseView.start ? e.startImage : e.endImage;
    return ColoredBox(
      color: GymColors.stage,
      child: AspectRatio(
        aspectRatio: 1,
        child: widget.view == PoseView.video && _ready
            ? VideoPlayer(_video!)
            : Image.asset(still,
                fit: BoxFit.contain,
                gaplessPlayback: true,
                errorBuilder: (_, _, _) => const SizedBox()),
      ),
    );
  }
}
