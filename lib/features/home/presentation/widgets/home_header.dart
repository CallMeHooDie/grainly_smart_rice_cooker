import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grainly/core/l10n/l10n_extensions.dart';
import 'package:grainly/core/router/app_router.dart';
import 'package:grainly/core/theme/app_spaces.dart';
import 'package:grainly/core/widgets/circle_icon_button.dart';
import 'package:grainly/core/widgets/user_avatar.dart';
import 'package:grainly/features/home/presentation/widgets/notifications_sheet.dart';
import 'package:grainly/features/settings/presentation/widgets/language_sheet.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CircleIconButton(
          icon: Icons.grid_view_rounded,
          tooltip: context.s.notifications,
          onTap: () => NotificationsSheet.show(context),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleIconButton(
              icon: Icons.translate_rounded,
              tooltip: context.s.language,
              onTap: () => LanguageSheet.show(context),
            ),
            context.sp.md.w,
            GestureDetector(
              onTap: () => context.go(AppRoutes.settings),
              child: const UserAvatar(),
            ),
          ],
        ),
      ],
    );
  }
}
