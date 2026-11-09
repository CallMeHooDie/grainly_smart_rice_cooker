import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:grainly/core/l10n/app_language.dart';
import 'package:grainly/core/l10n/app_strings_delegate.dart';
import 'package:grainly/core/l10n/l10n_extensions.dart';
import 'package:grainly/core/router/app_router.dart';
import 'package:grainly/core/theme/app_theme.dart';
import 'package:grainly/features/cooker/data/simulated_cooker_device.dart';
import 'package:grainly/features/cooker/domain/repositories/cooker_device.dart';
import 'package:grainly/features/cooker/presentation/cubit/cooker_cubit.dart';
import 'package:grainly/features/cooker/presentation/widgets/cooking_completion_listener.dart';
import 'package:grainly/features/history/data/in_memory_history_repository.dart';
import 'package:grainly/features/history/domain/repositories/history_repository.dart';
import 'package:grainly/features/history/presentation/cubit/history_cubit.dart';
import 'package:grainly/features/settings/domain/repositories/language_repository.dart';
import 'package:grainly/features/settings/presentation/cubit/language_cubit.dart';
import 'package:grainly/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:grainly/features/stats/presentation/cubit/stats_cubit.dart';

class GrainlyApp extends StatefulWidget {
  const GrainlyApp({super.key, required this.languageRepository});

  final LanguageRepository languageRepository;

  @override
  State<GrainlyApp> createState() => _GrainlyAppState();
}

class _GrainlyAppState extends State<GrainlyApp> {
  late final CookerDevice _device;
  late final HistoryRepository _history;
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _device = SimulatedCookerDevice();
    _history = InMemoryHistoryRepository();
    _router = AppRouter.create();
  }

  @override
  void dispose() {
    _router.dispose();
    _device.dispose();
    _history.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<LanguageCubit>(
          create: (_) => LanguageCubit(
            repository: widget.languageRepository,
            initial: widget.languageRepository.load() ?? AppLanguage.english,
          ),
        ),
        BlocProvider<HistoryCubit>(create: (_) => HistoryCubit(_history)),
        BlocProvider<CookerCubit>(
          create: (_) => CookerCubit(device: _device, history: _history),
        ),
        BlocProvider<SettingsCubit>(create: (_) => SettingsCubit()),
        BlocProvider<StatsCubit>(create: (_) => StatsCubit()),
      ],
      child: BlocBuilder<LanguageCubit, AppLanguage>(
        builder: (context, language) {
          return MaterialApp.router(
            onGenerateTitle: (context) => context.s.appName,
            debugShowCheckedModeBanner: false,
            locale: language.locale,
            supportedLocales: [
              for (final item in AppLanguage.values) item.locale,
            ],
            localizationsDelegates: const [
              AppStringsDelegate(),
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            theme: AppTheme.dark(language),
            themeMode: ThemeMode.dark,
            routerConfig: _router,
            builder: (context, child) {
              return CookingCompletionListener(
                child: child ?? const SizedBox.shrink(),
              );
            },
          );
        },
      ),
    );
  }
}
