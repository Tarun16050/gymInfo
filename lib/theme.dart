import 'package:material_ui/material_ui.dart';

/// The colours of the approved design.
@immutable
class GymColors extends ThemeExtension<GymColors> {
  const GymColors({
    required this.bg,
    required this.card,
    required this.ink,
    required this.muted,
    required this.line,
    required this.blue,
    required this.tint,
    required this.blueText,
    required this.warn,
  });

  static const light = GymColors(
    bg: Color(0xFFFFFFFF),
    card: Color(0xFFFFFFFF),
    ink: Color(0xFF14161C),
    muted: Color(0xFF5A606D),
    line: Color(0xFFDFE2E8),
    blue: brand,
    tint: Color(0xFFE9EDFC),
    blueText: brand,
    warn: Color(0xFFFDE6E1),
  );
  static const dark = GymColors(
    bg: Color(0xFF111318),
    card: Color(0xFF1A1D24),
    ink: Color(0xFFF3F4F7),
    muted: Color(0xFFA9B0BE),
    line: Color(0xFF343945),
    blue: Color(0xFF3A5CF0),
    tint: Color(0xFF222A45),
    blueText: Color(0xFFA5B6FF),
    warn: Color(0xFF4A211C),
  );

  static const brand = Color(0xFF1F45D8);

  /// The picture background. The videos are filmed on this exact colour.
  static const stage = Color(0xFFECEEF2);

  final Color bg, card, ink, muted, line, blue, tint, blueText, warn;

  static GymColors of(BuildContext c) => Theme.of(c).extension<GymColors>()!;

  @override
  GymColors copyWith() => this;
  @override
  GymColors lerp(GymColors? other, double t) =>
      t < .5 || other == null ? this : other;
}

ThemeData gymTheme(bool dark) {
  final c = dark ? GymColors.dark : GymColors.light;
  const body = TextStyle(fontSize: 17, height: 1.4);
  return ThemeData(
    brightness: dark ? Brightness.dark : Brightness.light,
    fontFamily: 'Anek',
    scaffoldBackgroundColor: c.bg,
    colorScheme: ColorScheme.fromSeed(
      seedColor: GymColors.brand,
      brightness: dark ? Brightness.dark : Brightness.light,
      primary: c.blue,
      onPrimary: Colors.white,
      surface: c.bg,
      onSurface: c.ink,
    ),
    textTheme: TextTheme(bodyLarge: body, bodyMedium: body, titleMedium: body)
        .apply(bodyColor: c.ink, displayColor: c.ink),
    extensions: [c],
  );
}

/// Large condensed headings.
TextStyle heading(double size) =>
    TextStyle(fontFamily: 'AnekHead', fontSize: size, height: 1.12);
const bold = TextStyle(fontWeight: FontWeight.w700);
