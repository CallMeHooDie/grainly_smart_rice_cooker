import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:grainly/core/constants/app_config.dart';
import 'package:grainly/core/l10n/l10n_extensions.dart';
import 'package:grainly/core/router/app_router.dart';
import 'package:grainly/core/theme/app_spaces.dart';
import 'package:grainly/features/cooker/domain/entities/cooker_snapshot.dart';
import 'package:grainly/features/cooker/presentation/cubit/cooker_cubit.dart';
import 'package:grainly/features/cooker/presentation/cubit/cooker_state.dart';
import 'package:grainly/features/cooker/presentation/utils/child_lock_guard.dart';
import 'package:grainly/features/cooker/presentation/utils/cooker_presentation_x.dart';
import 'package:grainly/features/home/presentation/widgets/device_tile.dart';

class QuickControlsGrid extends StatelessWidget {
  const QuickControlsGrid({super.key});

  static const double _tileHeight = 176;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CookerCubit, CookerState>(
      builder: (context, state) {
        final cubit = context.read<CookerCubit>();
        final snapshot = state.snapshot;

        final cooker = DeviceTile(
          icon: Icons.rice_bowl_rounded,
          label: context.s.kitchen,
          title: context.s.riceCooker,
          value: context.s.temperature(snapshot.temperature),
          caption: snapshot.phase.label(context.s),
          active: snapshot.phase != CookerPhase.idle,
          onTap: () => context.push(AppRoutes.cooker),
          onToggle: (on) => runUnlessLocked(context, () {
            if (on) {
              cubit.start();
            } else {
              cubit.stop();
            }
          }),
        );

        final keepWarm = DeviceTile(
          icon: Icons.whatshot_rounded,
          label: context.s.labelAuto,
          title: context.s.keepWarm,
          value: context.s.temperature(AppConfig.keepWarmTemperature),
          caption: context.s.afterCooking,
          active: state.keepWarm,
          onTap: () => runUnlessLocked(
            context,
            () => cubit.setKeepWarm(!state.keepWarm),
          ),
          onToggle: (on) =>
              runUnlessLocked(context, () => cubit.setKeepWarm(on)),
        );

        final eco = DeviceTile(
          icon: Icons.eco_rounded,
          label: context.s.labelEnergy,
          title: context.s.ecoMode,
          value: state.eco ? context.s.ecoSavingValue : context.s.stateOff,
          caption: context.s.ecoCaption,
          active: state.eco,
          onTap: () => runUnlessLocked(context, () => cubit.setEco(!state.eco)),
          onToggle: (on) => runUnlessLocked(context, () => cubit.setEco(on)),
        );

        final lock = DeviceTile(
          icon: state.childLock ? Icons.lock_rounded : Icons.lock_open_rounded,
          label: context.s.labelSafety,
          title: context.s.childLock,
          value: state.childLock ? context.s.stateOn : context.s.stateOff,
          caption: state.childLock ? context.s.locked : context.s.unlocked,
          active: state.childLock,
          onTap: () => cubit.setChildLock(!state.childLock),
          onToggle: cubit.setChildLock,
        );

        Widget row(Widget left, Widget right) {
          return SizedBox(
            height: _tileHeight,
            child: Row(
              children: [
                Expanded(child: left),
                context.sp.md.w,
                Expanded(child: right),
              ],
            ),
          );
        }

        return Column(
          children: [row(cooker, keepWarm), context.sp.md.h, row(eco, lock)],
        );
      },
    );
  }
}
