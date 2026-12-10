/**
 * @file password_strength_meter.dart
 * @brief Displays password strength as a labeled progress bar.
 */

import 'package:flutter/material.dart';
import 'strength_algorithm.dart';

class PasswordStrengthMeter extends StatelessWidget {
  /** Password evaluated by this widget. */
  final String password;

  /** Algorithm used to evaluate the password. */
  final StrengthAlgorithm strengthAlgorithm;

  /**
   * @brief Creates a password strength meter.
   * @param key Widget key.
   * @param password Password to evaluate.
   * @param strengthAlgorithm Algorithm used to evaluate the password.
   */
  const PasswordStrengthMeter({
    super.key,
    required this.password,
    this.strengthAlgorithm = defaultStrengthAlgorithm,
  });

  /**
   * @brief Builds the strength bar and its label.
   * @param context Build context.
   * @return The strength meter widget.
   */
  @override
  Widget build(BuildContext context) {
    /** Result produced by the selected algorithm. */
    final strength = strengthAlgorithm(password);
    /** Text for the strength label. */
    final strengthText = _strengthText(strength);
    /** Color shared by the label and progress bar. */
    final strengthColor = _strengthColor(strength);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LinearProgressIndicator(
          value: _strengthValue(strength),
          color: strengthColor,
          backgroundColor: Colors.grey[300],
        ),
        SizedBox(height: 8),
        Text(
          strengthText,
          style: TextStyle(color: strengthColor),
        ),
      ],
    );
  }

  /**
   * @brief Gets the label for a specific strength level.
   * @param strength Password strength level.
   * @return The corresponding label.
   */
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

  /**
   * @brief Gets the display color for a specific strength level.
   * @param strength Password strength level.
   * @return The corresponding color.
   */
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

  /**
   * @brief Gets the progress fraction for a specific strength level.
   * @param strength Password strength level.
   * @return A value between 0.0 and 1.0.
   */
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
