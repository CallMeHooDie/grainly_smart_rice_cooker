import 'package:flutter/material.dart';

abstract final class AppColors {
  static const Color primary = Color(0xFF4F9CF9);
  static const Color onPrimary = Color(0xFF0E1230);
  static const Color secondary = Color(0xFF8EE7F8);
  static const Color onSecondary = Color(0xFF062029);
  static const Color tertiary = Color(0xFFF0A9C4);
  static const Color onTertiary = Color(0xFF2E0F1B);
  static const Color error = Color(0xFFFF7A8A);
  static const Color onError = Color(0xFF3A0610);

  static const Color surface = Color(0xFF15162E);
  static const Color onSurface = Color(0xFFF4F5FF);
  static const Color onSurfaceVariant = Color(0xFF9A9BBA);
  static const Color outline = Color(0xFF55557A);
  static const Color outlineVariant = Color(0xFF33345A);
  static const Color inversePrimary = Color(0xFF2F6BC4);

  static const Color surfaceContainerLowest = Color(0xFF0E0F24);
  static const Color surfaceContainerLow = Color(0xFF1D1F42);
  static const Color surfaceContainer = Color(0xFF25264A);
  static const Color surfaceContainerHigh = Color(0xFF2C2B48);
  static const Color surfaceContainerHighest = Color(0xFF38375A);

  static const ColorScheme scheme = ColorScheme(
    brightness: Brightness.dark,
    primary: primary,
    onPrimary: onPrimary,
    secondary: secondary,
    onSecondary: onSecondary,
    tertiary: tertiary,
    onTertiary: onTertiary,
    error: error,
    onError: onError,
    surface: surface,
    onSurface: onSurface,
    onSurfaceVariant: onSurfaceVariant,
    outline: outline,
    outlineVariant: outlineVariant,
    inversePrimary: inversePrimary,
    surfaceContainerLowest: surfaceContainerLowest,
    surfaceContainerLow: surfaceContainerLow,
    surfaceContainer: surfaceContainer,
    surfaceContainerHigh: surfaceContainerHigh,
    surfaceContainerHighest: surfaceContainerHighest,
  );
}
