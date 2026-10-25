import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grainly/core/constants/app_strings.dart';
import 'package:grainly/core/theme/app_spaces.dart';
import 'package:grainly/core/theme/theme_extensions.dart';
import 'package:grainly/core/utils/formatters.dart';
import 'package:grainly/core/widgets/surface_card.dart';
import 'package:grainly/features/cooker/domain/entities/program_catalog.dart';
import 'package:grainly/features/cooker/presentation/utils/cooker_presentation_x.dart';
import 'package:grainly/features/history/domain/entities/cook_entry.dart';
import 'package:grainly/features/history/presentation/cubit/history_cubit.dart';

class RecentActivitySliver extends StatelessWidget {
  const RecentActivitySliver({super.key});

  static const int _maxItems = 8;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HistoryCubit, List<CookEntry>>(
      builder: (context, entries) {
        if (entries.isEmpty) {
          return const SliverToBoxAdapter(child: _EmptyState());
        }

        final shown = entries.take(_maxItems).toList();
        final now = DateTime.now();

        return SliverList.builder(
          itemCount: shown.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: EdgeInsets.only(bottom: context.sp.md),
              child: _HistoryTile(entry: shown[index], now: now),
            );
          },
        );
      },
    );
  }
}

class _HistoryTile extends StatelessWidget {
  const _HistoryTile({required this.entry, required this.now});

  final CookEntry entry;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colors;
    final text = context.text;
    final program = ProgramCatalog.byType(entry.type);

    return SurfaceCard(
      padding: EdgeInsets.all(context.sp.md),
      radius: 22,
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: scheme.surfaceContainerLowest,
            ),
            child: Icon(entry.type.icon, size: 22, color: scheme.secondary),
          ),
          context.sp.md.w,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(program.name, style: text.titleSmall),
                Text(
                  '${Formatters.dayLabel(entry.startedAt, now)}, '
                  '${Formatters.time(entry.startedAt)}',
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${entry.minutes} ${AppStrings.minutesUnit}',
                style: text.titleSmall,
              ),
              Text(
                '${entry.energyKwh.toStringAsFixed(2)} kWh',
                style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    final scheme = context.colors;
    final text = context.text;

    return SurfaceCard(
      padding: EdgeInsets.all(context.sp.xl),
      child: Column(
        children: [
          Icon(Icons.rice_bowl_rounded, size: 40, color: scheme.outline),
          context.sp.md.h,
          Text(AppStrings.noCooksYet, style: text.titleMedium),
          context.sp.xs.h,
          Text(
            AppStrings.noCooksHint,
            textAlign: TextAlign.center,
            style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
