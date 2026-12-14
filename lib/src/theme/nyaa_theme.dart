import 'package:flutter/material.dart';

import '../tokens/nyaa_tokens.dart';
import 'nyaa_palette.dart';

class NyaaTheme {
  const NyaaTheme._();

  static Color _readableOn(Color background) {
    final whiteContrast = NyaaPalette.contrastRatio(Colors.white, background);
    final blackContrast = NyaaPalette.contrastRatio(Colors.black, background);
    return whiteContrast >= blackContrast ? Colors.white : Colors.black;
  }

  static ThemeData light({Color seed = NyaaPalette.kSeed}) =>
      _build(NyaaPalette.fromSeed(seed, Brightness.light));

  static ThemeData dark({Color seed = NyaaPalette.kSeed}) =>
      _build(NyaaPalette.fromSeed(seed, Brightness.dark));

  static ThemeData _build(NyaaPalette p) {
    final scheme = ColorScheme(
      brightness: p.brightness,
      primary: p.accentSoft,
      onPrimary: p.onAccent,
      primaryContainer: p.brand,
      onPrimaryContainer: _readableOn(p.brand),
      secondary: p.accent,
      onSecondary: p.onAccent,
      secondaryContainer: p.brandDeep,
      onSecondaryContainer: _readableOn(p.brandDeep),
      tertiary: p.brandBright,
      onTertiary: _readableOn(p.brandBright),
      error: p.danger,
      onError: p.isDark ? p.voidBg : Colors.white,
      surface: p.surface,
      onSurface: p.textHigh,
      surfaceContainerLowest: p.voidBg,
      surfaceContainerLow: p.canvas,
      surfaceContainer: p.surface,
      surfaceContainerHigh: p.surfaceRaised,
      surfaceContainerHighest: p.surfaceHigh,
      onSurfaceVariant: p.textMid,
      outline: p.hairline,
      outlineVariant: p.hairline,
      shadow: p.clayShadow,
      scrim: p.voidBg,
      inverseSurface: p.textHigh,
      onInverseSurface: p.canvas,
      inversePrimary: p.brand,
    );
    final text = _textTheme(p);

    return ThemeData(
      useMaterial3: true,
      brightness: p.brightness,
      colorScheme: scheme,
      extensions: [p],
      scaffoldBackgroundColor: p.canvas,
      canvasColor: p.canvas,
      textTheme: text,
      primaryTextTheme: text,
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      hoverColor: p.accent.withValues(alpha: 0.06),
      dividerTheme: DividerThemeData(color: p.hairline, thickness: 1, space: 1),
      iconTheme: IconThemeData(color: p.textMid, size: 20),
      scrollbarTheme: ScrollbarThemeData(
        thickness: const WidgetStatePropertyAll(6),
        radius: const Radius.circular(NyaaRadii.pill),
        thumbColor: WidgetStatePropertyAll(p.textLow.withValues(alpha: 0.35)),
        trackColor: const WidgetStatePropertyAll(Colors.transparent),
      ),
      tooltipTheme: TooltipThemeData(
        waitDuration: const Duration(milliseconds: 420),
        decoration: BoxDecoration(
          color: p.surfaceHigh,
          borderRadius: NyaaRadii.rSm,
          border: Border.all(color: p.hairline),
        ),
        textStyle: text.labelMedium?.copyWith(color: p.textHigh),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: p.surfaceHigh,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(borderRadius: NyaaRadii.rLg),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: p.surfaceHigh,
        contentTextStyle: text.bodyMedium?.copyWith(color: p.textHigh),
        behavior: SnackBarBehavior.floating,
        shape: const RoundedRectangleBorder(borderRadius: NyaaRadii.rMd),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: p.accentSoft,
        linearTrackColor: p.surfaceSunken,
        circularTrackColor: p.surfaceSunken,
      ),
    );
  }

  static TextTheme _textTheme(NyaaPalette p) => TextTheme(
    displayLarge: TextStyle(
      fontSize: 60,
      height: 1.02,
      fontWeight: FontWeight.w700,
      color: p.textHigh,
    ),
    displayMedium: TextStyle(
      fontSize: 44,
      height: 1.06,
      fontWeight: FontWeight.w700,
      color: p.textHigh,
    ),
    displaySmall: TextStyle(
      fontSize: 34,
      height: 1.1,
      fontWeight: FontWeight.w700,
      color: p.textHigh,
    ),
    headlineMedium: TextStyle(
      fontSize: 26,
      height: 1.15,
      fontWeight: FontWeight.w600,
      color: p.textHigh,
    ),
    headlineSmall: TextStyle(
      fontSize: 21,
      height: 1.2,
      fontWeight: FontWeight.w600,
      color: p.textHigh,
    ),
    titleLarge: TextStyle(
      fontSize: 18,
      height: 1.25,
      fontWeight: FontWeight.w600,
      color: p.textHigh,
    ),
    titleMedium: TextStyle(
      fontSize: 16,
      height: 1.3,
      fontWeight: FontWeight.w600,
      color: p.textHigh,
    ),
    titleSmall: TextStyle(
      fontSize: 14,
      height: 1.35,
      fontWeight: FontWeight.w600,
      color: p.textHigh,
    ),
    bodyLarge: TextStyle(fontSize: 16, height: 1.55, color: p.textMid),
    bodyMedium: TextStyle(fontSize: 14, height: 1.55, color: p.textMid),
    bodySmall: TextStyle(fontSize: 12.5, height: 1.45, color: p.textLow),
    labelLarge: TextStyle(
      fontSize: 14,
      height: 1.2,
      fontWeight: FontWeight.w600,
      color: p.textHigh,
    ),
    labelMedium: TextStyle(
      fontSize: 12.5,
      height: 1.2,
      fontWeight: FontWeight.w600,
      color: p.textMid,
    ),
    labelSmall: TextStyle(
      fontSize: 11,
      height: 1.2,
      fontWeight: FontWeight.w700,
      color: p.textLow,
    ),
  );
}
