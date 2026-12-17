import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_gui/mini_gui.dart';
import 'package:mini_gui_example/main.dart';

void main() {
  testWidgets('example displays both layouts and custom controls', (
    tester,
  ) async {
    await tester.pumpWidget(const MiniGuiExample());

    expect(find.byType(MiniVStack), findsOneWidget);
    expect(find.byType(MiniHStack), findsOneWidget);
    expect(find.byType(MiniButton), findsNWidgets(2));
    expect(find.byType(MiniToggle), findsNWidgets(2));
    expect(find.byType(MiniLabel), findsNWidgets(4));
  });

  testWidgets('custom button responds to a tap', (tester) async {
    await tester.pumpWidget(const MiniGuiExample());

    final button = find.byKey(const ValueKey('count-button'));
    await tester.tap(button);
    await tester.pump();

    expect(tester.widget<MiniButton>(button).label, 'Pressed 1 times');
  });

  testWidgets('custom toggle updates its controlled value', (tester) async {
    await tester.pumpWidget(const MiniGuiExample());

    final toggle = find.byKey(const ValueKey('vstack-toggle'));
    expect(tester.widget<MiniToggle>(toggle).value, isFalse);

    await tester.tap(toggle);
    await tester.pump();

    expect(tester.widget<MiniToggle>(toggle).value, isTrue);
  });
}
