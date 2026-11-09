import 'package:flutter_test/flutter_test.dart';
import 'package:grainly/core/l10n/app_strings_en.dart';
import 'package:grainly/core/l10n/app_strings_fa.dart';
import 'package:grainly/core/l10n/jalali.dart';
import 'package:grainly/core/l10n/persian_digits.dart';
import 'package:grainly/features/cooker/domain/entities/cook_program.dart';

String jalali(int y, int m, int d) =>
    JalaliDate.fromDateTime(DateTime(y, m, d)).toString();

void main() {
  const en = AppStringsEn();
  const fa = AppStringsFa();
  final now = DateTime(2026, 11, 8, 10, 0);

  group('Jalali calendar', () {
    test('Nowruz (1 Farvardin) falls on the right day', () {
      expect(jalali(2024, 3, 20), '1403/1/1');
      expect(jalali(2025, 3, 21), '1404/1/1');
      expect(jalali(2026, 3, 21), '1405/1/1');
      expect(jalali(2027, 3, 21), '1406/1/1');
    });

    test('last day of the year, including a leap year', () {
      expect(jalali(2025, 3, 20), '1403/12/30'); // 1403 is a leap year
      expect(jalali(2027, 3, 20), '1405/12/29');
    });

    test('dates around the app demo', () {
      expect(jalali(2026, 10, 22), '1405/7/30');
      expect(jalali(2026, 10, 23), '1405/8/1');
      expect(jalali(2026, 11, 8), '1405/8/17');
    });
  });

  group('Persian digits', () {
    test('converts only the digits', () {
      expect('Room 24°C'.toPersianDigits(), 'Room ۲۴°C');
      expect(1405.toPersianDigits(), '۱۴۰۵');
    });
  });

  group('Formatting follows the language', () {
    test('countdown', () {
      expect(en.countdown(const Duration(seconds: 83)), '01:23');
      expect(fa.countdown(const Duration(seconds: 83)), '۰۱:۲۳');
      expect(fa.countdown(const Duration(minutes: 75)), '۷۵:۰۰');
    });

    test('units and decimals', () {
      expect(en.kwh(12.34), '12.3 kWh');
      expect(fa.kwh(12.34), '۱۲٫۳ کیلووات\u200cساعت');
      expect(fa.minutes(40), '۴۰ دقیقه');
      expect(fa.watts(700), '۷۰۰ وات');
    });

    test('temperature is isolated so it never gets reordered', () {
      expect(en.temperature(98.4), '98°C');
      expect(fa.temperature(98.4), '\u2066۹۸°C\u2069');
    });

    test('dates use the Jalali calendar in Persian', () {
      expect(en.dayLabel(DateTime(2026, 10, 23), now), 'Fri 23 Oct');
      expect(fa.dayLabel(DateTime(2026, 10, 23), now), 'جمعه ۱ آبان');
      expect(fa.dayLabel(DateTime(2026, 11, 7), now), 'دیروز');
      expect(fa.dayAndTime(DateTime(2026, 11, 8, 7, 5), now), 'امروز، ۰۷:۰۵');
    });

    test('every program has a name and description in both languages', () {
      for (final type in CookProgramType.values) {
        for (final strings in [en, fa]) {
          expect(strings.programName(type).isNotEmpty, true);
          expect(strings.programShort(type).isNotEmpty, true);
          expect(strings.programInfo(type).isNotEmpty, true);
        }
      }
    });
  });
}
