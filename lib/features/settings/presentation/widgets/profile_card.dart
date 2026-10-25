import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grainly/core/constants/app_strings.dart';
import 'package:grainly/core/theme/app_spaces.dart';
import 'package:grainly/core/theme/theme_extensions.dart';
import 'package:grainly/core/widgets/circle_icon_button.dart';
import 'package:grainly/core/widgets/surface_card.dart';
import 'package:grainly/core/widgets/user_avatar.dart';
import 'package:grainly/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:grainly/features/settings/presentation/cubit/settings_state.dart';
import 'package:grainly/features/settings/presentation/widgets/edit_name_dialog.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = context.colors;
    final text = context.text;

    return BlocBuilder<SettingsCubit, SettingsState>(
      buildWhen: (previous, current) => previous.name != current.name,
      builder: (context, state) {
        return SurfaceCard(
          padding: EdgeInsets.all(context.sp.lg),
          child: Row(
            children: [
              const UserAvatar(size: 64),
              context.sp.lg.w,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      state.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: text.titleLarge,
                    ),
                    Text(
                      AppStrings.homeCook,
                      style: text.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              CircleIconButton(
                icon: Icons.edit_rounded,
                tooltip: AppStrings.editName,
                background: scheme.surfaceContainerLowest,
                onTap: () => EditNameDialog.show(context, state.name),
              ),
            ],
          ),
        );
      },
    );
  }
}
