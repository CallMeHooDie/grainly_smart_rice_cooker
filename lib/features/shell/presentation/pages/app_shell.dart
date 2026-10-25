import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grainly/core/router/app_router.dart';
import 'package:grainly/core/widgets/app_background.dart';
import 'package:grainly/features/shell/presentation/widgets/app_bottom_bar.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: AppBackground(child: navigationShell),
      bottomNavigationBar: AppBottomBar(
        currentIndex: navigationShell.currentIndex,
        onTabSelected: (index) => navigationShell.goBranch(
          index,
          initialLocation: index == navigationShell.currentIndex,
        ),
        onCookTap: () => context.push(AppRoutes.cooker),
      ),
    );
  }
}
