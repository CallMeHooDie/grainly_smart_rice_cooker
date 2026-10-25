import 'package:flutter/material.dart';
import 'package:grainly/core/theme/app_spaces.dart';
import 'package:grainly/core/theme/theme_extensions.dart';
import 'package:grainly/core/widgets/app_switch.dart';
import 'package:grainly/core/widgets/surface_card.dart';

class DeviceTile extends StatelessWidget {
  const DeviceTile({
    super.key,
    required this.icon,
    required this.label,
    required this.title,
    required this.value,
    required this.caption,
    required this.active,
    required this.onTap,
    required this.onToggle,
  });

  final IconData icon;
  final String label;
  final String title;
  final String value;
  final String caption;
  final bool active;
  final VoidCallback onTap;
  final ValueChanged<bool> onToggle;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colors;
    final text = context.text;

    final foreground = active ? scheme.onPrimary : scheme.onSurface;
    final muted =
        active ? scheme.onPrimary.faded(0.65) : scheme.onSurfaceVariant;

    return SurfaceCard(
      active: active,
      onTap: onTap,
      padding: EdgeInsets.all(context.sp.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color:
                      active ? scheme.onSurface : scheme.surfaceContainerLowest,
                ),
                child: Icon(
                  icon,
                  size: 22,
                  color: active ? scheme.primary : scheme.onSurface,
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      value,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: text.titleLarge?.copyWith(color: foreground),
                    ),
                    Text(
                      caption,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: text.labelSmall?.copyWith(color: muted),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Spacer(),
          Text(label, style: text.labelSmall?.copyWith(color: muted)),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: text.titleMedium?.copyWith(color: foreground),
          ),
          context.sp.sm.h,
          AppSwitch(value: active, onChanged: onToggle),
        ],
      ),
    );
  }
}
