import 'package:flutter/material.dart';
import 'package:grainly/core/l10n/l10n_extensions.dart';
import 'package:grainly/core/theme/app_spaces.dart';
import 'package:grainly/core/theme/theme_extensions.dart';
import 'package:grainly/core/widgets/asset_image_box.dart';
import 'package:grainly/core/widgets/glow_button.dart';
import 'package:grainly/core/widgets/surface_card.dart';
import 'package:grainly/features/cooker/domain/entities/cook_program.dart';
import 'package:grainly/features/cooker/presentation/utils/cooker_presentation_x.dart';

class ProgramCard extends StatelessWidget {
  const ProgramCard({
    super.key,
    required this.program,
    required this.selected,
    required this.onTap,
    required this.onStart,
  });

  final CookProgram program;
  final bool selected;
  final VoidCallback onTap;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colors;
    final text = context.text;

    return SurfaceCard(
      padding: EdgeInsets.all(context.sp.md),
      borderColor: selected ? scheme.primary : null,
      onTap: onTap,
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: SizedBox(
              width: 88,
              height: 88,
              child: AssetImageBox(
                asset: program.imageAsset,
                fallbackIcon: program.type.icon,
              ),
            ),
          ),
          context.sp.md.w,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.s.programName(program.type),
                  style: text.titleMedium,
                ),
                context.sp.xxs.h,
                Text(
                  context.s.programInfo(program.type),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                context.sp.sm.h,
                Wrap(
                  spacing: context.sp.sm,
                  runSpacing: context.sp.xs,
                  children: [
                    _Chip(
                      icon: Icons.timer_outlined,
                      label: context.s.minutes(program.defaultMinutes),
                    ),
                    _Chip(
                      icon: Icons.thermostat_rounded,
                      label: context.s.temperature(program.temperature),
                    ),
                  ],
                ),
              ],
            ),
          ),
          context.sp.sm.w,
          GlowButton(
            size: 44,
            icon: Icons.play_arrow_rounded,
            label: context.s.startCooking,
            onPressed: onStart,
          ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colors;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: scheme.secondary),
          context.sp.xs.w,
          Text(
            label,
            style: context.text.labelSmall?.copyWith(color: scheme.onSurface),
          ),
        ],
      ),
    );
  }
}
