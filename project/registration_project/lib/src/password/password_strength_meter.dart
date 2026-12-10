/// Displays password strength as a labeled progress bar.
library;

import 'package:flutter/material.dart';
import 'strength_algorithm.dart';

/// A widget that displays a password's strength.
class PasswordStrengthMeter extends StatelessWidget {
  /// The password evaluated by this widget.
  final String password;

  /// The algorithm used to evaluate [password].
  final StrengthAlgorithm strengthAlgorithm;

  /// Creates a password strength meter.
  const PasswordStrengthMeter({
    super.key,
    required this.password,
    this.strengthAlgorithm = defaultStrengthAlgorithm,
  });

  /// Builds the strength bar and its label.
  @override
  Widget build(BuildContext context) {
    if (password.isEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LinearProgressIndicator(
            value: 0.0,
            backgroundColor: Colors.grey[300],
          ),
        ],
      );
    }

    final strength = strengthAlgorithm(password);
    final strengthText = _strengthText(strength);
    final strengthColor = _strengthColor(strength);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LinearProgressIndicator(
          value: _strengthValue(strength),
          color: strengthColor,
          backgroundColor: Colors.grey[300],
        ),
        const SizedBox(height: 8),
        Text(
          strengthText,
          style: TextStyle(color: strengthColor),
        ),
      ],
    );
  }

  String _strengthText(PasswordStrength strength) {
    switch (strength) {
      case PasswordStrength.weak:
        return 'Weak';
      case PasswordStrength.medium:
        return 'Medium';
      case PasswordStrength.strong:
        return 'Strong';
    }
  }

  Color _strengthColor(PasswordStrength strength) {
    switch (strength) {
      case PasswordStrength.weak:
        return Colors.red;
      case PasswordStrength.medium:
        return Colors.orange;
      case PasswordStrength.strong:
        return Colors.green;
    }
  }

  double _strengthValue(PasswordStrength strength) {
    switch (strength) {
      case PasswordStrength.weak:
        return 0.33;
      case PasswordStrength.medium:
        return 0.66;
      case PasswordStrength.strong:
        return 1.0;
    }
  }
}
