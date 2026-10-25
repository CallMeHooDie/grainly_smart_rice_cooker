import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grainly/core/constants/app_strings.dart';
import 'package:grainly/core/theme/app_gradients.dart';
import 'package:grainly/core/theme/theme_extensions.dart';
import 'package:grainly/features/stats/domain/activity_stats.dart';
import 'package:grainly/features/stats/presentation/cubit/stats_cubit.dart';

class PeriodSwitch extends StatelessWidget {
  const PeriodSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = context.colors;

    return BlocBuilder<StatsCubit, StatsPeriod>(
      builder: (context, period) {
        return Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: scheme.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              Expanded(
                child: _Segment(
                  label: AppStrings.week,
                  selected: period == StatsPeriod.week,
                  onTap: () =>
                      context.read<StatsCubit>().select(StatsPeriod.week),
                ),
              ),
              Expanded(
                child: _Segment(
                  label: AppStrings.month,
                  selected: period == StatsPeriod.month,
                  onTap: () =>
                      context.read<StatsCubit>().select(StatsPeriod.month),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Segment extends StatelessWidget {
  const _Segment({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colors;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          gradient: selected
              ? AppGradients.accent(scheme)
              : AppGradients.flat(scheme.surfaceContainerHigh),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          label,
          style: context.text.labelLarge?.copyWith(
            color: selected ? scheme.onPrimary : scheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
