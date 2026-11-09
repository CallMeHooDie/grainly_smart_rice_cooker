import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grainly/core/l10n/l10n_extensions.dart';
import 'package:grainly/core/theme/app_spaces.dart';
import 'package:grainly/core/theme/theme_extensions.dart';
import 'package:grainly/core/widgets/toggle_row.dart';
import 'package:grainly/features/cooker/presentation/cubit/cooker_cubit.dart';
import 'package:grainly/features/cooker/presentation/cubit/cooker_state.dart';

class CookerOptionsSheet extends StatelessWidget {
  const CookerOptionsSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      builder: (context) => const CookerOptionsSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = context.text;
    final scheme = context.colors;

    return SafeArea(
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(
          context.sp.lg,
          0,
          context.sp.lg,
          context.sp.lg,
        ),
        child: BlocBuilder<CookerCubit, CookerState>(
          builder: (context, state) {
            final cubit = context.read<CookerCubit>();
            final locked = state.childLock;

            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.s.cookerOptions, style: text.titleLarge),
                if (locked) ...[
                  context.sp.sm.h,
                  Text(
                    context.s.childLockHint,
                    style: text.bodySmall?.copyWith(color: scheme.tertiary),
                  ),
                ],
                context.sp.sm.h,
                Opacity(
                  opacity: locked ? 0.45 : 1,
                  child: IgnorePointer(
                    ignoring: locked,
                    child: Column(
                      children: [
                        ToggleRow(
                          icon: Icons.whatshot_rounded,
                          title: context.s.keepWarm,
                          subtitle: context.s.keepWarmInfo,
                          value: state.keepWarm,
                          onChanged: cubit.setKeepWarm,
                        ),
                        ToggleRow(
                          icon: Icons.eco_rounded,
                          title: context.s.ecoMode,
                          subtitle: context.s.ecoInfo,
                          value: state.eco,
                          onChanged: cubit.setEco,
                        ),
                      ],
                    ),
                  ),
                ),
                ToggleRow(
                  icon: locked ? Icons.lock_rounded : Icons.lock_open_rounded,
                  title: context.s.childLock,
                  subtitle: context.s.childLockInfo,
                  value: locked,
                  onChanged: cubit.setChildLock,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
