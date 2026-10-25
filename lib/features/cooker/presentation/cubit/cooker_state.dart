import 'package:equatable/equatable.dart';
import 'package:grainly/core/constants/app_config.dart';
import 'package:grainly/features/cooker/domain/entities/cook_program.dart';
import 'package:grainly/features/cooker/domain/entities/cooker_snapshot.dart';
import 'package:grainly/features/cooker/domain/entities/program_catalog.dart';
import 'package:grainly/features/history/domain/entities/cook_entry.dart';

class CookerState extends Equatable {
  const CookerState({
    required this.program,
    required this.minutes,
    required this.snapshot,
    this.keepWarm = true,
    this.eco = false,
    this.childLock = false,
    this.completionToken = 0,
    this.lastEntry,
  });

  factory CookerState.initial(CookerSnapshot snapshot) {
    final program = ProgramCatalog.all.first;
    return CookerState(
      program: program,
      minutes: program.defaultMinutes,
      snapshot: snapshot,
    );
  }

  final CookProgram program;

  final int minutes;

  final CookerSnapshot snapshot;

  final bool keepWarm;
  final bool eco;
  final bool childLock;
  final int completionToken;
  final CookEntry? lastEntry;

  bool get isCooking => snapshot.isCooking;

  double get minutesRatio {
    const span = AppConfig.maxCookMinutes - AppConfig.minCookMinutes;
    return ((minutes - AppConfig.minCookMinutes) / span)
        .clamp(0.0, 1.0)
        .toDouble();
  }

  CookerState copyWith({
    CookProgram? program,
    int? minutes,
    CookerSnapshot? snapshot,
    bool? keepWarm,
    bool? eco,
    bool? childLock,
    int? completionToken,
    CookEntry? lastEntry,
  }) {
    return CookerState(
      program: program ?? this.program,
      minutes: minutes ?? this.minutes,
      snapshot: snapshot ?? this.snapshot,
      keepWarm: keepWarm ?? this.keepWarm,
      eco: eco ?? this.eco,
      childLock: childLock ?? this.childLock,
      completionToken: completionToken ?? this.completionToken,
      lastEntry: lastEntry ?? this.lastEntry,
    );
  }

  @override
  List<Object?> get props => [
        program,
        minutes,
        snapshot,
        keepWarm,
        eco,
        childLock,
        completionToken,
        lastEntry,
      ];
}
