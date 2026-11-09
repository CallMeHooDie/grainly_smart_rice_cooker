import 'package:flutter/material.dart';
import 'package:grainly/core/l10n/l10n_extensions.dart';
import 'package:grainly/core/theme/app_spaces.dart';
import 'package:grainly/core/widgets/bottom_bar_clearance.dart';
import 'package:grainly/core/widgets/page_header.dart';
import 'package:grainly/core/widgets/section_header.dart';
import 'package:grainly/features/stats/presentation/widgets/period_switch.dart';
import 'package:grainly/features/stats/presentation/widgets/recent_activity_sliver.dart';
import 'package:grainly/features/stats/presentation/widgets/stats_overview.dart';

class StatsPage extends StatelessWidget {
  const StatsPage({super.key});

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
                PageHeader(
                  title: context.s.activityTitle,
                  subtitle: context.s.activitySubtitle,
                ),
                sp.lg.h,
                const PeriodSwitch(),
                sp.lg.h,
                const StatsOverview(),
                sp.xl.h,
                SectionHeader(title: context.s.recentActivity),
                sp.md.h,
              ],
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: sp.lg),
            sliver: const RecentActivitySliver(),
          ),
          const SliverToBoxAdapter(child: BottomBarClearance()),
        ],
      ),
    );
  }
}
