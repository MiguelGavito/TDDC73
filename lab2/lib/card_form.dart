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
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CreditCard(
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
            const SizedBox(height: 24),
            TextField(
              controller: cardNumberController,
              autofocus: true,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(cardType == 'amex' ? 15 : 16),
              ],
            ),
            TextField(controller: cardNameController),
            ExpirationDateWidget(
              cardMonth: cardMonth,
              cardYear: cardYear,
              minCardYear: minCardYear,
              cardType: cardType,
              cardCvvController: cardCvvController,
              cvvFocus: cvvFocus,
              onMonthChanged: (value) => setState(() => cardMonth = value),
              onYearChanged: (value) => setState(() => cardYear = value),
            ),
            const SizedBox(height: 16),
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
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
