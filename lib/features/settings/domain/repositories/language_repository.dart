import 'package:grainly/core/l10n/app_language.dart';

abstract interface class LanguageRepository {
  AppLanguage? load();

  Future<void> save(AppLanguage language);
}
