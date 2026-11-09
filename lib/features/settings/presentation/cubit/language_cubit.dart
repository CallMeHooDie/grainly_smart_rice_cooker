import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grainly/core/l10n/app_language.dart';
import 'package:grainly/features/settings/domain/repositories/language_repository.dart';

class LanguageCubit extends Cubit<AppLanguage> {
  LanguageCubit({
    required LanguageRepository repository,
    required AppLanguage initial,
  })  : _repository = repository,
        super(initial);

  final LanguageRepository _repository;

  Future<void> select(AppLanguage language) async {
    if (language == state) return;
    emit(language);
    await _repository.save(language);
  }
}
