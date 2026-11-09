import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grainly/features/history/domain/entities/cook_entry.dart';
import 'package:grainly/features/history/domain/repositories/history_repository.dart';

/// Exposes the cooking history (newest first) to the UI.
class HistoryCubit extends Cubit<List<CookEntry>> {
  HistoryCubit(this._repository) : super(_repository.entries) {
    _subscription = _repository.watch().listen(emit);
  }

  final HistoryRepository _repository;
  StreamSubscription<List<CookEntry>>? _subscription;

  void reset() => _repository.reset();

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
