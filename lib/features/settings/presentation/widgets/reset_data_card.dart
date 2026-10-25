import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grainly/core/constants/app_strings.dart';
import 'package:grainly/core/theme/app_spaces.dart';
import 'package:grainly/core/theme/theme_extensions.dart';
import 'package:grainly/core/widgets/surface_card.dart';
import 'package:grainly/features/history/presentation/cubit/history_cubit.dart';

class ResetDataCard extends StatelessWidget {
  const ResetDataCard({super.key});

  Future<void> _confirmAndReset(BuildContext context) async {
    final history = context.read<HistoryCubit>();
    final messenger = ScaffoldMessenger.of(context);

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(AppStrings.resetConfirmTitle),
        content: const Text(AppStrings.resetConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text(AppStrings.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text(AppStrings.reset),
          ),
        ],
      ),
    );

    if (confirmed != true) return;
    history.reset();
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text(AppStrings.demoReset)));
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colors;
    final text = context.text;

    return SurfaceCard(
      padding: EdgeInsets.all(context.sp.lg),
      onTap: () => _confirmAndReset(context),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: scheme.surfaceContainerLowest,
            ),
            child: Icon(
              Icons.refresh_rounded,
              size: 22,
              color: scheme.tertiary,
            ),
          ),
          context.sp.md.w,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(AppStrings.resetDemo, style: text.titleSmall),
                Text(
                  AppStrings.resetDemoInfo,
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
