import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grainly/core/constants/app_strings.dart';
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
        padding: EdgeInsets.fromLTRB(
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
                Text(AppStrings.cookerOptions, style: text.titleLarge),
                if (locked) ...[
                  context.sp.sm.h,
                  Text(
                    AppStrings.childLockHint,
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
                          title: AppStrings.keepWarm,
                          subtitle: AppStrings.keepWarmInfo,
                          value: state.keepWarm,
                          onChanged: cubit.setKeepWarm,
                        ),
                        ToggleRow(
                          icon: Icons.eco_rounded,
                          title: AppStrings.ecoMode,
                          subtitle: AppStrings.ecoInfo,
                          value: state.eco,
                          onChanged: cubit.setEco,
                        ),
                      ],
                    ),
                  ),
                ),
                ToggleRow(
                  icon: locked ? Icons.lock_rounded : Icons.lock_open_rounded,
                  title: AppStrings.childLock,
                  subtitle: AppStrings.childLockInfo,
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
