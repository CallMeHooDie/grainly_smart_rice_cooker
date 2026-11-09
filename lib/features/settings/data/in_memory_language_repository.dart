import 'package:grainly/core/l10n/app_language.dart';
import 'package:grainly/features/settings/domain/repositories/language_repository.dart';

class InMemoryLanguageRepository implements LanguageRepository {
  AppLanguage? _language;

  @override
  AppLanguage? load() => _language;

  @override
  Future<void> save(AppLanguage language) async {
    _language = language;
  }
}
