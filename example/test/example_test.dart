import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nyaa_kit_example/main.dart';

void main() {
  testWidgets('gallery starts with shared navigation and local cards', (
    tester,
  ) async {
    await tester.pumpWidget(const KitExample());
    expect(find.text('Nyaa-Kit Gallery'), findsOneWidget);
    expect(find.byType(NavigationRail), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
