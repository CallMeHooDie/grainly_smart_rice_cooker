class JalaliDate {
  const JalaliDate(this.year, this.month, this.day);

  factory JalaliDate.fromDateTime(DateTime date) {
    const daysBeforeMonth = [
      0,
      31,
      59,
      90,
      120,
      151,
      181,
      212,
      243,
      273,
      304,
      334,
    ];

    var gy = date.year;
    final gm = date.month;
    final gd = date.day;

    var jy = 0;
    if (gy > 1600) {
      jy = 979;
      gy -= 1600;
    } else {
      gy -= 621;
    }

    final gy2 = gm > 2 ? gy + 1 : gy;
    var days = 365 * gy +
        (gy2 + 3) ~/ 4 -
        (gy2 + 99) ~/ 100 +
        (gy2 + 399) ~/ 400 -
        80 +
        gd +
        daysBeforeMonth[gm - 1];

    jy += 33 * (days ~/ 12053);
    days %= 12053;
    jy += 4 * (days ~/ 1461);
    days %= 1461;

    if (days > 365) {
      jy += (days - 1) ~/ 365;
      days = (days - 1) % 365;
    }

    final int jm;
    final int jd;
    if (days < 186) {
      jm = 1 + days ~/ 31;
      jd = 1 + days % 31;
    } else {
      jm = 7 + (days - 186) ~/ 30;
      jd = 1 + (days - 186) % 30;
    }

    return JalaliDate(jy, jm, jd);
  }

  final int year;
  final int month;
  final int day;

  @override
  String toString() => '$year/$month/$day';
}
