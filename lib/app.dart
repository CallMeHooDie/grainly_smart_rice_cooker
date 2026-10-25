import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:grainly/core/constants/app_strings.dart';
import 'package:grainly/core/router/app_router.dart';
import 'package:grainly/core/theme/app_theme.dart';
import 'package:grainly/features/cooker/data/simulated_cooker_device.dart';
import 'package:grainly/features/cooker/domain/repositories/cooker_device.dart';
import 'package:grainly/features/cooker/presentation/cubit/cooker_cubit.dart';
import 'package:grainly/features/cooker/presentation/widgets/cooking_completion_listener.dart';
import 'package:grainly/features/history/data/in_memory_history_repository.dart';
import 'package:grainly/features/history/domain/repositories/history_repository.dart';
import 'package:grainly/features/history/presentation/cubit/history_cubit.dart';
import 'package:grainly/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:grainly/features/stats/presentation/cubit/stats_cubit.dart';

class GrainlyApp extends StatefulWidget {
  const GrainlyApp({super.key});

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
        BlocProvider<HistoryCubit>(create: (_) => HistoryCubit(_history)),
        BlocProvider<CookerCubit>(
          create: (_) => CookerCubit(device: _device, history: _history),
        ),
        BlocProvider<SettingsCubit>(create: (_) => SettingsCubit()),
        BlocProvider<StatsCubit>(create: (_) => StatsCubit()),
      ],
      child: MaterialApp.router(
        title: AppStrings.appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark(),
        themeMode: ThemeMode.dark,
        routerConfig: _router,
        builder: (context, child) {
          return CookingCompletionListener(
            child: child ?? const SizedBox.shrink(),
          );
        },
      ),
    );
  }
}
