import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grainly/core/l10n/app_language.dart';
import 'package:grainly/core/l10n/l10n_extensions.dart';
import 'package:grainly/core/theme/app_spaces.dart';
import 'package:grainly/core/theme/theme_extensions.dart';
import 'package:grainly/core/widgets/surface_card.dart';
import 'package:grainly/features/settings/presentation/cubit/language_cubit.dart';
import 'package:grainly/features/settings/presentation/widgets/language_sheet.dart';

class LanguageCard extends StatelessWidget {
  const LanguageCard({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = context.colors;
    final text = context.text;

    return BlocBuilder<LanguageCubit, AppLanguage>(
      builder: (context, language) {
        return SurfaceCard(
          padding: EdgeInsets.all(context.sp.lg),
          onTap: () => LanguageSheet.show(context),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: scheme.surfaceContainerLowest,
                ),
                child: Icon(
                  Icons.translate_rounded,
                  size: 22,
                  color: scheme.secondary,
                ),
              ),
              context.sp.md.w,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(context.s.language, style: text.titleSmall),
                    Text(
                      language.nativeName,
                      style: text.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: scheme.onSurfaceVariant,
              ),
            ],
          ),
        );
      },
    );
  }
}
