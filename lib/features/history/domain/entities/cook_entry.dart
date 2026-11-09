import 'package:equatable/equatable.dart';
import 'package:grainly/features/cooker/domain/entities/cook_program.dart';

/// One finished cook in the history.
class CookEntry extends Equatable {
  const CookEntry({
    required this.id,
    required this.type,
    required this.startedAt,
    required this.minutes,
    required this.energyKwh,
  });

  final String id;
  final CookProgramType type;
  final DateTime startedAt;
  final int minutes;
  final double energyKwh;

  @override
  List<Object?> get props => [id, type, startedAt, minutes, energyKwh];
}
