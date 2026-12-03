import 'package:material_ui/material_ui.dart';

class CreditCard extends StatelessWidget {
  final int cardBackground;
  final String cardType;
  final String cardNumber;
  final String cardName;
  final String? cardMonth;
  final String? cardYear;
  final String cardCvv;
  final bool isFlipped;

  const CreditCard({
    super.key,
    required this.cardBackground,
    required this.cardType,
    required this.cardNumber,
    required this.cardName,
    required this.cardMonth,
    required this.cardYear,
    required this.cardCvv,
    required this.isFlipped,
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.586,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/$cardBackground.jpeg'),
            fit: BoxFit.cover,
          ),
          borderRadius: BorderRadius.circular(15),
          boxShadow: const [
            BoxShadow(
              color: Colors.black54,
              blurRadius: 12,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: isFlipped ? _buildBackSide() : _buildFrontSide(),
      ),
    );
  }

  Widget _buildFrontSide() {
    const labelStyle = TextStyle(color: Colors.white70, fontSize: 12);
    const valueStyle = TextStyle(
      color: Colors.white,
      fontSize: 16,
      fontFamily: 'monospace',
    );

    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Fila superior: chip + logo
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset('assets/chip.png', height: 40),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Image.asset(
                'assets/$cardType.png',
                key: ValueKey(cardType),
                height: 40,
              ),
            ),
          ],
        ),

        // 2. Número (de momento sin máscara)
        Text(
          _formatCardNumber(),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontFamily: 'monospace',
            letterSpacing: 2,
          ),
        ),

        // 3. Fila inferior: titular + caducidad
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Card Holder', style: labelStyle),
                  Text(
                    cardName.isEmpty ? 'FULL NAME' : cardName.toUpperCase(),
                    style: valueStyle,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Expires', style: labelStyle),
                Text('${cardMonth ?? 'MM'}/${cardYear ?? 'YY'}', style: valueStyle),
              ],
            ),
          ],
        ),
      ],
    );
  }

  String _formatCardNumber() {
    if (cardNumber.isEmpty) {
      return cardType == 'amex' ? '#### ###### #####' : '#### #### #### ####';
    }

    final groupLengths = cardType == 'amex' ? [4, 6, 5] : [4, 4, 4, 4];
    final groups = <String>[];
    var start = 0;

    for (final length in groupLengths) {
      if (start >= cardNumber.length) break;
      final end = start + length < cardNumber.length
          ? start + length
          : cardNumber.length;
      groups.add(cardNumber.substring(start, end));
      start = end;
    }

    return groups.join(' ');
  }

  Widget _buildBackSide() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        // Banda magnética: de borde a borde
        Container(height: 45, width: double.infinity, color: Colors.black87),

        // Etiqueta + banda blanca del CVV
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text('CVV', style: TextStyle(color: Colors.white, fontSize: 14)),
              const SizedBox(height: 5),
              Container(
                height: 40,
                width: double.infinity,
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  '*' * cardCvv.length,
                  style: const TextStyle(color: Color(0xFF1A3B5D), fontSize: 18),
                ),
              ),
            ],
          ),
        ),

        // Logo abajo a la derecha, semitransparente
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Opacity(
            opacity: 0.7,
            child: Image.asset('assets/images/$cardType.png', height: 35),
          ),
        ),
      ],
    );
  }
}