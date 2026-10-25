import 'package:flutter/material.dart';
import 'package:grainly/core/theme/theme_extensions.dart';

class AssetImageBox extends StatelessWidget {
  const AssetImageBox({
    super.key,
    required this.asset,
    this.fallbackIcon = Icons.rice_bowl_rounded,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
  });

  final String asset;
  final IconData fallbackIcon;
  final BoxFit fit;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colors;

    return Image.asset(
      asset,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: width,
          height: height,
          alignment: Alignment.center,
          color: scheme.surfaceContainerHighest,
          child: Icon(fallbackIcon, color: scheme.onSurfaceVariant, size: 32),
        );
      },
    );
  }
}
