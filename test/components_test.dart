import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nyaa_kit/nyaa_kit.dart';

Widget themed(Widget child) {
  return MaterialApp(
    theme: NyaaTheme.light(),
    home: Scaffold(body: child),
  );
}

void main() {
  testWidgets('controls expose selection, input and setting callbacks', (
    tester,
  ) async {
    var selected = false;
    var changed = '';
    var tapped = false;
    final controller = TextEditingController();

    await tester.pumpWidget(
      themed(
        Column(
          children: [
            NyaaChip(label: 'Genre', onSelected: (_) => selected = true),
            NyaaTextField(
              controller: controller,
              onChanged: (value) => changed = value,
            ),
            NyaaSettingTile(title: 'Theme', onTap: () => tapped = true),
          ],
        ),
      ),
    );

    await tester.tap(find.text('Genre'));
    await tester.enterText(find.byType(TextField), 'manga');
    await tester.tap(find.text('Theme'));

    expect(selected, isTrue);
    expect(changed, 'manga');
    expect(tapped, isTrue);
  });

  testWidgets('setting tiles render inside a decorated settings section', (
    tester,
  ) async {
    await tester.pumpWidget(
      themed(
        const NyaaSettingsSection(
          title: 'Appearance',
          children: [NyaaSettingTile(title: 'Reduce motion', onTap: _noop)],
        ),
      ),
    );

    expect(tester.takeException(), isNull);
  });

  testWidgets('progress is clamped to the normalized range', (tester) async {
    await tester.pumpWidget(themed(const NyaaProgressBar(value: 2)));

    final indicator = tester.widget<LinearProgressIndicator>(
      find.byType(LinearProgressIndicator),
    );
    expect(indicator.value, 1);
  });

  testWidgets('select reflects parent value changes', (tester) async {
    await tester.pumpWidget(themed(const _ControlledSelect()));

    await tester.tap(find.text('First'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Second').last);
    await tester.pumpAndSettle();

    expect(find.text('Second').first, findsOneWidget);
  });

  testWidgets('feedback states render their consumer text and actions', (
    tester,
  ) async {
    var retried = false;
    await tester.pumpWidget(
      themed(
        NyaaErrorState(
          title: 'Local error',
          message: 'Try again',
          onRetry: () => retried = true,
          retryLabel: 'Réessayer',
        ),
      ),
    );

    expect(find.text('Local error'), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
    await tester.tap(find.text('Réessayer'));
    expect(retried, isTrue);
  });
}

void _noop() {}

class _ControlledSelect extends StatefulWidget {
  const _ControlledSelect();

  @override
  State<_ControlledSelect> createState() => _ControlledSelectState();
}

class _ControlledSelectState extends State<_ControlledSelect> {
  String selection = 'First';

  @override
  Widget build(BuildContext context) {
    return NyaaSelect<String>(
      value: selection,
      items: const [
        DropdownMenuItem(value: 'First', child: Text('First')),
        DropdownMenuItem(value: 'Second', child: Text('Second')),
      ],
      onChanged: (value) {
        if (value != null) setState(() => selection = value);
      },
    );
  }
}
