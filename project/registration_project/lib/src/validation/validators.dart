/// Defines reusable form validation functions.
library;

/// A function that validates a value and returns an error message or `null`.
typedef Validator = String? Function(String? value);

final RegExp _emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+$');

/// Checks [value] is present, returning an error if it is empty.
String? requiredValidator(String? value) {
  if (value == null || value.isEmpty) {
    return 'This field is required.';
  }

  return null;
}

/// Checks a non-empty [value] for a valid email format.
String? emailValidator(String? value) {
  if (value == null || value.isEmpty) {
    return null;
  }

  if (!_emailRegex.hasMatch(value)) {
    return 'Please enter a valid email address.';
  }

  return null;
}

/// Creates a validator that checks [value] has at least [minLength] characters.
Validator minLengthValidator(int minLength) {
  return (String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    if (value.length < minLength) {
      return 'Please enter at least $minLength characters.';
    }

    return null;
  };
}
