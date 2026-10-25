import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:grainly/core/constants/app_config.dart';
import 'package:grainly/core/constants/app_strings.dart';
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
          label: AppStrings.kitchen,
          title: AppStrings.riceCooker,
          value: '${snapshot.temperature.round()}°C',
          caption: snapshot.phase.label,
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
          label: AppStrings.labelAuto,
          title: AppStrings.keepWarm,
          value: '${AppConfig.keepWarmTemperature}°C',
          caption: AppStrings.afterCooking,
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
          label: AppStrings.labelEnergy,
          title: AppStrings.ecoMode,
          value: state.eco
              ? '-${(AppConfig.ecoSaving * 100).round()}%'
              : AppStrings.stateOff,
          caption: AppStrings.powerUse,
          active: state.eco,
          onTap: () => runUnlessLocked(context, () => cubit.setEco(!state.eco)),
          onToggle: (on) => runUnlessLocked(context, () => cubit.setEco(on)),
        );

        final lock = DeviceTile(
          icon: state.childLock ? Icons.lock_rounded : Icons.lock_open_rounded,
          label: AppStrings.labelSafety,
          title: AppStrings.childLock,
          value: state.childLock ? AppStrings.stateOn : AppStrings.stateOff,
          caption: state.childLock ? AppStrings.locked : AppStrings.unlocked,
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
