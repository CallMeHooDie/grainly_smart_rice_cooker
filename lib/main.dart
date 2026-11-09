import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:grainly/app.dart';
import 'package:grainly/features/settings/data/in_memory_language_repository.dart';
import 'package:grainly/features/settings/data/shared_prefs_language_repository.dart';
import 'package:grainly/features/settings/domain/repositories/language_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );

  LanguageRepository languageRepository;
  try {
    final prefs = await SharedPreferences.getInstance();
    languageRepository = SharedPrefsLanguageRepository(prefs);
  } catch (_) {
    languageRepository = InMemoryLanguageRepository();
  }

  runApp(GrainlyApp(languageRepository: languageRepository));
}
