import 'package:flutter/widgets.dart';

@immutable
class AppSpaces {
  const AppSpaces();

  final double xxs = 2;
  final double xs = 4;
  final double sm = 8;
  final double md = 12;
  final double lg = 16;
  final double xl = 24;
  final double xxl = 32;
  final double xxxl = 48;
}

extension AppSpacesContext on BuildContext {
  AppSpaces get sp => const AppSpaces();
}

extension SpacingNumX on num {
  SizedBox get h => SizedBox(height: toDouble());
  SizedBox get w => SizedBox(width: toDouble());
}
