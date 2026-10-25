import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grainly/core/constants/app_config.dart';
import 'package:grainly/features/cooker/domain/entities/cook_program.dart';
import 'package:grainly/features/cooker/domain/entities/cooker_snapshot.dart';
import 'package:grainly/features/cooker/domain/repositories/cooker_device.dart';
import 'package:grainly/features/cooker/presentation/cubit/cooker_state.dart';
import 'package:grainly/features/history/domain/entities/cook_entry.dart';
import 'package:grainly/features/history/domain/repositories/history_repository.dart';

class CookerCubit extends Cubit<CookerState> {
  CookerCubit({
    required CookerDevice device,
    required HistoryRepository history,
  })  : _device = device,
        _history = history,
        super(CookerState.initial(device.current)) {
    _snapshotSub = _device.snapshots.listen(_onSnapshot);
    _completionSub = _device.completions.listen(_onCompleted);
    _device.setKeepWarm(state.keepWarm);
    _device.setEco(state.eco);
  }

  final CookerDevice _device;
  final HistoryRepository _history;
  StreamSubscription<CookerSnapshot>? _snapshotSub;
  StreamSubscription<CookEntry>? _completionSub;

  void selectProgram(CookProgram program) {
    if (state.childLock || state.isCooking) return;
    emit(state.copyWith(program: program, minutes: program.defaultMinutes));
  }

  void setMinutes(int minutes) {
    if (state.childLock || state.isCooking) return;
    final clamped = minutes
        .clamp(AppConfig.minCookMinutes, AppConfig.maxCookMinutes)
        .toInt();
    if (clamped == state.minutes) return;
    HapticFeedback.selectionClick();
    emit(state.copyWith(minutes: clamped));
  }

  void setMinutesFromRatio(double ratio) {
    const span = AppConfig.maxCookMinutes - AppConfig.minCookMinutes;
    final raw = AppConfig.minCookMinutes + ratio * span;
    final snapped = (raw / AppConfig.minuteStep).round() * AppConfig.minuteStep;
    setMinutes(snapped);
  }

  void start() {
    if (state.childLock || state.isCooking) return;
    _device.start(
      program: state.program,
      duration: Duration(minutes: state.minutes),
    );
  }

  void stop() {
    if (state.childLock) return;
    _device.stop();
  }

  void toggleRun() {
    if (state.snapshot.isIdle) {
      start();
    } else {
      stop();
    }
  }

  void setKeepWarm(bool enabled) {
    if (state.childLock) return;
    emit(state.copyWith(keepWarm: enabled));
    _device.setKeepWarm(enabled);
  }

  void setEco(bool enabled) {
    if (state.childLock) return;
    emit(state.copyWith(eco: enabled));
    _device.setEco(enabled);
  }

  void setChildLock(bool enabled) {
    emit(state.copyWith(childLock: enabled));
  }

  void _onSnapshot(CookerSnapshot snapshot) {
    emit(state.copyWith(snapshot: snapshot));
  }

  void _onCompleted(CookEntry entry) {
    _history.add(entry);
    emit(
      state.copyWith(
        lastEntry: entry,
        completionToken: state.completionToken + 1,
      ),
    );
  }

  @override
  Future<void> close() async {
    await _snapshotSub?.cancel();
    await _completionSub?.cancel();
    return super.close();
  }
}
