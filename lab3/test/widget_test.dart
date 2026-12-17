// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:lab3/main.dart';

void main() {
  testWidgets('shows the trending app filters', (WidgetTester tester) async {
    await tester.pumpWidget(const GitHubTrendingApp());

    expect(find.text('GitHub Trending'), findsOneWidget);
    expect(find.text('Language'), findsOneWidget);
    expect(find.text('Period'), findsOneWidget);
  });
}
