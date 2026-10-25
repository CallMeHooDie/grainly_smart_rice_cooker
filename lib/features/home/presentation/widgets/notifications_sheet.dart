import 'package:flutter/material.dart';
import 'package:grainly/core/constants/app_strings.dart';
import 'package:grainly/core/theme/app_spaces.dart';
import 'package:grainly/core/theme/theme_extensions.dart';

class NotificationsSheet extends StatelessWidget {
  const NotificationsSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      builder: (context) => const NotificationsSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          context.sp.lg,
          0,
          context.sp.lg,
          context.sp.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(AppStrings.notifications, style: context.text.titleLarge),
            context.sp.md.h,
            const _NotificationTile(
              icon: Icons.check_circle_rounded,
              title: AppStrings.notifReadyTitle,
              body: AppStrings.notifReadyBody,
              time: AppStrings.notifReadyTime,
            ),
            const _NotificationTile(
              icon: Icons.system_update_rounded,
              title: AppStrings.notifFirmwareTitle,
              body: AppStrings.notifFirmwareBody,
              time: AppStrings.notifFirmwareTime,
            ),
            const _NotificationTile(
              icon: Icons.waving_hand_rounded,
              title: AppStrings.notifWelcomeTitle,
              body: AppStrings.notifWelcomeBody,
              time: AppStrings.notifWelcomeTime,
            ),
          ],
        ),
      ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  const _NotificationTile({
    required this.icon,
    required this.title,
    required this.body,
    required this.time,
  });

  final IconData icon;
  final String title;
  final String body;
  final String time;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colors;
    final text = context.text;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: context.sp.sm),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: scheme.surfaceContainerLowest,
            ),
            child: Icon(icon, size: 22, color: scheme.secondary),
          ),
          context.sp.md.w,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: text.titleSmall),
                Text(
                  body,
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Text(
            time,
            style: text.labelSmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
