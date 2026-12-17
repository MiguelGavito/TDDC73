import 'package:flutter/widgets.dart';
import 'package:mini_gui/mini_gui.dart';

void main() {
  runApp(const MiniGuiExample());
}

class MiniGuiExample extends StatefulWidget {
  const MiniGuiExample({super.key});

  @override
  State<MiniGuiExample> createState() => _MiniGuiExampleState();
}

class _MiniGuiExampleState extends State<MiniGuiExample> {
  bool _enabled = false;
  int _pressCount = 0;

  @override
  Widget build(BuildContext context) {
    return MiniVStack(
      width: 360,
      height: 640,
      spacing: 18,
      alignment: MiniCrossAlignment.start,
      children: [
        const MiniLabel(
          text: 'Mini GUI Library',
          width: 320,
          height: 42,
          fontSize: 26,
          fontWeight: FontWeight.w700,
        ),
        const MiniLabel(
          text: 'Canvas controls and custom layouts',
          width: 320,
          height: 30,
          fontSize: 15,
          color: Color(0xFF5F6368),
        ),
        MiniButton(
          key: const ValueKey('count-button'),
          label: 'Pressed $_pressCount times',
          width: 260,
          onPressed: () => setState(() => _pressCount++),
        ),
        MiniHStack(
          width: 320,
          height: 64,
          spacing: 12,
          alignment: MiniCrossAlignment.center,
          children: [
            MiniButton(
              key: const ValueKey('hstack-button'),
              label: 'HStack button',
              width: 190,
              height: 54,
              onPressed: () => setState(() => _pressCount++),
            ),
            MiniToggle(
              key: const ValueKey('hstack-toggle'),
              value: _enabled,
              onChanged: (value) => setState(() => _enabled = value),
            ),
          ],
        ),
        MiniLabel(
          text: 'Toggle is ${_enabled ? 'ON' : 'OFF'}',
          width: 320,
          height: 32,
          fontSize: 17,
          fontWeight: FontWeight.w600,
        ),
        MiniToggle(
          key: const ValueKey('vstack-toggle'),
          value: _enabled,
          onChanged: (value) => setState(() => _enabled = value),
        ),
        const MiniLabel(
          text: 'The layouts position these custom-painted controls.',
          width: 320,
          height: 56,
          fontSize: 14,
          color: Color(0xFF5F6368),
        ),
      ],
    );
  }
}
