import 'package:flutter/material.dart';
import 'package:grainly/core/constants/app_assets.dart';
import 'package:grainly/core/theme/app_gradients.dart';
import 'package:grainly/core/theme/theme_extensions.dart';
import 'package:grainly/core/widgets/asset_image_box.dart';

class UserAvatar extends StatelessWidget {
  const UserAvatar({super.key, this.size = 46});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: AppGradients.accent(context.colors),
      ),
      child: const ClipOval(
        child: AssetImageBox(
          asset: AppAssets.avatar,
          fallbackIcon: Icons.person_rounded,
        ),
      ),
    );
  }
}
