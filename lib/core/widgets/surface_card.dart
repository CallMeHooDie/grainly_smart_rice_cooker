import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:grainly/core/theme/app_gradients.dart';
import 'package:grainly/core/theme/theme_extensions.dart';

class SurfaceCard extends StatelessWidget {
  const SurfaceCard({
    super.key,
    required this.child,
    this.onTap,
    this.active = false,
    this.padding = const EdgeInsets.all(16),
    this.radius = 24,
    this.borderColor,
  });

  final Widget child;
  final VoidCallback? onTap;
  final bool active;
  final EdgeInsetsGeometry padding;
  final double radius;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colors;
    final shape = BorderRadius.circular(radius);
    final tap = onTap;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOut,
      decoration: BoxDecoration(
        gradient:
            active ? AppGradients.accent(scheme) : AppGradients.card(scheme),
        borderRadius: shape,
        border: borderColor == null
            ? null
            : Border.all(color: borderColor!, width: 1.5),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: shape,
          onTap: tap == null
              ? null
              : () {
                  HapticFeedback.selectionClick();
                  tap();
                },
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}
