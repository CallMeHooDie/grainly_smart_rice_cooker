import 'package:flutter/material.dart';

abstract final class AppGradients {
  static LinearGradient accent(ColorScheme scheme) => LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [scheme.primary, scheme.secondary],
      );

  static LinearGradient card(ColorScheme scheme) => LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [scheme.surfaceContainerHighest, scheme.surfaceContainerHigh],
      );

  static LinearGradient flat(Color color) => LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [color, color],
      );

  static LinearGradient background(ColorScheme scheme) => LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          scheme.surfaceContainerLow,
          scheme.surface,
          scheme.surfaceContainerLowest,
        ],
        stops: const [0, 0.45, 1],
      );
}
