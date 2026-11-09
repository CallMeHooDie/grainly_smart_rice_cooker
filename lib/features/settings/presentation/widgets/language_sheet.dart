import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grainly/core/l10n/app_language.dart';
import 'package:grainly/core/l10n/l10n_extensions.dart';
import 'package:grainly/core/theme/app_spaces.dart';
import 'package:grainly/core/theme/theme_extensions.dart';
import 'package:grainly/core/widgets/surface_card.dart';
import 'package:grainly/features/settings/presentation/cubit/language_cubit.dart';

class LanguageSheet extends StatelessWidget {
  const LanguageSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      builder: (context) => const LanguageSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final text = context.text;
    final scheme = context.colors;

    return SafeArea(
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(
          context.sp.lg,
          0,
          context.sp.lg,
          context.sp.lg,
        ),
        child: BlocBuilder<LanguageCubit, AppLanguage>(
          builder: (context, current) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(s.chooseLanguage, style: text.titleLarge),
                context.sp.xs.h,
                Text(
                  s.languageInfo,
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                context.sp.lg.h,
                for (final language in AppLanguage.values)
                  Padding(
                    padding: EdgeInsetsDirectional.only(bottom: context.sp.md),
                    child: _LanguageOption(
                      language: language,
                      selected: language == current,
                      onTap: () {
                        context.read<LanguageCubit>().select(language);
                        Navigator.of(context).pop();
                      },
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _LanguageOption extends StatelessWidget {
  const _LanguageOption({
    required this.language,
    required this.selected,
    required this.onTap,
  });

  final AppLanguage language;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colors;
    final text = context.text;

    final foreground = selected ? scheme.onPrimary : scheme.onSurface;
    final muted =
        selected ? scheme.onPrimary.faded(0.65) : scheme.onSurfaceVariant;

    return SurfaceCard(
      active: selected,
      onTap: onTap,
      padding: EdgeInsets.all(context.sp.lg),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color:
                  selected ? scheme.onSurface : scheme.surfaceContainerLowest,
            ),
            child: Icon(
              Icons.translate_rounded,
              size: 22,
              color: selected ? scheme.primary : scheme.onSurface,
            ),
          ),
          context.sp.md.w,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  language.nativeName,
                  style: text.titleMedium?.copyWith(color: foreground),
                ),
                Text(
                  language.alternateName,
                  style: text.bodySmall?.copyWith(color: muted),
                ),
              ],
            ),
          ),
          Icon(
            selected
                ? Icons.check_circle_rounded
                : Icons.radio_button_unchecked_rounded,
            color: selected ? scheme.onPrimary : scheme.outline,
          ),
        ],
      ),
    );
  }
}
