import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppTheme {
  static const String fontFamily = 'Outfit';

  static ThemeData dark() {
    const scheme = AppColors.scheme;
    final base = ThemeData(
      brightness: Brightness.dark,
      colorScheme: scheme,
      fontFamily: fontFamily,
    );

    return base.copyWith(
      scaffoldBackgroundColor: scheme.surface,
      textTheme: _textTheme(base.textTheme),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: scheme.surfaceContainerHighest,
        contentTextStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: scheme.onSurface,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: scheme.surfaceContainerLow,
        showDragHandle: true,
        dragHandleColor: scheme.outline,
        clipBehavior: Clip.antiAlias,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          minimumSize: const Size(0, 48),
          shape: const StadiumBorder(),
          textStyle: const TextStyle(
            fontFamily: fontFamily,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: scheme.secondary,
          textStyle: const TextStyle(
            fontFamily: fontFamily,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant,
        thickness: 1,
        space: 1,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: scheme.primary,
        linearTrackColor: scheme.surfaceContainerHighest,
      ),
    );
  }

  static TextTheme _textTheme(TextTheme t) {
    TextStyle? weight(TextStyle? style, FontWeight w) =>
        style?.copyWith(fontWeight: w);

    return t.copyWith(
      displayLarge: weight(t.displayLarge, FontWeight.w600),
      displayMedium: weight(t.displayMedium, FontWeight.w600),
      displaySmall: weight(t.displaySmall, FontWeight.w600),
      headlineLarge: weight(t.headlineLarge, FontWeight.w600),
      headlineMedium: weight(t.headlineMedium, FontWeight.w600),
      headlineSmall: weight(t.headlineSmall, FontWeight.w600),
      titleLarge: weight(t.titleLarge, FontWeight.w600),
      titleMedium: weight(t.titleMedium, FontWeight.w500),
      titleSmall: weight(t.titleSmall, FontWeight.w500),
      bodyLarge: weight(t.bodyLarge, FontWeight.w400),
      bodyMedium: weight(t.bodyMedium, FontWeight.w400),
      bodySmall: weight(t.bodySmall, FontWeight.w400),
      labelLarge: weight(t.labelLarge, FontWeight.w500),
      labelMedium: weight(t.labelMedium, FontWeight.w500),
      labelSmall: weight(t.labelSmall, FontWeight.w500),
    );
  }
}
