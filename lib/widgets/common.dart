import 'package:material_ui/material_ui.dart';

import '../theme.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton(this.label, {super.key, this.onTap, this.onBlue = false});
  final String label;
  final VoidCallback? onTap;

  /// White button for blue backgrounds.
  final bool onBlue;

  @override
  Widget build(BuildContext context) => FilledButton(
        onPressed: onTap,
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(58),
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 6),
          backgroundColor:
              onBlue ? Colors.white : GymColors.of(context).blue,
          foregroundColor: onBlue ? const Color(0xFF1A3BBD) : Colors.white,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          textStyle: const TextStyle(
              fontFamily: 'Anek', fontSize: 18, fontWeight: FontWeight.w700),
        ),
        child: Text(label, textAlign: TextAlign.center),
      );
}

class SecondaryButton extends StatelessWidget {
  const SecondaryButton(this.label, {super.key, this.onTap});
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = GymColors.of(context);
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(58),
        padding: const EdgeInsets.fromLTRB(8, 10, 8, 6),
        backgroundColor: c.card,
        foregroundColor: c.ink,
        side: BorderSide(color: c.line, width: 1.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        textStyle: const TextStyle(
            fontFamily: 'Anek', fontSize: 18, fontWeight: FontWeight.w600),
      ),
      child: Text(label, textAlign: TextAlign.center),
    );
  }
}

/// Rounded button for the language switch, filters and timer lengths.
class Pill extends StatelessWidget {
  const Pill(this.label,
      {super.key,
      required this.onTap,
      this.fill,
      this.ink,
      this.border,
      this.selected,
      this.semantics});
  final String label;
  final VoidCallback onTap;
  final Color? fill, ink, border;
  final bool? selected;
  final String? semantics;

  @override
  Widget build(BuildContext context) {
    final c = GymColors.of(context);
    return Semantics(
      selected: selected,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(48, 48),
          padding: const EdgeInsets.fromLTRB(16, 9, 16, 5),
          backgroundColor: fill ?? c.card,
          foregroundColor: ink ?? c.ink,
          side: BorderSide(color: border ?? c.line, width: 1.5),
          shape: const StadiumBorder(),
          textStyle: const TextStyle(
              fontFamily: 'Anek', fontSize: 17, fontWeight: FontWeight.w600),
        ),
        child: Text(label, semanticsLabel: semantics),
      ),
    );
  }
}

class BackLink extends StatelessWidget {
  const BackLink(this.label, {super.key});
  final String label;

  @override
  Widget build(BuildContext context) => Align(
        alignment: Alignment.centerLeft,
        child: TextButton.icon(
          onPressed: () => Navigator.of(context).maybePop(),
          style: TextButton.styleFrom(
            foregroundColor: GymColors.of(context).blueText,
            minimumSize: const Size(48, 48),
            padding: const EdgeInsets.only(right: 12),
            textStyle: const TextStyle(
                fontFamily: 'Anek', fontSize: 17, fontWeight: FontWeight.w600),
          ),
          icon: const Icon(Icons.chevron_left_rounded, size: 28),
          label: Padding(
              padding: const EdgeInsets.only(top: 4), child: Text(label)),
        ),
      );
}

/// A still exercise picture on the grey stage.
class ExerciseThumb extends StatelessWidget {
  const ExerciseThumb(this.asset, {super.key, this.size, this.radius = 15});
  final String asset;
  final double? size;
  final double radius;

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
            color: GymColors.stage, borderRadius: BorderRadius.circular(radius)),
        child: Image.asset(asset,
            fit: BoxFit.cover,
            excludeFromSemantics: true,
            errorBuilder: (_, _, _) => const Icon(Icons.fitness_center_rounded,
                color: Color(0xFF8A90A0))),
      );
}
