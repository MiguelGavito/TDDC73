<!--
This README describes the package. If you publish this package to pub.dev,
this README's contents appear on the landing page for your package.

For information about how to write a good package README, see the guide for
[writing package pages](https://dart.dev/tools/pub/writing-package-pages).

For general information about developing packages, see the Dart guide for
[creating packages](https://dart.dev/guides/libraries/create-packages)
and the Flutter guide for
[developing packages and plugins](https://flutter.dev/to/develop-packages).
-->

# Registration SDK

A small Flutter SDK demonstrating two interaction patterns: account
registration and password strength feedback.

## Features

- Build registration forms from configurable fields.
- Apply required and custom field validators.
- Show password strength while the user types.
- Replace the default password-strength algorithm per password field.

## Project structure

```text
lib/
  registration_sdk.dart        Package entry point
  src/
    password/                   Password strength algorithm and meter
    registration/                Registration field configuration and form
    validation/                  Reusable form validators
example/lib/                     Example Flutter app
test/                            Package tests
```

The `src/` folder contains the package implementation. The example app shows
how the package can be used, and `test/` contains its automated tests.

## Getting started

This package requires Flutter. Add `registration_sdk` as a dependency, then
import its public API:

## Usage

```dart
import 'package:registration_sdk/registration_sdk.dart';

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
  ),
];

Widget buildRegistrationForm() {
  return AccountRegistrationForm(
    fields: fields,
    onSubmit: (values) {
      // Handle the validated field values.
    },
  );
}
```

## Additional information

Run the example app from `example/` to see the form in use. Run
`flutter test` from the package root to execute the SDK widget tests.
