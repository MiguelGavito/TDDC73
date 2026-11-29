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
              decoration: const InputDecoration(labelText: 'Card Number'),
            ),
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