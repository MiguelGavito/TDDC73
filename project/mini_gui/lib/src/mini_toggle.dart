import 'package:flutter/widgets.dart';

/// A controlled on/off switch drawn with canvas primitives.
class MiniToggle extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  final double width;
  final double height;
  final bool enabled;

  const MiniToggle({
    super.key,
    required this.value,
    required this.onChanged,
    this.width = 84,
    this.height = 48,
    this.enabled = true,
  }) : assert(width > 0),
       assert(height > 0);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: enabled ? () => onChanged(!value) : null,
      child: CustomPaint(
        size: Size(width, height),
        painter: _MiniTogglePainter(value: value, enabled: enabled),
      ),
    );
  }
}

class _MiniTogglePainter extends CustomPainter {
  final bool value;
  final bool enabled;

  const _MiniTogglePainter({required this.value, required this.enabled});

  @override
  void paint(Canvas canvas, Size size) {
    final trackHeight = size.height * 0.62;
    final trackWidth = size.width * 0.82;
    final trackRect = Rect.fromCenter(
      center: Offset(size.width / 2, size.height / 2),
      width: trackWidth,
      height: trackHeight,
    );
    final trackColor = !enabled
        ? const Color(0xFFBDBDBD)
        : value
        ? const Color(0xFF4777E6)
        : const Color(0xFF777777);

    canvas.drawRRect(
      RRect.fromRectAndRadius(trackRect, Radius.circular(trackHeight / 2)),
      Paint()..color = trackColor,
    );

    final thumbRadius = trackHeight * 0.38;
    final thumbCenterX = value
        ? trackRect.right - thumbRadius * 1.15
        : trackRect.left + thumbRadius * 1.15;
    canvas.drawCircle(
      Offset(thumbCenterX, size.height / 2),
      thumbRadius,
      Paint()..color = const Color(0xFFFFFFFF),
    );

    final label = value ? 'ON' : 'OFF';
    final textPainter = TextPainter(
      text: TextSpan(
        text: label,
        style: const TextStyle(
          color: Color(0xFFFFFFFF),
          fontSize: 10,
          fontWeight: FontWeight.w700,
        ),
      ),
      textDirection: TextDirection.ltr,
      maxLines: 1,
    )..layout(maxWidth: trackWidth / 2);

    final labelX = value
        ? trackRect.left + 4
        : trackRect.right - textPainter.width - 4;
    textPainter.paint(
      canvas,
      Offset(labelX, size.height / 2 - textPainter.height / 2),
    );
  }

  @override
  bool shouldRepaint(_MiniTogglePainter oldDelegate) {
    return value != oldDelegate.value || enabled != oldDelegate.enabled;
  }
}
