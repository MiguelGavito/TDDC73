import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:registration_sdk/registration_sdk.dart';

void main() {
  group('AccountRegistrationForm', () {
    testWidgets('validates fields and submits their values', (tester) async {
      Map<String, String>? submittedValues;
      final fields = [
        RegistrationField(
          name: 'email',
          label: 'Email',
          isRequired: true,
          validators: [emailValidator],
        ),
      ];

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AccountRegistrationForm(
              fields: fields,
              onSubmit: (values) => submittedValues = values,
            ),
          ),
        ),
      );

      await tester.tap(find.text('Register'));
      await tester.pumpAndSettle();
      expect(find.text('This field is required.'), findsOneWidget);
      expect(submittedValues, isNull);

      await tester.enterText(
        find.byKey(const ValueKey('email')),
        'not-an-email',
      );
      await tester.tap(find.text('Register'));
      await tester.pumpAndSettle();
      expect(find.text('Please enter a valid email address.'), findsOneWidget);
      expect(submittedValues, isNull);

      await tester.enterText(
        find.byKey(const ValueKey('email')),
        'person@example.com',
      );
      await tester.tap(find.text('Register'));
      await tester.pumpAndSettle();

      expect(submittedValues, {'email': 'person@example.com'});
    });

    testWidgets('shows password strength and masks the password', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AccountRegistrationForm(
              fields: const [
                RegistrationField(
                  name: 'password',
                  label: 'Password',
                  isPassword: true,
                ),
              ],
              onSubmit: (_) {},
            ),
          ),
        ),
      );

      expect(
        tester.widget<TextField>(find.byType(TextField)).obscureText,
        isTrue,
      );
      expect(find.text('Weak'), findsNothing);

      await tester.enterText(find.byKey(const ValueKey('password')), 'abc');
      await tester.pump();
      expect(find.text('Weak'), findsOneWidget);

      await tester.enterText(
        find.byKey(const ValueKey('password')),
        'Abcdef12!',
      );
      await tester.pump();
      expect(find.text('Strong'), findsOneWidget);
    });
  });
}
