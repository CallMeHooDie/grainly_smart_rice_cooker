import 'package:flutter/widgets.dart';
import 'package:grainly/core/l10n/app_strings.dart';

extension L10nContextX on BuildContext {
  AppStrings get s => Localizations.of<AppStrings>(this, AppStrings)!;
  bool get isRtl => Directionality.of(this) == TextDirection.rtl;
  double tracking(double value) => isRtl ? 0 : value;
}
