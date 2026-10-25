import 'package:flutter/material.dart';
import 'package:grainly/core/theme/app_spaces.dart';
import 'package:grainly/core/theme/theme_extensions.dart';
import 'package:grainly/core/widgets/surface_card.dart';

class SummaryCard extends StatelessWidget {
  const SummaryCard({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
    this.highlighted = false,
  });

  final IconData icon;
  final String value;
  final String label;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colors;
    final text = context.text;

    final foreground = highlighted ? scheme.onPrimary : scheme.onSurface;
    final muted =
        highlighted ? scheme.onPrimary.faded(0.65) : scheme.onSurfaceVariant;

    return SurfaceCard(
      active: highlighted,
      padding: EdgeInsets.all(context.sp.md),
      radius: 22,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: highlighted
                  ? scheme.onSurface
                  : scheme.surfaceContainerLowest,
            ),
            child: Icon(
              icon,
              size: 18,
              color: highlighted ? scheme.primary : scheme.secondary,
            ),
          ),
          context.sp.md.h,
          Text(value, style: text.titleLarge?.copyWith(color: foreground)),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: text.labelSmall?.copyWith(color: muted),
          ),
        ],
      ),
    );
  }
}
