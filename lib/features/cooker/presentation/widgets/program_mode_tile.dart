import 'package:flutter/material.dart';
import 'package:grainly/core/theme/app_spaces.dart';
import 'package:grainly/core/theme/theme_extensions.dart';
import 'package:grainly/core/widgets/surface_card.dart';
import 'package:grainly/features/cooker/domain/entities/cook_program.dart';
import 'package:grainly/features/cooker/presentation/utils/cooker_presentation_x.dart';
import 'package:grainly/core/l10n/l10n_extensions.dart';

class ProgramModeTile extends StatelessWidget {
  const ProgramModeTile({
    super.key,
    required this.program,
    required this.selected,
    required this.enabled,
    required this.onTap,
  });

  final CookProgram program;
  final bool selected;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colors;

    return Opacity(
      opacity: enabled || selected ? 1 : 0.45,
      child: SizedBox(
        width: 96,
        child: SurfaceCard(
          active: selected,
          radius: 22,
          padding: EdgeInsets.symmetric(
            vertical: context.sp.lg,
            horizontal: context.sp.sm,
          ),
          onTap: enabled ? onTap : null,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: selected
                      ? scheme.onSurface
                      : scheme.surfaceContainerLowest,
                ),
                child: Icon(
                  program.type.icon,
                  size: 24,
                  color: selected ? scheme.primary : scheme.onSurfaceVariant,
                ),
              ),
              context.sp.md.h,
              Text(
                context.s.programShort(program.type),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.text.labelLarge?.copyWith(
                  color: selected ? scheme.onPrimary : scheme.onSurface,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
