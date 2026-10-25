import 'package:grainly/features/cooker/domain/entities/cook_program.dart';
import 'package:grainly/features/cooker/domain/entities/cooker_snapshot.dart';
import 'package:grainly/features/history/domain/entities/cook_entry.dart';

abstract interface class CookerDevice {
  CookerSnapshot get current;

  Stream<CookerSnapshot> get snapshots;

  Stream<CookEntry> get completions;

  void start({required CookProgram program, required Duration duration});

  void stop();

  void setKeepWarm(bool enabled);

  void setEco(bool enabled);

  void dispose();
}
