import 'package:flutter/material.dart';

extension ThemeContextX on BuildContext {
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get text => Theme.of(this).textTheme;
}

extension ColorFadeX on Color {
  Color faded(double opacity) {
    final alpha = (opacity * 255).round().clamp(0, 255).toInt();
    return withAlpha(alpha);
  }
}
