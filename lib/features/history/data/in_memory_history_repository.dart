import 'dart:async';

import 'package:grainly/features/cooker/domain/entities/cook_program.dart';
import 'package:grainly/features/cooker/domain/entities/program_catalog.dart';
import 'package:grainly/features/history/domain/entities/cook_entry.dart';
import 'package:grainly/features/history/domain/repositories/history_repository.dart';

/// Keeps history in memory, seeded with about five weeks of sample cooks so
/// the Activity screen has something to show on first launch.
class InMemoryHistoryRepository implements HistoryRepository {
  InMemoryHistoryRepository() {
    _entries.addAll(_seed(DateTime.now()));
  }

  final List<CookEntry> _entries = [];
  final StreamController<List<CookEntry>> _controller =
      StreamController<List<CookEntry>>.broadcast();

  @override
  List<CookEntry> get entries => List<CookEntry>.unmodifiable(_entries);

  @override
  Stream<List<CookEntry>> watch() => _controller.stream;

  @override
  void add(CookEntry entry) {
    _entries.insert(0, entry);
    _notify();
  }

  @override
  void reset() {
    _entries
      ..clear()
      ..addAll(_seed(DateTime.now()));
    _notify();
  }

  @override
  void dispose() {
    _controller.close();
  }

  void _notify() {
    if (!_controller.isClosed) _controller.add(entries);
  }

  static List<CookEntry> _seed(DateTime now) {
    const types = CookProgramType.values;
    final entries = <CookEntry>[];

    for (var day = 0; day < 35; day++) {
      final count = day % 3 == 0 ? 2 : (day % 7 == 5 ? 0 : 1);
      for (var slot = 0; slot < count; slot++) {
        final started = DateTime(
          now.year,
          now.month,
          now.day - day,
          slot == 0 ? 12 : 19,
          (day * 7 + slot * 11) % 60,
        );
        if (started.isAfter(now)) continue;

        final type = types[(day * 5 + slot * 3) % types.length];
        final minutes = ProgramCatalog.byType(type).defaultMinutes;
        final energy = minutes * 0.0062 * (0.9 + ((day + slot) % 4) * 0.05);

        entries.add(
          CookEntry(
            id: 'seed-$day-$slot',
            type: type,
            startedAt: started,
            minutes: minutes,
            energyKwh: double.parse(energy.toStringAsFixed(3)),
          ),
        );
      }
    }

    entries.sort((a, b) => b.startedAt.compareTo(a.startedAt));
    return entries;
  }
}
