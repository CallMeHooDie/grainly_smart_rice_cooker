import 'package:flutter/material.dart';
import 'package:grainly/core/l10n/app_strings.dart';
import 'package:grainly/features/cooker/domain/entities/cook_program.dart';
import 'package:grainly/features/cooker/domain/entities/cooker_snapshot.dart';

extension CookerPhaseX on CookerPhase {
  String label(AppStrings s) => switch (this) {
        CookerPhase.idle => s.phaseIdle,
        CookerPhase.heating => s.phaseHeating,
        CookerPhase.cooking => s.phaseCooking,
        CookerPhase.steaming => s.phaseSteaming,
        CookerPhase.keepWarm => s.phaseKeepWarm,
      };
}

extension CookProgramTypeX on CookProgramType {
  IconData get icon => switch (this) {
        CookProgramType.white => Icons.rice_bowl_rounded,
        CookProgramType.brown => Icons.grass_rounded,
        CookProgramType.sushi => Icons.set_meal_rounded,
        CookProgramType.jasmine => Icons.local_florist_rounded,
        CookProgramType.porridge => Icons.soup_kitchen_rounded,
        CookProgramType.steam => Icons.cloud_rounded,
      };
}
