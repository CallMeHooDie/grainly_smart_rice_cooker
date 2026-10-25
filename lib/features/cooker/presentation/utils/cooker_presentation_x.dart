import 'package:flutter/material.dart';
import 'package:grainly/core/constants/app_strings.dart';
import 'package:grainly/features/cooker/domain/entities/cook_program.dart';
import 'package:grainly/features/cooker/domain/entities/cooker_snapshot.dart';

extension CookerPhaseX on CookerPhase {
  String get label => switch (this) {
    CookerPhase.idle => AppStrings.phaseIdle,
    CookerPhase.heating => AppStrings.phaseHeating,
    CookerPhase.cooking => AppStrings.phaseCooking,
    CookerPhase.steaming => AppStrings.phaseSteaming,
    CookerPhase.keepWarm => AppStrings.phaseKeepWarm,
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
