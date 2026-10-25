import 'package:grainly/features/history/domain/entities/cook_entry.dart';

abstract interface class HistoryRepository {
  List<CookEntry> get entries;

  Stream<List<CookEntry>> watch();

  void add(CookEntry entry);

  void reset();

  void dispose();
}
