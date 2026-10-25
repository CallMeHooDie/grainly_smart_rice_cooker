import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grainly/core/constants/app_strings.dart';
import 'package:grainly/core/router/app_router.dart';
import 'package:grainly/core/theme/app_spaces.dart';
import 'package:grainly/core/widgets/bottom_bar_clearance.dart';
import 'package:grainly/core/widgets/section_header.dart';
import 'package:grainly/features/home/presentation/widgets/energy_card.dart';
import 'package:grainly/features/home/presentation/widgets/greeting_section.dart';
import 'package:grainly/features/home/presentation/widgets/home_header.dart';
import 'package:grainly/features/home/presentation/widgets/quick_controls_grid.dart';
import 'package:grainly/features/home/presentation/widgets/quick_start_row.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final sp = context.sp;

    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: sp.lg),
            sliver: SliverList.list(
              children: [
                sp.md.h,
                const HomeHeader(),
                sp.xl.h,
                const GreetingSection(),
                sp.lg.h,
                const EnergyCard(),
                sp.xl.h,
                SectionHeader(
                  title: AppStrings.quickControls,
                  actionLabel: AppStrings.seeAll,
                  onAction: () => context.push(AppRoutes.cooker),
                ),
                sp.md.h,
                const QuickControlsGrid(),
                sp.xl.h,
                const SectionHeader(title: AppStrings.quickStart),
                sp.md.h,
              ],
            ),
          ),
          const SliverToBoxAdapter(child: QuickStartRow()),
          const SliverToBoxAdapter(child: BottomBarClearance()),
        ],
      ),
    );
  }
}
