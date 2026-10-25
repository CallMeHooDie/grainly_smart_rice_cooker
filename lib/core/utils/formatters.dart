import '../constants/app_strings.dart';

abstract final class Formatters {
  static const List<String> _weekdays = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  static const List<String> _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  static String weekdayShort(DateTime date) => _weekdays[date.weekday - 1];

  static String mmss(Duration duration) {
    final total = duration.inSeconds < 0 ? 0 : duration.inSeconds;
    final minutes = total ~/ 60;
    final seconds = total % 60;
    return '${minutes.toString().padLeft(2, '0')}:'
        '${seconds.toString().padLeft(2, '0')}';
  }

  static String kwh(double value) => value.toStringAsFixed(1);

  static String time(DateTime date) =>
      '${date.hour.toString().padLeft(2, '0')}:'
      '${date.minute.toString().padLeft(2, '0')}';

  static String dayLabel(DateTime date, DateTime now) {
    final diff = daysBetween(date, now);
    if (diff == 0) return AppStrings.today;
    if (diff == 1) return AppStrings.yesterday;
    return '${weekdayShort(date)} ${date.day} ${_months[date.month - 1]}';
  }

  static int daysBetween(DateTime from, DateTime to) {
    final a = DateTime.utc(from.year, from.month, from.day);
    final b = DateTime.utc(to.year, to.month, to.day);
    return b.difference(a).inDays;
  }
}
