import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grainly/features/stats/domain/activity_stats.dart';

class StatsCubit extends Cubit<StatsPeriod> {
  StatsCubit() : super(StatsPeriod.week);

  void select(StatsPeriod period) => emit(period);
}
