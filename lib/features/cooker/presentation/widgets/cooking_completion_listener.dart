import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grainly/core/router/navigator_keys.dart';
import 'package:grainly/features/cooker/presentation/cubit/cooker_cubit.dart';
import 'package:grainly/features/cooker/presentation/cubit/cooker_state.dart';
import 'package:grainly/features/cooker/presentation/widgets/cooking_done_dialog.dart';
import 'package:grainly/features/settings/presentation/cubit/settings_cubit.dart';

class CookingCompletionListener extends StatelessWidget {
  const CookingCompletionListener({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocListener<CookerCubit, CookerState>(
      listenWhen: (previous, current) =>
          previous.completionToken != current.completionToken,
      listener: (context, state) {
        final settings = context.read<SettingsCubit>().state;

        if (settings.sounds) SystemSound.play(SystemSoundType.alert);
        HapticFeedback.heavyImpact();

        final entry = state.lastEntry;
        final navigatorContext = rootNavigatorKey.currentContext;
        if (!settings.notifications ||
            entry == null ||
            navigatorContext == null) {
          return;
        }

        showDialog<void>(
          context: navigatorContext,
          builder: (context) =>
              CookingDoneDialog(entry: entry, keepWarm: state.keepWarm),
        );
      },
      child: child,
    );
  }
}
