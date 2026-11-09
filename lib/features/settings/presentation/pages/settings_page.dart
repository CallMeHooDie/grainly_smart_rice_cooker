import 'package:flutter/material.dart';
import 'package:grainly/core/l10n/l10n_extensions.dart';
import 'package:grainly/core/theme/app_spaces.dart';
import 'package:grainly/core/theme/theme_extensions.dart';
import 'package:grainly/core/widgets/bottom_bar_clearance.dart';
import 'package:grainly/core/widgets/page_header.dart';
import 'package:grainly/core/widgets/section_header.dart';
import 'package:grainly/features/settings/presentation/widgets/device_card.dart';
import 'package:grainly/features/settings/presentation/widgets/language_card.dart';
import 'package:grainly/features/settings/presentation/widgets/preferences_card.dart';
import 'package:grainly/features/settings/presentation/widgets/profile_card.dart';
import 'package:grainly/features/settings/presentation/widgets/reset_data_card.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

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
                  title: context.s.settingsTitle,
                  subtitle: context.s.settingsSubtitle,
                ),
                sp.lg.h,
                const ProfileCard(),
                sp.md.h,
                const DeviceCard(),
                sp.xl.h,
                SectionHeader(title: context.s.preferences),
                sp.md.h,
                const LanguageCard(),
                sp.md.h,
                const PreferencesCard(),
                sp.md.h,
                const ResetDataCard(),
                sp.xl.h,
                Center(
                  child: Text(
                    context.s.aboutLine,
                    textAlign: TextAlign.center,
                    style: context.text.bodySmall?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SliverToBoxAdapter(child: BottomBarClearance()),
        ],
      ),
    );
  }
}
