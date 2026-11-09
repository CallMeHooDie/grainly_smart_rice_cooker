import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grainly/core/l10n/l10n_extensions.dart';
import 'package:grainly/core/theme/app_spaces.dart';
import 'package:grainly/core/theme/theme_extensions.dart';
import 'package:grainly/features/cooker/domain/entities/program_catalog.dart';
import 'package:grainly/features/cooker/presentation/cubit/cooker_cubit.dart';
import 'package:grainly/features/cooker/presentation/cubit/cooker_state.dart';
import 'package:grainly/features/cooker/presentation/utils/child_lock_guard.dart';
import 'package:grainly/features/cooker/presentation/widgets/program_mode_tile.dart';

class ProgramModeSection extends StatefulWidget {
  const ProgramModeSection({super.key});

  @override
  State<ProgramModeSection> createState() => _ProgramModeSectionState();
}

class _ProgramModeSectionState extends State<ProgramModeSection> {
  static const double _tileWidth = 96;
  static const double _gap = 12;

  final ScrollController _controller = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_controller.hasClients) return;
      final selected = context.read<CookerCubit>().state.program;
      final index = ProgramCatalog.all.indexOf(selected);
      final target = (index * (_tileWidth + _gap) - 32)
          .clamp(0.0, _controller.position.maxScrollExtent)
          .toDouble();
      _controller.jumpTo(target);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = context.text;
    final scheme = context.colors;
    const programs = ProgramCatalog.all;

    return BlocBuilder<CookerCubit, CookerState>(
      buildWhen: (previous, current) =>
          previous.program != current.program ||
          previous.isCooking != current.isCooking,
      builder: (context, state) {
        return Column(
          children: [
            Text(
              context.s.mode,
              style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
            context.sp.xs.h,
            Text(
              context.s.programName(state.program.type).toUpperCase(),
              style: text.titleLarge?.copyWith(
                letterSpacing: context.tracking(0.6),
              ),
            ),
            context.sp.lg.h,
            SizedBox(
              height: 124,
              child: ListView.separated(
                controller: _controller,
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: context.sp.lg),
                itemCount: programs.length,
                separatorBuilder: (context, index) => _gap.w,
                itemBuilder: (context, index) {
                  final program = programs[index];
                  return ProgramModeTile(
                    program: program,
                    selected: program == state.program,
                    enabled: !state.isCooking,
                    onTap: () => runUnlessLocked(
                      context,
                      () => context.read<CookerCubit>().selectProgram(program),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
