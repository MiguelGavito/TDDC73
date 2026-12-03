import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

class ExpirationDateWidget extends StatelessWidget {
  final String? cardMonth;
  final String? cardYear;
  final int minCardYear;
  final String cardType;

  final TextEditingController cardCvvController;
  final FocusNode cvvFocus;

  final ValueChanged<String?> onMonthChanged;
  final ValueChanged<String?> onYearChanged;

  const ExpirationDateWidget({
    super.key,
    required this.cardMonth,
    required this.cardYear,
    required this.minCardYear,
    required this.cardType,
    required this.cardCvvController,
    required this.cvvFocus,
    required this.onMonthChanged,
    required this.onYearChanged,
  });

  @override
  Widget build(BuildContext context) {
    const headingStyle = TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.5,
    );
    const fieldDecoration = InputDecoration(
      border: OutlineInputBorder(),
      isDense: true,
      contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Fila de títulos
        Row(
          children: [
            Expanded(
              flex: 2,
              child: const Text('EXPIRATION DATE', style: headingStyle),
            ),
            const SizedBox(width: 16),
            const Expanded(child: Text('CVV', style: headingStyle)),
          ],
        ),

        const SizedBox(height: 8),

        // Fila de los tres campos
        Row(
          children: [
            // MONTH
            Expanded(
              child: DropdownButtonFormField<String>(
                isExpanded: true,
                initialValue: cardMonth,
                decoration: fieldDecoration,
                hint: const Text('MM'),
                items: List.generate(12, (index) {
                  final month = (index + 1).toString().padLeft(2, '0');
                  return DropdownMenuItem<String>(
                    value: month,
                    child: Text(month),
                  );
                }),
                onChanged: onMonthChanged,
              ),
            ),

            const SizedBox(width: 8),

            // YEAR
            Expanded(
              child: DropdownButtonFormField<String>(
                isExpanded: true,
                initialValue: cardYear,
                decoration: fieldDecoration,
                hint: const Text('YY'),
                items: List.generate(10, (index) {
                  final year = (minCardYear + index).toString();
                  return DropdownMenuItem<String>(
                    value: year,
                    child: Text(year),
                  );
                }),
                onChanged: onYearChanged,
              ),
            ),

            const SizedBox(width: 16),

            // CVV
            Expanded(
              child: TextField(
                controller: cardCvvController,
                focusNode: cvvFocus,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(cardType == 'amex' ? 4 : 3),
                ],
                decoration: fieldDecoration,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
