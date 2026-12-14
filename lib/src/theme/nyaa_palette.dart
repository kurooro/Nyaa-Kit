import 'package:flutter/material.dart';

/// Semantic colors shared by Nya applications.
@immutable
class NyaaPalette extends ThemeExtension<NyaaPalette> {
  const NyaaPalette({
    required this.brightness,
    required this.seed,
    required this.voidBg,
    required this.canvas,
    required this.surface,
    required this.surfaceRaised,
    required this.surfaceHigh,
    required this.surfaceSunken,
    required this.brandDeep,
    required this.brand,
    required this.brandBright,
    required this.accent,
    required this.accentSoft,
    required this.accentGlow,
    required this.onAccent,
    required this.textHigh,
    required this.textMid,
    required this.textLow,
    required this.hairline,
    required this.clayLight,
    required this.clayShadow,
    required this.success,
    required this.warning,
    required this.danger,
  });

  static const Color kSeed = Color(0xFF643E5B);

  factory NyaaPalette.fromSeed(Color seed, Brightness brightness) {
    final hsl = HSLColor.fromColor(seed);
    final hue = hsl.hue;
    final saturation = hsl.saturation;

    Color tone(double lightness, [double? amount]) => HSLColor.fromAHSL(
      1,
      hue,
      (amount ?? saturation).clamp(0.0, 1.0),
      lightness.clamp(0.0, 1.0),
    ).toColor();

    if (brightness == Brightness.dark) {
      return NyaaPalette(
        brightness: brightness,
        seed: seed,
        voidBg: tone(0.045, saturation * 0.85),
        canvas: tone(0.078, saturation * 0.82),
        surface: tone(0.118, saturation * 0.80),
        surfaceRaised: tone(0.158, saturation * 0.80),
        surfaceHigh: tone(0.205, saturation * 0.84),
        surfaceSunken: tone(0.058, saturation * 0.86),
        brandDeep: tone(0.255),
        brand: seed,
        brandBright: tone(0.44, saturation * 1.20),
        accent: tone(0.66, saturation * 1.70),
        accentSoft: tone(0.815, saturation * 1.90),
        accentGlow: tone(0.905, saturation * 2.00),
        onAccent: tone(0.115, saturation * 1.25),
        textHigh: tone(0.965, saturation * 0.45),
        textMid: tone(0.745, saturation * 0.38),
        textLow: tone(0.545, saturation * 0.34),
        hairline: tone(0.30, saturation * 0.70),
        clayLight: tone(0.42, saturation * 0.75),
        clayShadow: tone(0.025, saturation * 1.10),
        success: const Color(0xFF7BE3A8),
        warning: const Color(0xFFF0B461),
        danger: const Color(0xFFE8737F),
      );
    }

    return NyaaPalette(
      brightness: brightness,
      seed: seed,
      voidBg: tone(0.885, saturation * 0.90),
      canvas: tone(0.930, saturation * 0.85),
      surface: tone(0.962, saturation * 0.75),
      surfaceRaised: tone(0.986, saturation * 0.60),
      surfaceHigh: tone(0.998, saturation * 0.40),
      surfaceSunken: tone(0.900, saturation * 0.90),
      brandDeep: tone(0.225),
      brand: seed,
      brandBright: tone(0.42, saturation * 1.15),
      accent: tone(0.52, saturation * 1.35),
      accentSoft: tone(0.84, saturation * 1.35),
      accentGlow: tone(0.93, saturation * 1.30),
      onAccent: tone(0.135, saturation * 0.90),
      textHigh: tone(0.135, saturation * 0.90),
      textMid: tone(0.360, saturation * 0.55),
      textLow: tone(0.360, saturation * 0.40),
      hairline: tone(0.855, saturation * 0.70),
      clayLight: Colors.white,
      clayShadow: tone(0.62, saturation * 0.90),
      success: const Color(0xFF2E7D57),
      warning: const Color(0xFFC57A1B),
      danger: const Color(0xFFC0392F),
    );
  }

  final Brightness brightness;
  final Color seed;
  final Color voidBg;
  final Color canvas;
  final Color surface;
  final Color surfaceRaised;
  final Color surfaceHigh;
  final Color surfaceSunken;
  final Color brandDeep;
  final Color brand;
  final Color brandBright;
  final Color accent;
  final Color accentSoft;
  final Color accentGlow;
  final Color onAccent;
  final Color textHigh;
  final Color textMid;
  final Color textLow;
  final Color hairline;
  final Color clayLight;
  final Color clayShadow;
  final Color success;
  final Color warning;
  final Color danger;

  bool get isDark => brightness == Brightness.dark;

  Color get actionAccent =>
      contrastRatio(isDark ? accentSoft : brand, canvas) >= 4.5
      ? (isDark ? accentSoft : brand)
      : textHigh;

  static double contrastRatio(Color first, Color second) {
    final firstIsLight = first.computeLuminance() >= second.computeLuminance();
    final light = firstIsLight ? first : second;
    final dark = firstIsLight ? second : first;
    return (light.computeLuminance() + 0.05) / (dark.computeLuminance() + 0.05);
  }

  @override
  NyaaPalette copyWith({Brightness? brightness, Color? seed}) =>
      NyaaPalette.fromSeed(seed ?? this.seed, brightness ?? this.brightness);

  @override
  NyaaPalette lerp(ThemeExtension<NyaaPalette>? other, double t) {
    if (other is! NyaaPalette) return this;
    return NyaaPalette(
      brightness: t < 0.5 ? brightness : other.brightness,
      seed: Color.lerp(seed, other.seed, t) ?? seed,
      voidBg: Color.lerp(voidBg, other.voidBg, t) ?? voidBg,
      canvas: Color.lerp(canvas, other.canvas, t) ?? canvas,
      surface: Color.lerp(surface, other.surface, t) ?? surface,
      surfaceRaised:
          Color.lerp(surfaceRaised, other.surfaceRaised, t) ?? surfaceRaised,
      surfaceHigh: Color.lerp(surfaceHigh, other.surfaceHigh, t) ?? surfaceHigh,
      surfaceSunken:
          Color.lerp(surfaceSunken, other.surfaceSunken, t) ?? surfaceSunken,
      brandDeep: Color.lerp(brandDeep, other.brandDeep, t) ?? brandDeep,
      brand: Color.lerp(brand, other.brand, t) ?? brand,
      brandBright: Color.lerp(brandBright, other.brandBright, t) ?? brandBright,
      accent: Color.lerp(accent, other.accent, t) ?? accent,
      accentSoft: Color.lerp(accentSoft, other.accentSoft, t) ?? accentSoft,
      accentGlow: Color.lerp(accentGlow, other.accentGlow, t) ?? accentGlow,
      onAccent: Color.lerp(onAccent, other.onAccent, t) ?? onAccent,
      textHigh: Color.lerp(textHigh, other.textHigh, t) ?? textHigh,
      textMid: Color.lerp(textMid, other.textMid, t) ?? textMid,
      textLow: Color.lerp(textLow, other.textLow, t) ?? textLow,
      hairline: Color.lerp(hairline, other.hairline, t) ?? hairline,
      clayLight: Color.lerp(clayLight, other.clayLight, t) ?? clayLight,
      clayShadow: Color.lerp(clayShadow, other.clayShadow, t) ?? clayShadow,
      success: Color.lerp(success, other.success, t) ?? success,
      warning: Color.lerp(warning, other.warning, t) ?? warning,
      danger: Color.lerp(danger, other.danger, t) ?? danger,
    );
  }
}

extension NyaaPaletteContext on BuildContext {
  NyaaPalette get nyaaPalette =>
      Theme.of(this).extension<NyaaPalette>() ??
      NyaaPalette.fromSeed(NyaaPalette.kSeed, Theme.of(this).brightness);
}
