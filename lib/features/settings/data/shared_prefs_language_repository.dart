import 'package:grainly/core/l10n/app_language.dart';
import 'package:grainly/features/settings/domain/repositories/language_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsLanguageRepository implements LanguageRepository {
  SharedPrefsLanguageRepository(this._prefs);

  static const String _key = 'app_language';

  final SharedPreferences _prefs;

  @override
  AppLanguage? load() {
    final code = _prefs.getString(_key);
    return code == null ? null : AppLanguage.fromCode(code);
  }

  @override
  Future<void> save(AppLanguage language) async {
    await _prefs.setString(_key, language.code);
  }
}
