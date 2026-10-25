import 'package:equatable/equatable.dart';

enum CookProgramType { white, brown, sushi, jasmine, porridge, steam }

class CookProgram extends Equatable {
  const CookProgram({
    required this.type,
    required this.name,
    required this.shortName,
    required this.description,
    required this.defaultMinutes,
    required this.temperature,
    required this.imageAsset,
  });

  final CookProgramType type;
  final String name;
  final String shortName;
  final String description;
  final int defaultMinutes;
  final int temperature;
  final String imageAsset;

  @override
  List<Object?> get props => [type];
}
