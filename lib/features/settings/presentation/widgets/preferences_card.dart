import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grainly/core/constants/app_strings.dart';
import 'package:grainly/core/theme/app_spaces.dart';
import 'package:grainly/core/widgets/surface_card.dart';
import 'package:grainly/core/widgets/toggle_row.dart';
import 'package:grainly/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:grainly/features/settings/presentation/cubit/settings_state.dart';

class PreferencesCard extends StatelessWidget {
  const PreferencesCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsCubit, SettingsState>(
      builder: (context, state) {
        final cubit = context.read<SettingsCubit>();

        return SurfaceCard(
          padding: EdgeInsets.symmetric(
            horizontal: context.sp.lg,
            vertical: context.sp.xs,
          ),
          child: Column(
            children: [
              ToggleRow(
                icon: Icons.notifications_rounded,
                title: AppStrings.notificationsTitle,
                subtitle: AppStrings.notificationsInfo,
                value: state.notifications,
                onChanged: cubit.setNotifications,
              ),
              const Divider(),
              ToggleRow(
                icon: Icons.volume_up_rounded,
                title: AppStrings.soundsTitle,
                subtitle: AppStrings.soundsInfo,
                value: state.sounds,
                onChanged: cubit.setSounds,
              ),
            ],
          ),
        );
      },
    );
  }
}
