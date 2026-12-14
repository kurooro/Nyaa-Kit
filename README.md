# Nyaa-Kit

Shared Flutter visual foundations for Nya applications. Package `nyaa_kit`
provides a seed-derived light/dark theme, clay surfaces, controls, media cards,
responsive navigation, grids, rails, feedback states and settings sections.

```yaml
dependencies:
  nyaa_kit:
    git:
      url: https://github.com/kurooro/Nyaa-Kit.git
      ref: v0.1.0
```

Import `package:nyaa_kit/nyaa_kit.dart`. Use `NyaaApp(routerConfig: router)` with
your Flutter `RouterConfig<Object>`, or install `NyaaTheme.light()` and
`NyaaTheme.dark()` in your own MaterialApp. Applications own routes, localization,
entities, storage and business rules. Image widgets accept any Flutter
`ImageProvider<Object>` (asset, memory, file or network) and a null/error fallback.

```dart
NyaaPosterCard(
  title: 'A collection',
  image: const AssetImage('assets/cover.png'),
  subtitle: 'Consumer metadata',
  onTap: openCollection,
)
```

## Verification and gallery

```sh
flutter pub get
flutter analyze
flutter test
cd example
flutter pub get
flutter test
flutter run -d chrome
```

The executable gallery uses only the public barrel and no external images.
See [public components](docs/components.md). MIT licensed; no third-party visual
assets are bundled by the package. Compatible with Flutter 3.50.3 / Dart 3.14.
