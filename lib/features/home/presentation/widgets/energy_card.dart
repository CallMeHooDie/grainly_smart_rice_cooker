import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:grainly/core/constants/app_strings.dart';
import 'package:grainly/core/router/app_router.dart';
import 'package:grainly/core/theme/app_gradients.dart';
import 'package:grainly/core/theme/app_spaces.dart';
import 'package:grainly/core/theme/theme_extensions.dart';
import 'package:grainly/core/utils/formatters.dart';
import 'package:grainly/core/widgets/surface_card.dart';
import 'package:grainly/features/history/domain/entities/cook_entry.dart';
import 'package:grainly/features/history/presentation/cubit/history_cubit.dart';

class EnergyCard extends StatelessWidget {
  const EnergyCard({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = context.colors;
    final text = context.text;

    return BlocBuilder<HistoryCubit, List<CookEntry>>(
      builder: (context, entries) {
        final now = DateTime.now();
        final kwh = entries
            .where(
              (entry) =>
                  entry.startedAt.year == now.year &&
                  entry.startedAt.month == now.month,
            )
            .fold<double>(0, (sum, entry) => sum + entry.energyKwh);

        return SurfaceCard(
          padding: EdgeInsets.all(context.sp.md),
          onTap: () => context.go(AppRoutes.stats),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppGradients.accent(scheme),
                ),
                child: Icon(
                  Icons.bolt_rounded,
                  size: 26,
                  color: scheme.onSurface,
                ),
              ),
              context.sp.md.w,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${Formatters.kwh(kwh)} kWh', style: text.titleMedium),
                    Text(
                      AppStrings.energyThisMonth,
                      style: text.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  Icons.arrow_forward_rounded,
                  size: 20,
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
