# Mini GUI Library

A small reusable Flutter GUI library built from the low-level primitives
specified for the TDDC73 grade 5 assignment.

## Components

- `MiniButton` draws its rounded background and label with `CustomPaint` and
  `Canvas`. `GestureDetector` handles press, release, cancellation, and taps.
- `MiniToggle` paints its track, thumb, and state label on a canvas and reports
  value changes through `onChanged`.
- `MiniLabel` paints text with `TextPainter` on the canvas.
- `MiniVStack` and `MiniHStack` position children through
  `CustomMultiChildLayout` and a custom `MultiChildLayoutDelegate`.

The library does not use Material buttons, text widgets, progress indicators,
or built-in row/column layouts. The demo uses the custom controls and both
custom layout components.

## Design choices

The controls own their drawing code and receive dimensions and colors through
their public APIs. `MiniToggle` is controlled: its owner supplies `value` and
updates it in response to `onChanged`. The layouts take explicit dimensions,
spacing, and cross-axis alignment so their measurement and placement behavior
is easy to inspect.

## Run the example

```bash
cd example
flutter pub get
flutter run
```

## Run tests and analysis

```bash
flutter analyze
flutter test
```
