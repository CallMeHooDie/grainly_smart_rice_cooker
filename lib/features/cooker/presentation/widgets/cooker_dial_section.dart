import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grainly/core/constants/app_config.dart';
import 'package:grainly/core/constants/app_strings.dart';
import 'package:grainly/core/theme/app_spaces.dart';
import 'package:grainly/core/theme/theme_extensions.dart';
import 'package:grainly/core/utils/formatters.dart';
import 'package:grainly/core/widgets/gradient_arc_dial.dart';
import 'package:grainly/features/cooker/presentation/cubit/cooker_cubit.dart';
import 'package:grainly/features/cooker/presentation/cubit/cooker_state.dart';
import 'package:grainly/features/cooker/presentation/utils/cooker_presentation_x.dart';

class CookerDialSection extends StatelessWidget {
  const CookerDialSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CookerCubit, CookerState>(
      builder: (context, state) {
        final snapshot = state.snapshot;
        final editable = !snapshot.isCooking && !state.childLock;

        final double ratio;
        if (snapshot.isCooking) {
          ratio = snapshot.progress;
        } else if (snapshot.isKeepingWarm) {
          ratio = 1;
        } else {
          ratio = state.minutesRatio;
        }

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: context.sp.lg),
          child: GradientArcDial(
            ratio: ratio,
            pulsing: !snapshot.isIdle,
            onChanged: editable
                ? (value) =>
                    context.read<CookerCubit>().setMinutesFromRatio(value)
                : null,
            startLabel: snapshot.isCooking
                ? AppStrings.dialStart
                : '${AppConfig.minCookMinutes} ${AppStrings.minutesUnit}',
            endLabel: snapshot.isCooking
                ? AppStrings.dialDone
                : '${AppConfig.maxCookMinutes} ${AppStrings.minutesUnit}',
            child: _DialCenter(state: state),
          ),
        );
      },
    );
  }
}

class _DialCenter extends StatelessWidget {
  const _DialCenter({required this.state});

  final CookerState state;

  @override
  Widget build(BuildContext context) {
    final text = context.text;
    final scheme = context.colors;
    final snapshot = state.snapshot;

    var value = '${state.minutes}';
    String? unit = AppStrings.minutesUnit;
    var caption = AppStrings.cookTime;
    var fontSize = 64.0;

    if (snapshot.isCooking) {
      value = Formatters.mmss(snapshot.remaining);
      unit = null;
      caption = snapshot.phase.label;
      fontSize = 46;
    } else if (snapshot.isKeepingWarm) {
      value = '${snapshot.temperature.round()}';
      unit = '°C';
      caption = snapshot.phase.label;
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: text.displayLarge?.copyWith(
                fontSize: fontSize,
                height: 1.05,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
            if (unit != null)
              Padding(
                padding: const EdgeInsets.only(top: 10, left: 2),
                child: Text(unit, style: text.titleMedium),
              ),
          ],
        ),
        context.sp.xs.h,
        Text(
          caption,
          style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
        ),
        if (state.childLock)
          Padding(
            padding: EdgeInsets.only(top: context.sp.sm),
            child: Icon(
              Icons.lock_rounded,
              size: 16,
              color: scheme.onSurfaceVariant,
            ),
          ),
      ],
    );
  }
}
