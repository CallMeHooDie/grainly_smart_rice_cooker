import 'package:flutter/material.dart';
import 'package:grainly/core/constants/app_assets.dart';
import 'package:grainly/core/constants/app_strings.dart';
import 'package:grainly/core/theme/app_spaces.dart';
import 'package:grainly/core/theme/theme_extensions.dart';
import 'package:grainly/core/widgets/asset_image_box.dart';
import 'package:grainly/core/widgets/surface_card.dart';
import 'package:grainly/features/settings/presentation/widgets/update_check_dialog.dart';

class DeviceCard extends StatelessWidget {
  const DeviceCard({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = context.colors;
    final text = context.text;

    return SurfaceCard(
      padding: EdgeInsets.all(context.sp.lg),
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: const SizedBox(
                  width: 64,
                  height: 64,
                  child: AssetImageBox(
                    asset: AppAssets.cooker,
                    fallbackIcon: Icons.kitchen_rounded,
                  ),
                ),
              ),
              context.sp.lg.w,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(AppStrings.deviceName, style: text.titleMedium),
                    Text(
                      AppStrings.deviceModel,
                      style: text.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    context.sp.xs.h,
                    Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: scheme.secondary,
                          ),
                        ),
                        context.sp.sm.w,
                        Text(
                          AppStrings.connected,
                          style: text.labelSmall?.copyWith(
                            color: scheme.secondary,
                          ),
                        ),
                        context.sp.sm.w,
                        Icon(
                          Icons.wifi_rounded,
                          size: 14,
                          color: scheme.secondary,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          context.sp.md.h,
          const Divider(),
          context.sp.sm.h,
          Row(
            children: [
              Expanded(
                child: Text(
                  AppStrings.firmwareLabel,
                  style: text.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => UpdateCheckDialog.show(context),
                child: const Text(AppStrings.checkUpdates),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
