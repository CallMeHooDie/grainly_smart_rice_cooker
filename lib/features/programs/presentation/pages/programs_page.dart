import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:grainly/core/constants/app_strings.dart';
import 'package:grainly/core/router/app_router.dart';
import 'package:grainly/core/theme/app_spaces.dart';
import 'package:grainly/core/widgets/bottom_bar_clearance.dart';
import 'package:grainly/core/widgets/page_header.dart';
import 'package:grainly/features/cooker/domain/entities/program_catalog.dart';
import 'package:grainly/features/cooker/presentation/cubit/cooker_cubit.dart';
import 'package:grainly/features/cooker/presentation/cubit/cooker_state.dart';
import 'package:grainly/features/cooker/presentation/utils/child_lock_guard.dart';
import 'package:grainly/features/programs/presentation/widgets/program_card.dart';

class ProgramsPage extends StatelessWidget {
  const ProgramsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final sp = context.sp;
    const programs = ProgramCatalog.all;

    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: sp.lg),
            sliver: SliverList.list(
              children: [
                sp.md.h,
                const PageHeader(
                  title: AppStrings.programsTitle,
                  subtitle: AppStrings.programsSubtitle,
                ),
                sp.lg.h,
              ],
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: sp.lg),
            sliver: BlocBuilder<CookerCubit, CookerState>(
              buildWhen: (previous, current) =>
                  previous.program != current.program,
              builder: (context, state) {
                return SliverList.builder(
                  itemCount: programs.length,
                  itemBuilder: (context, index) {
                    final program = programs[index];
                    final cubit = context.read<CookerCubit>();

                    return Padding(
                      padding: EdgeInsets.only(bottom: sp.md),
                      child: ProgramCard(
                        program: program,
                        selected: program == state.program,
                        onTap: () {
                          cubit.selectProgram(program);
                          context.push(AppRoutes.cooker);
                        },
                        onStart: () => runUnlessLocked(context, () {
                          cubit
                            ..selectProgram(program)
                            ..start();
                          context.push(AppRoutes.cooker);
                        }),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          const SliverToBoxAdapter(child: BottomBarClearance()),
        ],
      ),
    );
  }
}
