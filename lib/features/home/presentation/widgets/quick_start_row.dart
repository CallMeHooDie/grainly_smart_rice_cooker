import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:grainly/core/router/app_router.dart';
import 'package:grainly/core/theme/app_spaces.dart';
import 'package:grainly/core/theme/theme_extensions.dart';
import 'package:grainly/core/widgets/asset_image_box.dart';
import 'package:grainly/features/cooker/domain/entities/cook_program.dart';
import 'package:grainly/features/cooker/domain/entities/program_catalog.dart';
import 'package:grainly/features/cooker/presentation/cubit/cooker_cubit.dart';
import 'package:grainly/features/cooker/presentation/utils/cooker_presentation_x.dart';
import 'package:grainly/core/l10n/l10n_extensions.dart';

class QuickStartRow extends StatelessWidget {
  const QuickStartRow({super.key});

  @override
  Widget build(BuildContext context) {
    const programs = ProgramCatalog.all;

    return SizedBox(
      height: 176,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: context.sp.lg),
        itemCount: programs.length,
        separatorBuilder: (context, index) => context.sp.md.w,
        itemBuilder: (context, index) {
          final program = programs[index];
          return _ProgramPoster(
            program: program,
            onTap: () {
              context.read<CookerCubit>().selectProgram(program);
              context.push(AppRoutes.cooker);
            },
          );
        },
      ),
    );
  }
}

class _ProgramPoster extends StatelessWidget {
  const _ProgramPoster({required this.program, required this.onTap});

  final CookProgram program;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colors;
    final text = context.text;

    return SizedBox(
      width: 140,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          fit: StackFit.expand,
          children: [
            AssetImageBox(
              asset: program.imageAsset,
              fallbackIcon: program.type.icon,
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [scheme.surface.faded(0), scheme.surface.faded(0.92)],
                  stops: const [0.4, 1],
                ),
              ),
            ),
            Positioned(
              left: 12,
              right: 12,
              bottom: 12,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.s.programName(program.type),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: text.titleSmall,
                  ),
                  Text(
                    context.s.minutes(program.defaultMinutes),
                    style: text.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Positioned.fill(
              child: Material(
                type: MaterialType.transparency,
                child: InkWell(onTap: onTap),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
