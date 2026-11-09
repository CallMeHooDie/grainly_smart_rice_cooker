import 'package:grainly/core/constants/app_assets.dart';
import 'package:grainly/features/cooker/domain/entities/cook_program.dart';

abstract final class ProgramCatalog {
  static const List<CookProgram> all = [
    CookProgram(
      type: CookProgramType.white,
      defaultMinutes: 40,
      temperature: 100,
      imageAsset: AppAssets.whiteRice,
    ),
    CookProgram(
      type: CookProgramType.brown,
      defaultMinutes: 60,
      temperature: 100,
      imageAsset: AppAssets.brownRice,
    ),
    CookProgram(
      type: CookProgramType.sushi,
      defaultMinutes: 35,
      temperature: 98,
      imageAsset: AppAssets.sushiRice,
    ),
    CookProgram(
      type: CookProgramType.jasmine,
      defaultMinutes: 30,
      temperature: 98,
      imageAsset: AppAssets.jasmineRice,
    ),
    CookProgram(
      type: CookProgramType.porridge,
      defaultMinutes: 80,
      temperature: 95,
      imageAsset: AppAssets.porridge,
    ),
    CookProgram(
      type: CookProgramType.steam,
      defaultMinutes: 20,
      temperature: 100,
      imageAsset: AppAssets.steam,
    ),
  ];

  static CookProgram byType(CookProgramType type) {
    return all.firstWhere((program) => program.type == type);
  }
}
