import 'package:flutter/widgets.dart';
import 'package:grainly/core/l10n/app_strings.dart';
import 'package:grainly/core/l10n/app_strings_en.dart';
import 'package:grainly/core/l10n/app_strings_fa.dart';

enum AppLanguage {
  english(
    code: 'en',
    nativeName: 'English',
    alternateName: 'انگلیسی',
    isRtl: false,
    fontFamily: 'Outfit',
    fallbackFontFamily: 'Vazirmatn',
  ),
  persian(
    code: 'fa',
    nativeName: 'فارسی',
    alternateName: 'Persian',
    isRtl: true,
    fontFamily: 'Vazirmatn',
    fallbackFontFamily: 'Outfit',
  );

  const AppLanguage({
    required this.code,
    required this.nativeName,
    required this.alternateName,
    required this.isRtl,
    required this.fontFamily,
    required this.fallbackFontFamily,
  });

  final String code;

  final String nativeName;

  final String alternateName;

  final bool isRtl;

  final String fontFamily;
  final String fallbackFontFamily;

  Locale get locale => Locale(code);

  AppStrings get strings => switch (this) {
        AppLanguage.english => const AppStringsEn(),
        AppLanguage.persian => const AppStringsFa(),
      };

  static AppLanguage fromCode(String? code) {
    for (final language in values) {
      if (language.code == code) return language;
    }
    return AppLanguage.english;
  }
}
