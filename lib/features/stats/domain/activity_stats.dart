import 'package:equatable/equatable.dart';
import 'package:grainly/core/utils/formatters.dart';
import 'package:grainly/features/history/domain/entities/cook_entry.dart';

enum StatsPeriod { week, month }

class StatsBucket extends Equatable {
  const StatsBucket({required this.count, this.day, this.weeksAgo});

  final int count;
  final DateTime? day;
  final int? weeksAgo;

  @override
  List<Object?> get props => [count, day, weeksAgo];
}

class ActivityStats extends Equatable {
  const ActivityStats({
    required this.meals,
    required this.energyKwh,
    required this.averageMinutes,
    required this.buckets,
  });

  factory ActivityStats.from(
    List<CookEntry> entries,
    StatsPeriod period,
    DateTime now,
  ) {
    final days = period == StatsPeriod.week ? 7 : 28;
    final today = DateTime(now.year, now.month, now.day);
    final start = DateTime(today.year, today.month, today.day - (days - 1));

    final inRange = <(CookEntry, int)>[];
    for (final entry in entries) {
      final index = Formatters.daysBetween(start, entry.startedAt);
      if (index >= 0 && index < days) inRange.add((entry, index));
    }

    final meals = inRange.length;
    final energy = inRange.fold<double>(
      0,
      (sum, item) => sum + item.$1.energyKwh,
    );
    final minutes = inRange.fold<int>(0, (sum, item) => sum + item.$1.minutes);

    final buckets = <StatsBucket>[];
    if (period == StatsPeriod.week) {
      for (var i = 0; i < 7; i++) {
        final day = DateTime(start.year, start.month, start.day + i);
        final count = inRange.where((item) => item.$2 == i).length;
        buckets.add(StatsBucket(count: count, day: day));
      }
    } else {
      for (var week = 0; week < 4; week++) {
        final count = inRange.where((item) => item.$2 ~/ 7 == week).length;
        buckets.add(StatsBucket(count: count, weeksAgo: 3 - week));
      }
    }

    return ActivityStats(
      meals: meals,
      energyKwh: energy,
      averageMinutes: meals == 0 ? 0 : (minutes / meals).round(),
      buckets: buckets,
    );
  }

  final int meals;
  final double energyKwh;
  final int averageMinutes;
  final List<StatsBucket> buckets;

  @override
  List<Object?> get props => [meals, energyKwh, averageMinutes, buckets];
}
