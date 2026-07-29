import 'package:flutter/material.dart';

/// Extensions on [Widget] for common wrapping patterns.
extension WidgetExtensions on Widget {
  /// Wrap with Padding
  Widget padAll(double value) =>
      Padding(padding: EdgeInsets.all(value), child: this);

  Widget padHorizontal(double value) => Padding(
        padding: EdgeInsets.symmetric(horizontal: value),
        child: this,
      );

  Widget padVertical(double value) => Padding(
        padding: EdgeInsets.symmetric(vertical: value),
        child: this,
      );

  /// Wrap with SizedBox for fixed dimensions
  Widget sized({double? width, double? height}) =>
      SizedBox(width: width, height: height, child: this);

  /// Wrap with Center
  Widget get centered => Center(child: this);

  /// Wrap with Expanded
  Widget expanded({int flex = 1}) =>
      Expanded(flex: flex, child: this);

  /// Wrap with Opacity
  Widget opacity(double value) =>
      Opacity(opacity: value, child: this);

  /// Wrap with GestureDetector for tap
  Widget onTap(VoidCallback? onTap) =>
      GestureDetector(onTap: onTap, child: this);
}
