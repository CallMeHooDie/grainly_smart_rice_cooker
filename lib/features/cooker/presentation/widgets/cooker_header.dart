import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:grainly/core/l10n/l10n_extensions.dart';
import 'package:grainly/core/theme/app_spaces.dart';
import 'package:grainly/core/theme/theme_extensions.dart';
import 'package:grainly/core/widgets/circle_icon_button.dart';
import 'package:grainly/features/cooker/domain/entities/cooker_snapshot.dart';
import 'package:grainly/features/cooker/presentation/cubit/cooker_cubit.dart';
import 'package:grainly/features/cooker/presentation/cubit/cooker_state.dart';
import 'package:grainly/features/cooker/presentation/utils/cooker_presentation_x.dart';
import 'package:grainly/features/cooker/presentation/widgets/cooker_options_sheet.dart';

class CookerHeader extends StatelessWidget {
  const CookerHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final text = context.text;
    final scheme = context.colors;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: context.sp.lg,
        vertical: context.sp.md,
      ),
      child: Row(
        children: [
          CircleIconButton(
            icon: Icons.arrow_back_ios_new_rounded,
            tooltip: context.s.back,
            onTap: () => context.pop(),
          ),
          Expanded(
            child: Column(
              children: [
                Text(context.s.riceCooker, style: text.titleLarge),
                context.sp.xxs.h,
                BlocBuilder<CookerCubit, CookerState>(
                  buildWhen: (previous, current) =>
                      previous.snapshot.phase != current.snapshot.phase,
                  builder: (context, state) {
                    final phase = state.snapshot.phase;
                    return Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: phase == CookerPhase.idle
                                ? scheme.outline
                                : scheme.secondary,
                          ),
                        ),
                        context.sp.sm.w,
                        Text(
                          phase.label(context.s),
                          style: text.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
          CircleIconButton(
            icon: Icons.tune_rounded,
            tooltip: context.s.cookerOptions,
            onTap: () => CookerOptionsSheet.show(context),
          ),
        ],
      ),
    );
  }
}
