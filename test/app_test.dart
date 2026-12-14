import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nyaa_kit/nyaa_kit.dart';

void main() {
  testWidgets('app applies the consumer router, palette and reduced motion', (
    tester,
  ) async {
    final delegate = _GalleryRouter();
    addTearDown(delegate.dispose);
    await tester.pumpWidget(
      NyaaApp(
        title: 'Test gallery',
        routerConfig: RouterConfig<Object>(routerDelegate: delegate),
        themeMode: ThemeMode.dark,
        reducedMotion: true,
      ),
    );

    final context = tester.element(find.text('Routed content'));
    expect(Theme.of(context).brightness, Brightness.dark);
    expect(context.nyaaPalette.seed, NyaaPalette.kSeed);
    expect(MediaQuery.disableAnimationsOf(context), isTrue);
  });
}

class _GalleryRouter extends RouterDelegate<Object> with ChangeNotifier {
  @override
  Widget build(BuildContext context) {
    return Navigator(
      pages: const [
        MaterialPage<void>(child: Scaffold(body: Text('Routed content'))),
      ],
      onDidRemovePage: (_) {},
    );
  }

  @override
  Future<void> setNewRoutePath(Object configuration) async {}

  @override
  Future<bool> popRoute() async => false;
}
