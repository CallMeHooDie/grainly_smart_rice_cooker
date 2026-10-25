import 'dart:async';
import 'dart:math' as math;

import 'package:grainly/core/constants/app_config.dart';
import 'package:grainly/features/cooker/domain/entities/cook_program.dart';
import 'package:grainly/features/cooker/domain/entities/cooker_snapshot.dart';
import 'package:grainly/features/cooker/domain/repositories/cooker_device.dart';
import 'package:grainly/features/history/domain/entities/cook_entry.dart';

class SimulatedCookerDevice implements CookerDevice {
  SimulatedCookerDevice({this.speed = AppConfig.simulationSpeed});

  final int speed;

  static const Duration _tick = Duration(milliseconds: 250);
  static const double _ambient = 25;
  static const double _keepWarmTemp = 65;

  final StreamController<CookerSnapshot> _snapshots =
      StreamController<CookerSnapshot>.broadcast();
  final StreamController<CookEntry> _completions =
      StreamController<CookEntry>.broadcast();

  Timer? _timer;
  CookerSnapshot _current = const CookerSnapshot.idle();

  CookerPhase _phase = CookerPhase.idle;
  CookProgram? _program;
  DateTime? _startedAt;
  int _totalMs = 0;
  int _elapsedMs = 0;
  double _temp = _ambient;
  double _startTemp = _ambient;
  int _watts = 0;
  double _energyKwh = 0;
  bool _keepWarm = true;
  bool _eco = false;
  CookEntry? _pendingCompletion;

  bool get _isCooking =>
      _phase == CookerPhase.heating ||
      _phase == CookerPhase.cooking ||
      _phase == CookerPhase.steaming;

  @override
  CookerSnapshot get current => _current;

  @override
  Stream<CookerSnapshot> get snapshots => _snapshots.stream;

  @override
  Stream<CookEntry> get completions => _completions.stream;

  @override
  void start({required CookProgram program, required Duration duration}) {
    if (_isCooking) return;

    _program = program;
    _totalMs = duration.inMilliseconds;
    _elapsedMs = 0;
    _energyKwh = 0;
    _startedAt = DateTime.now();
    _startTemp = _temp;
    _phase = CookerPhase.heating;
    _watts = _scaled(700);

    _ensureTimer();
    _publish();
  }

  @override
  void stop() {
    if (_phase == CookerPhase.idle) return;

    _phase = CookerPhase.idle;
    _program = null;
    _watts = 0;
    _elapsedMs = 0;
    _totalMs = 0;

    _ensureTimer();
    _publish();
  }

  @override
  void setKeepWarm(bool enabled) {
    _keepWarm = enabled;
    if (!enabled && _phase == CookerPhase.keepWarm) stop();
  }

  @override
  void setEco(bool enabled) {
    _eco = enabled;
  }

  @override
  void dispose() {
    _timer?.cancel();
    _timer = null;
    _snapshots.close();
    _completions.close();
  }

  int _scaled(int watts) {
    return (watts * (_eco ? 1 - AppConfig.ecoSaving : 1)).round();
  }

  void _ensureTimer() {
    _timer ??= Timer.periodic(_tick, _onTick);
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  void _onTick(Timer timer) {
    switch (_phase) {
      case CookerPhase.idle:
        _temp += (_ambient - _temp) * 0.08;
        _watts = 0;
        if ((_temp - _ambient).abs() < 0.4) {
          _temp = _ambient;
          _stopTimer();
        }
      case CookerPhase.keepWarm:
        _temp += (_keepWarmTemp - _temp) * 0.06;
        _watts = _scaled(35);
      case CookerPhase.heating:
      case CookerPhase.cooking:
      case CookerPhase.steaming:
        _advanceCooking();
    }

    _publish();

    final done = _pendingCompletion;
    if (done != null) {
      _pendingCompletion = null;
      if (!_completions.isClosed) _completions.add(done);
    }
  }

  void _advanceCooking() {
    final program = _program;
    if (program == null || _totalMs <= 0) return;

    final stepMs = _tick.inMilliseconds * speed;
    _elapsedMs += stepMs;

    final progress = (_elapsedMs / _totalMs).clamp(0.0, 1.0).toDouble();
    final target = program.temperature.toDouble();

    if (progress < 0.2) {
      _phase = CookerPhase.heating;
      _temp = _startTemp + (target - _startTemp) * (progress / 0.2);
      _watts = _scaled(700);
    } else if (progress < 0.85) {
      _phase = CookerPhase.cooking;
      _temp = target - 0.8 + math.sin(_elapsedMs / 90000) * 0.9;
      _watts = _scaled(320);
    } else {
      _phase = CookerPhase.steaming;
      final t = (progress - 0.85) / 0.15;
      _temp = target - 12 * t;
      _watts = _scaled(120);
    }

    _energyKwh += _watts / 1000 * (stepMs / 3600000);

    if (_elapsedMs >= _totalMs) _finish(program);
  }

  void _finish(CookProgram program) {
    _pendingCompletion = CookEntry(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      type: program.type,
      startedAt: _startedAt ?? DateTime.now(),
      minutes: Duration(milliseconds: _totalMs).inMinutes,
      energyKwh: double.parse(_energyKwh.toStringAsFixed(3)),
    );

    _phase = _keepWarm ? CookerPhase.keepWarm : CookerPhase.idle;
    _watts = _keepWarm ? _scaled(35) : 0;
    _program = null;
    _elapsedMs = 0;
    _totalMs = 0;
  }

  void _publish() {
    final cooking = _isCooking;
    final remainingMs = cooking ? math.max(0, _totalMs - _elapsedMs) : 0;

    _current = CookerSnapshot(
      phase: _phase,
      temperature: _temp,
      remaining: Duration(milliseconds: remainingMs),
      total: cooking ? Duration(milliseconds: _totalMs) : Duration.zero,
      powerWatts: _watts,
    );

    if (!_snapshots.isClosed) _snapshots.add(_current);
  }
}
