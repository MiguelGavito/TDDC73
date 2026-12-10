/// Defines password strength levels and their default evaluation algorithm.
library;

/// Possible password strength levels.
enum PasswordStrength { weak, medium, strong }

/// A function that evaluates a password's strength.
typedef StrengthAlgorithm = PasswordStrength Function(String password);

final RegExp _uppercaseRegex = RegExp(r'[A-Z]');
final RegExp _numberRegex = RegExp(r'[0-9]');
final RegExp _symbolRegex = RegExp(r'[^A-Za-z0-9\s]');

/// Evaluates [password] strength using length and character variety.
PasswordStrength defaultStrengthAlgorithm(String password) {
  var score = 0;

  if (password.length >= 8) {
    score++;
  }
  if (_uppercaseRegex.hasMatch(password)) {
    score++;
  }
  if (_numberRegex.hasMatch(password)) {
    score++;
  }
  if (_symbolRegex.hasMatch(password)) {
    score++;
  }

  if (score <= 1) {
    return PasswordStrength.weak;
  } else if (score <= 3) {
    return PasswordStrength.medium;
  } else {
    return PasswordStrength.strong;
  }
}
