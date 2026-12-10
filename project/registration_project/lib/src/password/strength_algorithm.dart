/**
 * @file strength_algorithm.dart
 * @brief Defines password strength levels and the default algorithm.
 */

/** Possible password strength levels. */
enum PasswordStrength { weak, medium, strong }

/** Function type for evaluating a password's strength. */
typedef StrengthAlgorithm = PasswordStrength Function(String password);

/**
 * @brief Evaluates password strength using its length.
 * @param password Password to evaluate.
 * @return The corresponding strength level.
 */
PasswordStrength defaultStrengthAlgorithm(String password) {
  if (password.length < 6) {
    return PasswordStrength.weak;
  } else if (password.length < 10) {
    return PasswordStrength.medium;
  } else {
    return PasswordStrength.strong;
  }
}
