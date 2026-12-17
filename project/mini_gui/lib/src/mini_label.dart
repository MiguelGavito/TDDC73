import 'package:flutter/widgets.dart';

/// A text label painted directly on a canvas.
class MiniLabel extends StatelessWidget {
  final String text;
  final double width;
  final double height;
  final double fontSize;
  final Color color;
  final FontWeight fontWeight;
  final TextAlign textAlign;

  const MiniLabel({
    super.key,
    required this.text,
    required this.width,
    required this.height,
    this.fontSize = 18,
    this.color = const Color(0xFF202124),
    this.fontWeight = FontWeight.normal,
    this.textAlign = TextAlign.start,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width, height),
      painter: _MiniLabelPainter(
        text: text,
        fontSize: fontSize,
        color: color,
        fontWeight: fontWeight,
        textAlign: textAlign,
      ),
    );
  }
}

class _MiniLabelPainter extends CustomPainter {
  final String text;
  final double fontSize;
  final Color color;
  final FontWeight fontWeight;
  final TextAlign textAlign;

  const _MiniLabelPainter({
    required this.text,
    required this.fontSize,
    required this.color,
    required this.fontWeight,
    required this.textAlign,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: color,
          fontSize: fontSize,
          fontWeight: fontWeight,
        ),
      ),
      textDirection: TextDirection.ltr,
      textAlign: textAlign,
      maxLines: 2,
      ellipsis: '…',
    )..layout(maxWidth: size.width);

    final x = switch (textAlign) {
      TextAlign.center => (size.width - textPainter.width) / 2,
      TextAlign.right || TextAlign.end => size.width - textPainter.width,
      _ => 0.0,
    };
    final y = (size.height - textPainter.height) / 2;
    textPainter.paint(canvas, Offset(x, y));
  }

  @override
  bool shouldRepaint(_MiniLabelPainter oldDelegate) {
    return text != oldDelegate.text ||
        fontSize != oldDelegate.fontSize ||
        color != oldDelegate.color ||
        fontWeight != oldDelegate.fontWeight ||
        textAlign != oldDelegate.textAlign;
  }
}
