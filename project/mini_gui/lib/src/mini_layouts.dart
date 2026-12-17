import 'package:flutter/widgets.dart';

/// Alignment of children across the non-stacking axis.
enum MiniCrossAlignment { start, center, end }

/// Positions children from top to bottom using a custom layout delegate.
class MiniVStack extends StatelessWidget {
  final double width;
  final double height;
  final double spacing;
  final MiniCrossAlignment alignment;
  final List<Widget> children;

  const MiniVStack({
    super.key,
    required this.width,
    required this.height,
    required this.children,
    this.spacing = 0,
    this.alignment = MiniCrossAlignment.center,
  }) : assert(width >= 0),
       assert(height >= 0),
       assert(spacing >= 0);

  @override
  Widget build(BuildContext context) {
    return CustomMultiChildLayout(
      delegate: _VStackDelegate(
        width: width,
        height: height,
        spacing: spacing,
        alignment: alignment,
        childCount: children.length,
      ),
      children: [
        for (var index = 0; index < children.length; index++)
          LayoutId(id: index, child: children[index]),
      ],
    );
  }
}

class _VStackDelegate extends MultiChildLayoutDelegate {
  final double width;
  final double height;
  final double spacing;
  final MiniCrossAlignment alignment;
  final int childCount;

  _VStackDelegate({
    required this.width,
    required this.height,
    required this.spacing,
    required this.alignment,
    required this.childCount,
  });

  @override
  Size getSize(BoxConstraints constraints) {
    return constraints.constrain(Size(width, height));
  }

  @override
  void performLayout(Size size) {
    var top = 0.0;

    for (var index = 0; index < childCount; index++) {
      final childSize = layoutChild(
        index,
        BoxConstraints(
          maxWidth: size.width,
          maxHeight: (size.height - top).clamp(0, double.infinity),
        ),
      );
      final left = switch (alignment) {
        MiniCrossAlignment.start => 0.0,
        MiniCrossAlignment.center => (size.width - childSize.width) / 2,
        MiniCrossAlignment.end => size.width - childSize.width,
      };

      positionChild(index, Offset(left, top));
      top += childSize.height;
      if (index < childCount - 1) {
        top += spacing;
      }
    }
  }

  @override
  bool shouldRelayout(_VStackDelegate oldDelegate) {
    return width != oldDelegate.width ||
        height != oldDelegate.height ||
        spacing != oldDelegate.spacing ||
        alignment != oldDelegate.alignment ||
        childCount != oldDelegate.childCount;
  }
}

/// Positions children from left to right using a custom layout delegate.
class MiniHStack extends StatelessWidget {
  final double width;
  final double height;
  final double spacing;
  final MiniCrossAlignment alignment;
  final List<Widget> children;

  const MiniHStack({
    super.key,
    required this.width,
    required this.height,
    required this.children,
    this.spacing = 0,
    this.alignment = MiniCrossAlignment.center,
  }) : assert(width >= 0),
       assert(height >= 0),
       assert(spacing >= 0);

  @override
  Widget build(BuildContext context) {
    return CustomMultiChildLayout(
      delegate: _HStackDelegate(
        width: width,
        height: height,
        spacing: spacing,
        alignment: alignment,
        childCount: children.length,
      ),
      children: [
        for (var index = 0; index < children.length; index++)
          LayoutId(id: index, child: children[index]),
      ],
    );
  }
}

class _HStackDelegate extends MultiChildLayoutDelegate {
  final double width;
  final double height;
  final double spacing;
  final MiniCrossAlignment alignment;
  final int childCount;

  _HStackDelegate({
    required this.width,
    required this.height,
    required this.spacing,
    required this.alignment,
    required this.childCount,
  });

  @override
  Size getSize(BoxConstraints constraints) {
    return constraints.constrain(Size(width, height));
  }

  @override
  void performLayout(Size size) {
    var left = 0.0;

    for (var index = 0; index < childCount; index++) {
      final childSize = layoutChild(
        index,
        BoxConstraints(
          maxWidth: (size.width - left).clamp(0, double.infinity),
          maxHeight: size.height,
        ),
      );
      final top = switch (alignment) {
        MiniCrossAlignment.start => 0.0,
        MiniCrossAlignment.center => (size.height - childSize.height) / 2,
        MiniCrossAlignment.end => size.height - childSize.height,
      };

      positionChild(index, Offset(left, top));
      left += childSize.width;
      if (index < childCount - 1) {
        left += spacing;
      }
    }
  }

  @override
  bool shouldRelayout(_HStackDelegate oldDelegate) {
    return width != oldDelegate.width ||
        height != oldDelegate.height ||
        spacing != oldDelegate.spacing ||
        alignment != oldDelegate.alignment ||
        childCount != oldDelegate.childCount;
  }
}
