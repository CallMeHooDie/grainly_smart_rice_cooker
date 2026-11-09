import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grainly/core/l10n/l10n_extensions.dart';
import 'package:grainly/core/theme/app_spaces.dart';
import 'package:grainly/core/theme/theme_extensions.dart';
import 'package:grainly/core/widgets/surface_card.dart';
import 'package:grainly/features/history/domain/entities/cook_entry.dart';
import 'package:grainly/features/history/presentation/cubit/history_cubit.dart';
import 'package:grainly/features/stats/domain/activity_stats.dart';
import 'package:grainly/features/stats/presentation/cubit/stats_cubit.dart';
import 'package:grainly/features/stats/presentation/widgets/activity_bar_chart.dart';
import 'package:grainly/features/stats/presentation/widgets/summary_card.dart';

class StatsOverview extends StatelessWidget {
  const StatsOverview({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = context.colors;
    final text = context.text;

    return BlocBuilder<StatsCubit, StatsPeriod>(
      builder: (context, period) {
        return BlocBuilder<HistoryCubit, List<CookEntry>>(
          builder: (context, entries) {
            final stats = ActivityStats.from(entries, period, DateTime.now());

            return Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: SummaryCard(
                        icon: Icons.rice_bowl_rounded,
                        value: context.s.integer(stats.meals),
                        label: context.s.statMeals,
                        highlighted: true,
                      ),
                    ),
                    context.sp.md.w,
                    Expanded(
                      child: SummaryCard(
                        icon: Icons.bolt_rounded,
                        value: context.s.decimal(stats.energyKwh),
                        label: context.s.statEnergy,
                      ),
                    ),
                    context.sp.md.w,
                    Expanded(
                      child: SummaryCard(
                        icon: Icons.timer_outlined,
                        value: context.s.integer(stats.averageMinutes),
                        label: context.s.statAverage,
                      ),
                    ),
                  ],
                ),
                context.sp.lg.h,
                SurfaceCard(
                  padding: EdgeInsets.all(context.sp.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(context.s.mealsCooked, style: text.titleMedium),
                      Text(
                        period == StatsPeriod.week
                            ? context.s.last7Days
                            : context.s.last4Weeks,
                        style: text.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                      context.sp.lg.h,
                      ActivityBarChart(buckets: stats.buckets),
                    ],
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
