import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grainly/core/l10n/l10n_extensions.dart';
import 'package:grainly/core/theme/app_spaces.dart';
import 'package:grainly/features/cooker/presentation/cubit/cooker_cubit.dart';
import 'package:grainly/features/cooker/presentation/cubit/cooker_state.dart';
import 'package:grainly/features/cooker/presentation/widgets/info_pill.dart';

class CookerInfoRow extends StatelessWidget {
  const CookerInfoRow({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CookerCubit, CookerState>(
      builder: (context, state) {
        final snapshot = state.snapshot;

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: context.sp.lg),
          child: Row(
            children: [
              Expanded(
                child: InfoPill(
                  icon: Icons.thermostat_rounded,
                  label: context.s.innerTemp,
                  value: context.s.temperature(snapshot.temperature),
                ),
              ),
              context.sp.md.w,
              Expanded(
                child: InfoPill(
                  icon: Icons.bolt_rounded,
                  label: context.s.power,
                  value: context.s.watts(snapshot.powerWatts),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
