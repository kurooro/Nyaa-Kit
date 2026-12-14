# Public API

All symbols are exported by `lib/nyaa_kit.dart`. Widgets use ordinary Flutter
callbacks and display values; the kit has no product/domain dependencies.

## Foundations

- `nyaaKitVersion`: package version.
- `NyaaPalette.fromSeed(seed, brightness)`: semantic surfaces, text, brand,
  accents, borders, success/warning/danger, clay light/shadow. Default seed
  `0xFF643E5B`. `context.nyaaPalette` reads the ThemeExtension.
- `NyaaTheme.light(seed:)`, `NyaaTheme.dark(seed:)`: Material 3 themes.
- `NyaaSpace`: 4/8/12/16/24/32/48/72 spacing and desktop gutter 56.
- `NyaaRadii`: 10/14/20/28/36/pill with corresponding BorderRadius constants.
- `NyaaMotion`: 90/180/320/620ms and standard/emphasized curves.
- `NyaaDepth`: background/content/raised/floating/overlay, elevation/shadowScale.
- `NyaaMediaRatio`: poster 2:3, backdrop/thumbnail 16:9, webtoon fallback 0.66.
- `NyaaBreakpoints`: navigation rail 600, page padding 840, expanded rail 1200.
- `NyaaApp`: consumer routerConfig, title, themeMode, seed, reducedMotion.

## Structure

- `NyaaNavigationDestination(icon, label, selectedIcon)` is a display value.
- `NyaaNavigationShell(child, destinations, selectedIndex,
  onDestinationSelected)` invokes the supplied index callback. NavigationBar
  below 600px; rail from 600px; extended rail from 1200px.
- `NyaaPage(child, padding)` constrains content width and supplies page margins.
- `NyaaMediaRail(title, subtitle, itemCount, itemBuilder, itemWidth, itemHeight,
  trailing)` omits zero-item rails, bounds horizontal items, and reserves a
  360px default height suitable for poster cards with two-line metadata.
- `NyaaResponsiveGrid(itemCount, itemBuilder, minItemWidth, maxItemWidth, gap,
  childAspectRatio)` is shrink-wrapped inside a consumer scroll view.

## Controls and settings

`NyaaSurface` supports flat/raised/inset relief, padding, color and radius.
`NyaaButton` supports primary/secondary/ghost/destructive variants, label, icon,
callback and expanded width. Null callbacks disable actions. `NyaaIconButton`
requires a tooltip. `NyaaChip` accepts selected/onSelected. `NyaaTextField`
accepts controller, focus, label/hint and change/submit callbacks.
`NyaaSwitch`, `NyaaCheckbox`, `NyaaSlider` and `NyaaSelect<T>` wrap Material
controls. `NyaaProgressBar(value)` clamps progress to [0,1].

`NyaaSettingTile(title, subtitle, leading, trailing, onTap)` and
`NyaaSettingsSection(title, description, children)` compose settings pages.
`showNyaaConfirmation` accepts consumer title/message/confirm/cancel labels;
`showNyaaSheet<T>` accepts a WidgetBuilder.

## Content

- `NyaaImage(image, aspectRatio, fit, placeholder)` supports null/loading/error
  fallback. Consumers control image provenance and caching.
- `NyaaPosterCard`: title, image, subtitle, metadata, badge, progress, width, onTap.
- `NyaaWideCard`: title, image, subtitle, metadata, trailing, onTap.
- `NyaaProgressCard`: title, image, progress, progressLabel, subtitle, onTap.
- `NyaaReleaseCard`: title, chapterTitle, releaseLabel, image, badge, onTap.
- `NyaaHeroBanner`: title, image, subtitle, metadata, primary/secondary action
  labels and callbacks. Use in a width that accommodates the supplied copy.

Cards accept already-formatted strings and never interpret progress or dates.

## States

`NyaaEmptyState(title, message, action, icon)`,
`NyaaErrorState(title, message, onRetry, retryLabel)`,
`NyaaLoadingState(label)`, `NyaaOfflineState(title, message)`.
Applications supply localized copy and determine when each state applies.
