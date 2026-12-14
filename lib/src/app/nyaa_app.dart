import 'package:flutter/material.dart';

import '../theme/nyaa_palette.dart';
import '../theme/nyaa_theme.dart';

class NyaaApp extends StatelessWidget {
  const NyaaApp({
    required this.routerConfig,
    super.key,
    this.title = 'Nyaa',
    this.themeMode = ThemeMode.system,
    this.seed = NyaaPalette.kSeed,
    this.reducedMotion = false,
  });

  final RouterConfig<Object> routerConfig;
  final String title;
  final ThemeMode themeMode;
  final Color seed;
  final bool reducedMotion;

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: title,
      routerConfig: routerConfig,
      theme: NyaaTheme.light(seed: seed),
      darkTheme: NyaaTheme.dark(seed: seed),
      themeMode: themeMode,
      builder: (context, child) {
        final media = MediaQuery.of(context);
        return MediaQuery(
          data: media.copyWith(
            disableAnimations: reducedMotion || media.disableAnimations,
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}
