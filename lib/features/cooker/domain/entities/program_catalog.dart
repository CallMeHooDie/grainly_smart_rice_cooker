import 'package:grainly/core/constants/app_assets.dart';
import 'package:grainly/core/constants/app_strings.dart';
import 'package:grainly/features/cooker/domain/entities/cook_program.dart';

abstract final class ProgramCatalog {
  static const List<CookProgram> all = [
    CookProgram(
      type: CookProgramType.white,
      name: AppStrings.whiteRice,
      shortName: AppStrings.whiteShort,
      description: AppStrings.whiteRiceInfo,
      defaultMinutes: 40,
      temperature: 100,
      imageAsset: AppAssets.whiteRice,
    ),
    CookProgram(
      type: CookProgramType.brown,
      name: AppStrings.brownRice,
      shortName: AppStrings.brownShort,
      description: AppStrings.brownRiceInfo,
      defaultMinutes: 60,
      temperature: 100,
      imageAsset: AppAssets.brownRice,
    ),
    CookProgram(
      type: CookProgramType.sushi,
      name: AppStrings.sushiRice,
      shortName: AppStrings.sushiShort,
      description: AppStrings.sushiRiceInfo,
      defaultMinutes: 35,
      temperature: 98,
      imageAsset: AppAssets.sushiRice,
    ),
    CookProgram(
      type: CookProgramType.jasmine,
      name: AppStrings.jasmineRice,
      shortName: AppStrings.jasmineShort,
      description: AppStrings.jasmineRiceInfo,
      defaultMinutes: 30,
      temperature: 98,
      imageAsset: AppAssets.jasmineRice,
    ),
    CookProgram(
      type: CookProgramType.porridge,
      name: AppStrings.porridge,
      shortName: AppStrings.porridgeShort,
      description: AppStrings.porridgeInfo,
      defaultMinutes: 80,
      temperature: 95,
      imageAsset: AppAssets.porridge,
    ),
    CookProgram(
      type: CookProgramType.steam,
      name: AppStrings.steam,
      shortName: AppStrings.steamShort,
      description: AppStrings.steamInfo,
      defaultMinutes: 20,
      temperature: 100,
      imageAsset: AppAssets.steam,
    ),
  ];

  static CookProgram byType(CookProgramType type) {
    return all.firstWhere((program) => program.type == type);
  }
}
