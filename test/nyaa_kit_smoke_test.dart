import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nyaa_kit/nyaa_kit.dart';

void main() {
  test('exports the package version and default brand seed', () {
    expect(nyaaKitVersion, '0.1.0');
    expect(NyaaPalette.kSeed, const Color(0xFF643E5B));
  });

  test('derives distinct light and dark palettes from a seed', () {
    final light = NyaaPalette.fromSeed(NyaaPalette.kSeed, Brightness.light);
    final dark = NyaaPalette.fromSeed(NyaaPalette.kSeed, Brightness.dark);

    expect(light.canvas, isNot(dark.canvas));
    expect(light.brightness, Brightness.light);
    expect(dark.brightness, Brightness.dark);
    expect(
      light.textHigh.computeLuminance(),
      lessThan(light.canvas.computeLuminance()),
    );
    expect(
      dark.textHigh.computeLuminance(),
      greaterThan(dark.canvas.computeLuminance()),
    );
    expect(
      NyaaPalette.contrastRatio(light.textHigh, light.canvas),
      greaterThanOrEqualTo(4.5),
    );
    expect(
      NyaaPalette.contrastRatio(dark.textHigh, dark.canvas),
      greaterThanOrEqualTo(4.5),
    );
    expect(
      NyaaPalette.contrastRatio(light.onAccent, light.accentSoft),
      greaterThanOrEqualTo(4.5),
    );
    expect(
      NyaaPalette.contrastRatio(dark.onAccent, dark.accentSoft),
      greaterThanOrEqualTo(4.5),
    );
  });

  test('light theme exposes NyaaPalette extension', () {
    final theme = NyaaTheme.light();

    expect(theme.useMaterial3, isTrue);
    expect(theme.extension<NyaaPalette>(), isNotNull);
  });

  test('theme foregrounds maintain readable contrast across seeds', () {
    for (final seed in [
      NyaaPalette.kSeed,
      const Color(0xFF176B87),
      const Color(0xFFC46A18),
    ]) {
      for (final brightness in Brightness.values) {
        final theme = brightness == Brightness.light
            ? NyaaTheme.light(seed: seed)
            : NyaaTheme.dark(seed: seed);
        final scheme = theme.colorScheme;
        expect(
          NyaaPalette.contrastRatio(
            scheme.onPrimaryContainer,
            scheme.primaryContainer,
          ),
          greaterThanOrEqualTo(4.5),
        );
        expect(
          NyaaPalette.contrastRatio(
            scheme.onSecondaryContainer,
            scheme.secondaryContainer,
          ),
          greaterThanOrEqualTo(4.5),
        );
        final palette = theme.extension<NyaaPalette>()!;
        expect(
          NyaaPalette.contrastRatio(palette.textLow, palette.canvas),
          greaterThanOrEqualTo(4.5),
        );
        expect(
          NyaaPalette.contrastRatio(palette.actionAccent, palette.canvas),
          greaterThanOrEqualTo(4.5),
        );
      }
    }
  });

  test('defines shared dimensions and ratios', () {
    expect(NyaaSpace.md, 16);
    expect(NyaaRadii.md, 20);
    expect(NyaaMediaRatio.poster, 2 / 3);
    expect(NyaaMediaRatio.backdrop, 16 / 9);
    expect(NyaaBreakpoints.navigationRail, 600);
  });

  testWidgets('NyaaButton invokes its callback', (tester) async {
    var tapped = false;
    await tester.pumpWidget(
      MaterialApp(
        theme: NyaaTheme.light(),
        home: Scaffold(
          body: NyaaButton(label: 'Open', onPressed: () => tapped = true),
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    expect(tapped, isTrue);
  });

  testWidgets('NyaaImage uses fallback for a missing image', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: NyaaTheme.light(),
        home: const Scaffold(
          body: SizedBox(
            width: 160,
            child: NyaaImage(image: null, aspectRatio: 2 / 3),
          ),
        ),
      ),
    );

    expect(find.byKey(const Key('nyaa-image-fallback')), findsOneWidget);
  });

  testWidgets('offline state accepts localized title and message', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: NyaaTheme.light(),
        home: const Scaffold(
          body: NyaaOfflineState(title: 'Local only', message: 'Stored here'),
        ),
      ),
    );

    expect(find.text('Local only'), findsOneWidget);
    expect(find.text('Stored here'), findsOneWidget);
  });

  testWidgets('NyaaNavigationShell adapts at mobile width', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 800));
    await tester.pumpWidget(
      MaterialApp(
        theme: NyaaTheme.light(),
        home: NyaaNavigationShell(
          destinations: const [
            NyaaNavigationDestination(icon: Icons.home, label: 'Home'),
            NyaaNavigationDestination(icon: Icons.search, label: 'Explore'),
          ],
          selectedIndex: 0,
          onDestinationSelected: (_) {},
          child: const Text('Page'),
        ),
      ),
    );

    expect(find.text('Page'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    await tester.binding.setSurfaceSize(null);
  });
}
