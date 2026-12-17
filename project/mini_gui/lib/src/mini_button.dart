import 'package:flutter/widgets.dart';

/// A button whose shape and label are drawn on a canvas.
class MiniButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;
  final double width;
  final double height;
  final Color backgroundColor;
  final Color foregroundColor;
  final bool enabled;

  const MiniButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.width = 180,
    this.height = 56,
    this.backgroundColor = const Color(0xFF3157C8),
    this.foregroundColor = const Color(0xFFFFFFFF),
    this.enabled = true,
  }) : assert(width > 0),
       assert(height > 0);

  @override
  State<MiniButton> createState() => _MiniButtonState();
}

class _MiniButtonState extends State<MiniButton> {
  bool _pressed = false;

  void _setPressed(bool pressed) {
    if (_pressed != pressed) {
      setState(() => _pressed = pressed);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: widget.enabled ? (_) => _setPressed(true) : null,
      onTapUp: widget.enabled ? (_) => _setPressed(false) : null,
      onTapCancel: widget.enabled ? () => _setPressed(false) : null,
      onTap: widget.enabled ? widget.onPressed : null,
      child: CustomPaint(
        size: Size(widget.width, widget.height),
        painter: _MiniButtonPainter(
          label: widget.label,
          backgroundColor: widget.backgroundColor,
          foregroundColor: widget.foregroundColor,
          pressed: _pressed,
          enabled: widget.enabled,
        ),
      ),
    );
  }
}

class _MiniButtonPainter extends CustomPainter {
  final String label;
  final Color backgroundColor;
  final Color foregroundColor;
  final bool pressed;
  final bool enabled;

  const _MiniButtonPainter({
    required this.label,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.pressed,
    required this.enabled,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final radius = Radius.circular(size.height * 0.22);
    final fillColor = !enabled
        ? const Color(0xFF9E9E9E)
        : pressed
        ? Color.lerp(backgroundColor, const Color(0xFF000000), 0.18)!
        : backgroundColor;

    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, radius),
      Paint()..color = fillColor,
    );

    final textPainter = TextPainter(
      text: TextSpan(
        text: label,
        style: TextStyle(
          color: foregroundColor,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.center,
      maxLines: 1,
      ellipsis: '…',
    )..layout(maxWidth: (size.width - 24).clamp(0, double.infinity));

    textPainter.paint(
      canvas,
      Offset(
        (size.width - textPainter.width) / 2,
        (size.height - textPainter.height) / 2,
      ),
    );
  }

  @override
  bool shouldRepaint(_MiniButtonPainter oldDelegate) {
    return label != oldDelegate.label ||
        backgroundColor != oldDelegate.backgroundColor ||
        foregroundColor != oldDelegate.foregroundColor ||
        pressed != oldDelegate.pressed ||
        enabled != oldDelegate.enabled;
  }
}
