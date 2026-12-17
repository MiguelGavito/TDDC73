# Project Report: Mini SDK of Interaction Patterns

## 1. Project Goal

This project implements a small Flutter SDK containing two interaction
patterns: **Account Registration** and **Password Strength Meter**. The goal is
to let another developer configure and reuse these components in a Flutter
application.

The SDK does not create accounts or connect to a server. The form passes
validated data to an `onSubmit` callback; the host application decides what to
do with it.

## 2. Implemented Patterns

### 2.1 Account Registration

[AccountRegistrationForm](./lib/src/registration/account_registration_form.dart)
builds one text field for each
[RegistrationField](./lib/src/registration/registration_field.dart). Each
configuration defines the field's name and label, whether it is required,
whether it contains a password, and which validators to apply.

When the user presses **Register**, the form validates every field. If
validation fails, it displays the relevant error and does not call `onSubmit`.
If all fields are valid, it passes their values in a `Map<String, String>`.

The implementation uses basic Flutter UI widgets such as `TextFormField`,
`Form`, and `ElevatedButton`. The SDK provides the dynamic field composition,
validator integration, map construction, and callback behavior.

### 2.2 Password Strength Meter

[PasswordStrengthMeter](./lib/src/password/password_strength_meter.dart)
displays a progress bar and a strength label. The registration form places it
below each field marked as a password and updates it while the user types.

The default algorithm adds one point for each condition met:

- The password has at least 8 characters.
- It contains an uppercase letter.
- It contains a number.
- It contains a symbol.

Scores of 0–1 are **Weak**, 2–3 are **Medium**, and 4 is **Strong**. Each
password field can use a different strength algorithm. The current meter
appearance (bar, colors, and labels) is fixed.

## 3. SDK Structure

- [lib/registration_sdk.dart](./lib/registration_sdk.dart): public entry point
  that exports the SDK API.
- [registration_field.dart](./lib/src/registration/registration_field.dart):
  field configuration.
- [account_registration_form.dart](./lib/src/registration/account_registration_form.dart):
  form rendering and submission.
- [validators.dart](./lib/src/validation/validators.dart): reusable validators.
- [strength_algorithm.dart](./lib/src/password/strength_algorithm.dart):
  strength levels and algorithm.
- [password_strength_meter.dart](./lib/src/password/password_strength_meter.dart):
  strength visualization.
- [example/](./example/): demo application, separate from the SDK.
- [test/](./test/): package tests.

## 4. Using the SDK

An application imports the public API and configures the fields it needs:

```dart
import 'package:material_ui/material_ui.dart';
import 'package:registration_sdk/registration_sdk.dart';

PasswordStrength strengthByLength(String password) {
  if (password.length >= 12) return PasswordStrength.strong;
  if (password.length >= 8) return PasswordStrength.medium;
  return PasswordStrength.weak;
}

final fields = [
  const RegistrationField(
    name: 'name',
    label: 'Full name',
    isRequired: true,
  ),
  RegistrationField(
    name: 'email',
    label: 'Email',
    isRequired: true,
    validators: [emailValidator],
  ),
  RegistrationField(
    name: 'password',
    label: 'Password',
    isRequired: true,
    isPassword: true,
    validators: [minLengthValidator(8)],
    strengthAlgorithm: strengthByLength,
  ),
];

Widget buildRegistrationForm() {
  return Scaffold(
    body: Padding(
      padding: const EdgeInsets.all(24),
      child: AccountRegistrationForm(
        fields: fields,
        onSubmit: (values) {
          // The host application receives the validated field values here.
        },
      ),
    ),
  );
}
```

The `strengthByLength` function demonstrates how to replace the default
algorithm. The current demo application uses the reusable validators and the
default strength algorithm.

## 5. Demo Application

[registration_screen.dart](./example/lib/registration_screen.dart) configures
three fields: full name, email, and password. The email must have a valid format
and the password must contain at least 8 characters. On valid submission, the
demo displays a `SnackBar` containing the email received by `onSubmit`.

The demo shows how to integrate the package. It does not store the submitted
data or perform a real account registration.

## 6. Tests and Running the Project

The tests in [registration_sdk_test.dart](./test/registration_sdk_test.dart)
verify that:

- An empty required field displays an error and does not submit data.
- An invalid email is rejected.
- A valid email is passed to `onSubmit`.
- The password field obscures its contents and the strength meter changes as
  the user types.

The test in [widget_test.dart](./example/test/widget_test.dart) checks that the
demo screen and its main fields are rendered.

Run analysis and tests from the package root:

```bash
flutter pub get
flutter analyze
flutter test
```

Validate and run the demo application:

```bash
cd example
flutter pub get
flutter analyze
flutter test
flutter run
```

In the latest verification, static analysis reported no issues and all package
and example tests passed.

## 7. Scope and Future Work

The SDK currently handles field values as strings, and the password meter
appearance is not configurable. Future improvements could add input types to
field configuration and allow customization of the meter's visualization as
well as its algorithm.

The project implements two patterns and a demo application, with widget tests.
It does not implement the custom UI framework required for grade 5.
