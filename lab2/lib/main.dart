import 'dart:math';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

class CardForm extends StatefulWidget {
  const CardForm({super.key});

  @override
  State<CardForm> createState() => _CardFormState();
}

class _CardFormState extends State<CardForm> {
  // ===== data() =====
  final int currentCardBackground = Random().nextInt(25) + 1;
  final TextEditingController cardNumberController = TextEditingController();
  final TextEditingController cardNameController = TextEditingController();
  final TextEditingController cardCvvController = TextEditingController();
  String? cardMonth;
  String? cardYear;
  final int minCardYear = DateTime.now().year;

  static const String amexCardMask = '#### ###### #####';
  static const String otherCardMask = '#### #### #### ####';

  bool isCardFlipped = false;
  final FocusNode cvvFocus = FocusNode();

  // ===== mounted() =====
  @override
  void initState() {
    super.initState();
    // Cada vez que cambia el número, se redibuja la pantalla (logo, máscara...)
    cardNumberController.addListener(() => setState(() {}));
    // Girar la tarjeta cuando el CVV tiene el foco
    cvvFocus.addListener(() {
      setState(() => isCardFlipped = cvvFocus.hasFocus);
    });
  }

  @override
  void dispose() {
    cardNumberController.dispose();
    cardNameController.dispose();
    cardCvvController.dispose();
    cvvFocus.dispose();
    super.dispose();
  }

  // ===== computed: getCardType =====
  String get cardType {
    final number = cardNumberController.text;
    if (RegExp(r'^4').hasMatch(number)) return 'visa';
    if (RegExp(r'^(34|37)').hasMatch(number)) return 'amex';
    if (RegExp(r'^5[1-5]').hasMatch(number)) return 'mastercard';
    if (RegExp(r'^6011').hasMatch(number)) return 'discover';
    if (RegExp(r'^9792').hasMatch(number)) return 'troy';
    return 'visa'; // tipo por defecto
  }

  // Sustituye a cardNumberTemp: la máscara depende del tipo de tarjeta
  String get cardMask => cardType == 'amex' ? amexCardMask : otherCardMask;

  // ===== Vista mínima para probarlo =====
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Image.asset('assets/$cardType.png', height: 45),
            TextField(
              controller: cardNumberController,
              autofocus: true, // equivale al .focus() de mounted()
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(cardType == 'amex' ? 15 : 16),
              ],
              decoration: const InputDecoration(
                labelText: 'Card Number',
                // hintText: '#### #### #### ####',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: cardNameController,
              decoration: const InputDecoration(
                labelText: 'Card Holder Name',
                border: OutlineInputBorder(),
                ),
            ),
            Row(
              children: [
                Expanded(child : Center(child : DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: 'Month',
                      // border: OutlineInputBorder(),
                    ),
                    initialValue: cardMonth,
                    items: List.generate(12, (index) {
                      final month = (index + 1).toString().padLeft(2, '0');

                      return DropdownMenuItem(
                        value: month,
                        child: Text(month),
                      );
                    }),
                    onChanged: (value) {
                      setState(() {
                        cardMonth = value;
                      });
                    },
                ))),
                Expanded(child : Center(child : DropdownButtonFormField<String>(
                  decoration: const InputDecoration(
                    labelText: 'Year',
                    // border: OutlineInputBorder(),
                  ),
                  initialValue: cardYear,
                  items: List.generate(10, (index) {
                    final year = (DateTime.now().year + index).toString();

                    return DropdownMenuItem(
                      value: year,
                      child: Text(year),
                    );
                  }),
                  onChanged: (value) {
                    setState(() {
                      cardYear = value;
                    });
                  },
                ))),
                const SizedBox(width: 8),
                Expanded(child : Center(child : TextField(
                  controller: cardCvvController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(cardType == 'amex' ? 4 : 3),
                  ],
                  // decoration: const InputDecoration(labelText: 'CVV')
                ))),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size.fromHeight(55),
                    backgroundColor: const Color(0xFF2364D2),
                    foregroundColor: Colors.white,
                    elevation: 8,
                    shadowColor: const Color(0xFF2364D2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  child: const Text(
                    'Submit',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

void main() {
  runApp(
    const MaterialApp(
      home: CardForm(),
    ),
  );
}
