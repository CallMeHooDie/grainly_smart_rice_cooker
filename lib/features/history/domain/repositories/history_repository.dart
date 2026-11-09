import 'package:grainly/features/history/domain/entities/cook_entry.dart';

abstract interface class HistoryRepository {
  /// Every entry, newest first.
  List<CookEntry> get entries;

  /// Emits the full list whenever it changes.
  Stream<List<CookEntry>> watch();

  void add(CookEntry entry);

  /// Restores the sample data.
  void reset();

  void dispose();
}
