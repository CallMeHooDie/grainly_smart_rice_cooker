import 'package:flutter/material.dart';
import 'package:grainly/core/theme/app_spaces.dart';
import 'package:grainly/core/widgets/app_background.dart';
import 'package:grainly/features/cooker/presentation/widgets/cooker_dial_section.dart';
import 'package:grainly/features/cooker/presentation/widgets/cooker_header.dart';
import 'package:grainly/features/cooker/presentation/widgets/cooker_info_row.dart';
import 'package:grainly/features/cooker/presentation/widgets/program_mode_section.dart';
import 'package:grainly/features/cooker/presentation/widgets/start_stop_section.dart';

class CookerPage extends StatelessWidget {
  const CookerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final sp = context.sp;

    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverList.list(
                children: [
                  const CookerHeader(),
                  sp.sm.h,
                  const CookerDialSection(),
                  sp.lg.h,
                  const CookerInfoRow(),
                  sp.xl.h,
                  const ProgramModeSection(),
                  sp.xl.h,
                  const StartStopSection(),
                  sp.xl.h,
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
