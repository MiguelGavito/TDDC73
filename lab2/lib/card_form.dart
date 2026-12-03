import 'dart:math';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'card_utils.dart';
import 'credit_card.dart';
import 'widgets/expiration_field_widget.dart';

class CardForm extends StatefulWidget {
  const CardForm({super.key});

  @override
  State<CardForm> createState() => _CardFormState();
}

class _CardFormState extends State<CardForm> {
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

  @override
  void initState() {
    super.initState();
    cardNumberController.addListener(() => setState(() {}));
    cardNameController.addListener(() => setState(() {}));
    cardCvvController.addListener(() => setState(() {}));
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

  String get cardType {
    return getCardType(cardNumberController.text);
  }

  String get cardMask => cardType == 'amex' ? amexCardMask : otherCardMask;

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFDDEEFC),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final maxWidth = constraints.maxWidth;
            final cardWidth = maxWidth - 40;
            final cardHeight = cardWidth / 1.586;

            return Stack(
              children: [
                // FORMULARIO: capa trasera
                Container(
                  width: double.infinity,
                  margin: EdgeInsets.only(top: cardHeight / 2),
                  padding: EdgeInsets.fromLTRB(
                    35,
                    cardHeight / 2 + 25,
                    35,
                    35,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF5A7494)
                            .withValues(alpha: 0.4),
                        offset: const Offset(0, 30),
                        blurRadius: 60,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Número de tarjeta
                      TextField(
                        controller: cardNumberController,
                        autofocus: true,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(
                            cardType == 'amex' ? 15 : 16,
                          ),
                        ],
                        decoration: const InputDecoration(
                          labelText: 'Card Number',
                          border: OutlineInputBorder(),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Nombre del titular
                      TextField(
                        controller: cardNameController,
                        decoration: const InputDecoration(
                          labelText: 'Card Holder Name',
                          border: OutlineInputBorder(),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Month, Year y CVV
                      ExpirationDateWidget(
                        cardMonth: cardMonth,
                        cardYear: cardYear,
                        minCardYear: minCardYear,
                        cardType: cardType,
                        cardCvvController: cardCvvController,
                        cvvFocus: cvvFocus,
                        onMonthChanged: (value) {
                          setState(() => cardMonth = value);
                        },
                        onYearChanged: (value) {
                          setState(() => cardYear = value);
                        },
                      ),

                      const SizedBox(height: 24),

                      // Submit
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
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

                // TARJETA: capa delantera
                Positioned(
                  top: 0,
                  left: 20,
                  right: 20,
                  child: CreditCard(
                    cardBackground: currentCardBackground,
                    cardType: cardType,
                    cardNumber: cardNumberController.text,
                    cardMask: cardMask,
                    cardName: cardNameController.text,
                    cardMonth: cardMonth,
                    cardYear: cardYear,
                    cardCvv: cardCvvController.text,
                    isFlipped: isCardFlipped,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }


}
