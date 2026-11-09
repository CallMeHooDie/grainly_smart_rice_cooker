import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:grainly/core/l10n/app_language.dart';
import 'package:grainly/core/l10n/app_strings.dart';

class AppStringsDelegate extends LocalizationsDelegate<AppStrings> {
  const AppStringsDelegate();

  @override
  bool isSupported(Locale locale) {
    return AppLanguage.values.any(
      (language) => language.code == locale.languageCode,
    );
  }

  @override
  Future<AppStrings> load(Locale locale) {
    final language = AppLanguage.fromCode(locale.languageCode);
    return SynchronousFuture<AppStrings>(language.strings);
  }

  @override
  bool shouldReload(AppStringsDelegate old) => false;
}
