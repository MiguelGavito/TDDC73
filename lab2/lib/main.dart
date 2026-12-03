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
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.grey.shade300),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // MONTH
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('MONTH'),
                        const SizedBox(height: 6),
                        DropdownButtonFormField<String>(
                          value: cardMonth,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 12,
                            ),
                          ),
                          hint: const Text('MM'),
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
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 10),

                  // YEAR
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('YEAR'),
                        const SizedBox(height: 6),
                        DropdownButtonFormField<String>(
                          value: cardYear,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 12,
                            ),
                          ),
                          hint: const Text('YY'),
                          items: List.generate(10, (index) {
                            final year = (minCardYear + index).toString();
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
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 10),

                  // CVV
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('CVV'),
                        const SizedBox(height: 6),
                        TextField(
                          controller: cardCvvController,
                          focusNode: cvvFocus,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(
                              cardType == 'amex' ? 4 : 3,
                            ),
                          ],
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            hintText: 'CVV',
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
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
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),  
            ],
          ),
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
