import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nyaa_kit/nyaa_kit.dart';

void main() {
  const destinations = [
    NyaaNavigationDestination(icon: Icons.home, label: 'Home'),
    NyaaNavigationDestination(icon: Icons.search, label: 'Explore'),
  ];

  tearDown(
    () => TestWidgetsFlutterBinding.instance.platformDispatcher.views.first
        .resetPhysicalSize(),
  );

  testWidgets('navigation shell uses a rail on wide windows', (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 800));
    await tester.pumpWidget(
      MaterialApp(
        theme: NyaaTheme.light(),
        home: NyaaNavigationShell(
          destinations: destinations,
          selectedIndex: 0,
          onDestinationSelected: (_) {},
          child: const Text('Content'),
        ),
      ),
    );

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });

  testWidgets('empty media rail does not reserve space', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: NyaaTheme.light(),
        home: const NyaaMediaRail(
          title: 'Empty',
          itemCount: 0,
          itemBuilder: _buildItem,
        ),
      ),
    );

    expect(find.text('Empty'), findsNothing);
    expect(find.byType(ListView), findsNothing);
  });

  testWidgets('media rail gives each item its configured width', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(800, 800));
    await tester.pumpWidget(
      MaterialApp(
        theme: NyaaTheme.light(),
        home: NyaaMediaRail(
          title: 'Rail',
          itemCount: 1,
          itemWidth: 120,
          itemHeight: 80,
          itemBuilder: (context, index) =>
              const ColoredBox(key: Key('rail-item'), color: Colors.red),
        ),
      ),
    );

    expect(tester.getSize(find.byKey(const Key('rail-item'))).width, 120);
  });

  testWidgets('responsive grid renders all items', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: NyaaTheme.light(),
        home: NyaaResponsiveGrid(
          itemCount: 4,
          itemBuilder: (context, index) => Text('Item $index'),
        ),
      ),
    );

    expect(find.text('Item 0'), findsOneWidget);
    expect(find.text('Item 3'), findsOneWidget);
  });

  testWidgets('responsive grid respects its maximum item width', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(1440, 900));
    await tester.pumpWidget(
      MaterialApp(
        home: NyaaResponsiveGrid(
          itemCount: 10,
          minItemWidth: 150,
          maxItemWidth: 240,
          itemBuilder: (context, index) => Text('Item $index'),
        ),
      ),
    );

    final grid = tester.widget<GridView>(find.byType(GridView));
    final delegate =
        grid.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount;
    expect(delegate.crossAxisCount, 6);
  });

  testWidgets('navigation shell forwards selected destination changes', (
    tester,
  ) async {
    var selected = -1;
    await tester.binding.setSurfaceSize(const Size(390, 800));
    await tester.pumpWidget(
      MaterialApp(
        theme: NyaaTheme.light(),
        home: NyaaNavigationShell(
          destinations: destinations,
          selectedIndex: 0,
          onDestinationSelected: (index) => selected = index,
          child: const Text('Content'),
        ),
      ),
    );

    await tester.tap(find.text('Explore'));
    expect(selected, 1);
  });
}

Widget _buildItem(BuildContext context, int index) => Text('Item $index');
