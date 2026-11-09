import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grainly/core/l10n/l10n_extensions.dart';
import 'package:grainly/core/theme/app_spaces.dart';
import 'package:grainly/core/theme/theme_extensions.dart';
import 'package:grainly/core/widgets/surface_card.dart';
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
                Text(context.s.programName(entry.type), style: text.titleSmall),
                Text(
                  context.s.dayAndTime(entry.startedAt, now),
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
              Text(context.s.minutes(entry.minutes), style: text.titleSmall),
              Text(
                context.s.kwh(entry.energyKwh, fractionDigits: 2),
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
          Text(context.s.noCooksYet, style: text.titleMedium),
          context.sp.xs.h,
          Text(
            context.s.noCooksHint,
            textAlign: TextAlign.center,
            style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
