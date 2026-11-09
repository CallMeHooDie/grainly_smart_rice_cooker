import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grainly/core/l10n/l10n_extensions.dart';
import 'package:grainly/core/theme/app_spaces.dart';
import 'package:grainly/core/theme/theme_extensions.dart';
import 'package:grainly/core/widgets/glow_button.dart';
import 'package:grainly/features/cooker/domain/entities/cooker_snapshot.dart';
import 'package:grainly/features/cooker/presentation/cubit/cooker_cubit.dart';
import 'package:grainly/features/cooker/presentation/cubit/cooker_state.dart';
import 'package:grainly/features/cooker/presentation/utils/child_lock_guard.dart';

class StartStopSection extends StatelessWidget {
  const StartStopSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CookerCubit, CookerState>(
      builder: (context, state) {
        final phase = state.snapshot.phase;
        final running = phase != CookerPhase.idle;

        final hint = switch (phase) {
          CookerPhase.idle => context.s.tapToStart,
          CookerPhase.keepWarm => context.s.tapToTurnOff,
          _ => context.s.tapToStop,
        };

        return Column(
          children: [
            GlowButton(
              size: 76,
              icon: running ? Icons.stop_rounded : Icons.play_arrow_rounded,
              label: running ? context.s.tapToStop : context.s.startCooking,
              onPressed: () => runUnlessLocked(
                context,
                () => context.read<CookerCubit>().toggleRun(),
              ),
            ),
            context.sp.sm.h,
            Text(
              hint,
              style: context.text.bodySmall?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
            ),
          ],
        );
      },
    );
  }
}
