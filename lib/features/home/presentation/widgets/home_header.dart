import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grainly/core/constants/app_strings.dart';
import 'package:grainly/core/router/app_router.dart';
import 'package:grainly/core/widgets/circle_icon_button.dart';
import 'package:grainly/core/widgets/user_avatar.dart';
import 'package:grainly/features/home/presentation/widgets/notifications_sheet.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CircleIconButton(
          icon: Icons.notifications,
          tooltip: AppStrings.notifications,
          onTap: () => NotificationsSheet.show(context),
        ),
        GestureDetector(
          onTap: () => context.go(AppRoutes.settings),
          child: const UserAvatar(),
        ),
      ],
    );
  }
}
