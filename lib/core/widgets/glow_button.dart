import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:grainly/core/theme/app_gradients.dart';
import 'package:grainly/core/theme/theme_extensions.dart';

class GlowButton extends StatelessWidget {
  const GlowButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.size = 64,
    this.label,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final double size;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colors;
    final press = onPressed;

    return Semantics(
      button: true,
      label: label,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: AppGradients.accent(scheme),
          boxShadow: [
            BoxShadow(
              color: scheme.primary.faded(0.45),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: press == null
                ? null
                : () {
                    HapticFeedback.lightImpact();
                    press();
                  },
            child: Center(
              child: Icon(icon, size: size * 0.45, color: scheme.onSurface),
            ),
          ),
        ),
      ),
    );
  }
}
