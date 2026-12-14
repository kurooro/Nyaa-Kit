import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nyaa_kit/nyaa_kit.dart';

void main() {
  testWidgets('poster grid fits a small phone without overflow', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MaterialApp(
        theme: NyaaTheme.light(),
        home: Scaffold(
          body: SingleChildScrollView(
            child: NyaaPage(
              child: NyaaResponsiveGrid(
                itemCount: 2,
                itemBuilder: (_, index) => const NyaaPosterCard(
                  title: 'A long collection title that wraps over two lines',
                  subtitle: 'Metadata',
                ),
              ),
            ),
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('release card content fits its configured rail height', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: NyaaTheme.light(),
        home: const Scaffold(
          body: SizedBox(
            width: 330,
            height: 124,
            child: NyaaReleaseCard(
              title: 'Les sentiers de cuivre',
              chapterTitle: 'Chapitre 12',
              releaseLabel: '14/12/2026',
              badge: 'Nouveau',
            ),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
  });

  testWidgets('hero actions fit on a small phone', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MaterialApp(
        theme: NyaaTheme.dark(),
        home: const Scaffold(
          body: NyaaHeroBanner(
            title: 'A shared visual language',
            subtitle: 'Themes, cards and responsive navigation.',
            primaryActionLabel: 'Open collection',
            secondaryActionLabel: 'Learn more',
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    final banner = tester.getSize(find.byType(NyaaHeroBanner));
    expect(
      banner.height,
      greaterThanOrEqualTo(banner.width / NyaaMediaRatio.backdrop),
    );
  });

  testWidgets('image renders a local provider and handles decode failure', (
    tester,
  ) async {
    final bytes = base64Decode(
      'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNk+A8AAQUBAScY42YAAAAASUVORK5CYII=',
    );
    await tester.pumpWidget(
      MaterialApp(
        home: SizedBox(
          width: 100,
          child: NyaaImage(image: MemoryImage(bytes), aspectRatio: 1),
        ),
      ),
    );
    await tester.runAsync(() async {
      await precacheImage(
        MemoryImage(bytes),
        tester.element(find.byType(NyaaImage)),
      );
    });
    await tester.pump();
    expect(find.byType(Image), findsOneWidget);
    await tester.pumpWidget(
      MaterialApp(
        home: SizedBox(
          width: 100,
          child: NyaaImage(image: const _FailedImage(), aspectRatio: 1),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('nyaa-image-fallback')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

class _FailedImage extends ImageProvider<_FailedImage> {
  const _FailedImage();

  @override
  Future<_FailedImage> obtainKey(ImageConfiguration configuration) =>
      SynchronousFuture(this);

  @override
  ImageStreamCompleter loadImage(
    _FailedImage key,
    ImageDecoderCallback decode,
  ) {
    return OneFrameImageStreamCompleter(
      Future<ImageInfo>.error(StateError('Image unavailable')),
    );
  }
}
