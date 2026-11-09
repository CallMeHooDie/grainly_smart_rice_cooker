import 'package:equatable/equatable.dart';

enum CookerPhase { idle, heating, cooking, steaming, keepWarm }

class CookerSnapshot extends Equatable {
  const CookerSnapshot({
    required this.phase,
    required this.temperature,
    required this.remaining,
    required this.total,
    required this.powerWatts,
  });

  const CookerSnapshot.idle({this.temperature = 25})
      : phase = CookerPhase.idle,
        remaining = Duration.zero,
        total = Duration.zero,
        powerWatts = 0;

  final CookerPhase phase;

  final double temperature;
  final Duration remaining;
  final Duration total;
  final int powerWatts;

  bool get isCooking =>
      phase == CookerPhase.heating ||
      phase == CookerPhase.cooking ||
      phase == CookerPhase.steaming;

  bool get isKeepingWarm => phase == CookerPhase.keepWarm;

  bool get isIdle => phase == CookerPhase.idle;

  double get progress {
    if (total.inMilliseconds <= 0) return 0;
    final done = 1 - remaining.inMilliseconds / total.inMilliseconds;
    return done.clamp(0.0, 1.0).toDouble();
  }

  @override
  List<Object?> get props => [phase, temperature, remaining, total, powerWatts];
}
