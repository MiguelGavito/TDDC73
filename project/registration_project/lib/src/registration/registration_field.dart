/// Defines the configuration for a registration form field.
library;

import '../validation/validators.dart';
import '../password/strength_algorithm.dart';

/// Configuration for one registration form field.
class RegistrationField {
  /// The field identifier used in submitted data.
  final String name;

  /// The label displayed for the field.
  final String label;

  /// Whether the field must have a value.
  final bool isRequired;

  /// Whether the field contains a password.
  final bool isPassword;

  /// The validation rules applied to the field.
  final List<Validator> validators;

  /// The optional password strength algorithm.
  final StrengthAlgorithm strengthAlgorithm;

  /// Creates a registration field configuration.
  const RegistrationField({
    required this.name,
    required this.label,
    this.isRequired = false,
    this.isPassword = false,
    this.validators = const [],
    this.strengthAlgorithm = defaultStrengthAlgorithm,
  });
}
