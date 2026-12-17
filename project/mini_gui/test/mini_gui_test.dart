import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_gui/mini_gui.dart';

void main() {
  testWidgets('MiniButton handles taps', (tester) async {
    var pressed = false;

    await tester.pumpWidget(
      MiniVStack(
        width: 240,
        height: 100,
        alignment: MiniCrossAlignment.start,
        children: [
          MiniButton(label: 'Tap', width: 120, onPressed: () => pressed = true),
        ],
      ),
    );

    await tester.tap(find.byType(MiniButton));

    expect(pressed, isTrue);
  });

  testWidgets('MiniToggle reports the requested value', (tester) async {
    bool? changedValue;

    await tester.pumpWidget(
      MiniVStack(
        width: 180,
        height: 80,
        alignment: MiniCrossAlignment.start,
        children: [
          MiniToggle(value: false, onChanged: (value) => changedValue = value),
        ],
      ),
    );

    await tester.tap(find.byType(MiniToggle));

    expect(changedValue, isTrue);
  });

  testWidgets('MiniVStack and MiniHStack position their children', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MiniVStack(
        width: 300,
        height: 180,
        spacing: 12,
        alignment: MiniCrossAlignment.start,
        children: [
          MiniButton(
            key: ValueKey('vertical-first'),
            label: 'First',
            width: 120,
            height: 48,
            onPressed: _noop,
          ),
          MiniHStack(
            width: 280,
            height: 60,
            spacing: 10,
            alignment: MiniCrossAlignment.center,
            children: [
              MiniButton(
                key: ValueKey('horizontal-first'),
                label: 'Left',
                width: 100,
                height: 48,
                onPressed: _noop,
              ),
              MiniButton(
                key: ValueKey('horizontal-second'),
                label: 'Right',
                width: 100,
                height: 48,
                onPressed: _noop,
              ),
            ],
          ),
        ],
      ),
    );

    final verticalFirst = tester.getTopLeft(
      find.byKey(const ValueKey('vertical-first')),
    );
    final horizontalFirst = tester.getTopLeft(
      find.byKey(const ValueKey('horizontal-first')),
    );
    final horizontalSecond = tester.getTopLeft(
      find.byKey(const ValueKey('horizontal-second')),
    );

    expect(horizontalFirst.dy, greaterThan(verticalFirst.dy));
    expect(horizontalSecond.dx, greaterThan(horizontalFirst.dx));
  });
}

void _noop() {}
