import 'package:grainly/core/l10n/app_strings.dart';
import 'package:grainly/core/l10n/jalali.dart';
import 'package:grainly/core/l10n/persian_digits.dart';
import 'package:grainly/core/utils/formatters.dart';
import 'package:grainly/features/cooker/domain/entities/cook_program.dart';

/// Persian (Farsi). Uses Persian digits and the Solar Hijri (Jalali) calendar.
class AppStringsFa extends AppStrings {
  const AppStringsFa();

  /// Left-to-right isolate, keeps `۹۸°C` from being reordered in an RTL line.
  static const String _lri = '\u2066';
  static const String _pdi = '\u2069';

  /// Dart's weekday: Monday is 1, Sunday is 7.
  static const List<String> _weekdaysShort = [
    'د',
    'س',
    'چ',
    'پ',
    'ج',
    'ش',
    'ی',
  ];

  static const List<String> _weekdaysFull = [
    'دوشنبه',
    'سه‌شنبه',
    'چهارشنبه',
    'پنجشنبه',
    'جمعه',
    'شنبه',
    'یکشنبه',
  ];

  static const List<String> _months = [
    'فروردین',
    'اردیبهشت',
    'خرداد',
    'تیر',
    'مرداد',
    'شهریور',
    'مهر',
    'آبان',
    'آذر',
    'دی',
    'بهمن',
    'اسفند',
  ];

  @override
  String digits(String input) => input.toPersianDigits();

  @override
  String get comma => '،';

  @override
  String temperature(num celsius) => '$_lri${super.temperature(celsius)}$_pdi';

  @override
  String weekdayShort(DateTime date) => _weekdaysShort[date.weekday - 1];

  @override
  String dayLabel(DateTime date, DateTime now) {
    final diff = Formatters.daysBetween(date, now);
    if (diff == 0) return today;
    if (diff == 1) return yesterday;
    final jalali = JalaliDate.fromDateTime(date);
    return '${_weekdaysFull[date.weekday - 1]} '
        '${integer(jalali.day)} ${_months[jalali.month - 1]}';
  }

  @override
  String weeksAgo(int weeks) => '${integer(weeks)} هفته پیش';

  @override
  String greeting(String name) => 'سلام $name 👋';

  @override
  String deviceAdded(String name) => '$name متصل شد (نمایشی)';

  @override
  String finishedAfter(String program, int minutes) =>
      'پخت $program پس از ${integer(minutes)} دقیقه تمام شد.';

  @override
  String get aboutLine =>
      'گرینلی نسخه ${digits(AppStrings.appVersion)}. پروژه دانشجویی؛ پلوپز شبیه‌سازی شده است.';

  @override
  String programName(CookProgramType type) => switch (type) {
        CookProgramType.white => 'برنج سفید',
        CookProgramType.brown => 'برنج قهوه‌ای',
        CookProgramType.sushi => 'برنج سوشی',
        CookProgramType.jasmine => 'برنج جاسمین',
        CookProgramType.porridge => 'شله',
        CookProgramType.steam => 'بخارپز',
      };

  @override
  String programShort(CookProgramType type) => switch (type) {
        CookProgramType.white => 'سفید',
        CookProgramType.brown => 'قهوه‌ای',
        CookProgramType.sushi => 'سوشی',
        CookProgramType.jasmine => 'جاسمین',
        CookProgramType.porridge => 'شله',
        CookProgramType.steam => 'بخارپز',
      };

  @override
  String programInfo(CookProgramType type) => switch (type) {
        CookProgramType.white => 'برنج پفکرده و نرم برای مصرف هر روز.',
        CookProgramType.brown => 'برنج کامل با طعم دانه‌ای و بافت جویدنی.',
        CookProgramType.sushi =>
          'دانه‌کوتاه، چسبنده و براق؛ مناسب سوشی و کاسه‌های برنج.',
        CookProgramType.jasmine =>
          'برنج دانه‌بلند و خوش‌عطر با رایحه‌ای گلی و ملایم.',
        CookProgramType.porridge =>
          'آهسته پخته می‌شود تا نرم، لطیف و دلچسب شود.',
        CookProgramType.steam =>
          'بخار ملایم برای سبزیجات، ماهی و غذاهای بخارپز.',
      };

  @override
  String get appName => 'گرینلی';

  @override
  String get tagline => 'برنج عالی، هر بار.';

  @override
  String get navHome => 'خانه';

  @override
  String get navPrograms => 'برنامه‌ها';

  @override
  String get navActivity => 'فعالیت';

  @override
  String get navSettings => 'تنظیمات';

  @override
  String get startCooking => 'شروع پخت';

  @override
  String get back => 'بازگشت';

  @override
  String get cookerOptions => 'گزینه‌های پلوپز';

  @override
  String get cancel => 'انصراف';

  @override
  String get save => 'ذخیره';

  @override
  String get done => 'تمام';

  @override
  String get great => 'عالی';

  @override
  String get stateOn => 'روشن';

  @override
  String get stateOff => 'خاموش';

  @override
  String get welcomeBack => 'به آشپزخانه‌تان خوش آمدید';

  @override
  String get addDevice => 'افزودن دستگاه';

  @override
  String get energyThisMonth => 'مصرف برق این ماه';

  @override
  String get quickControls => 'کنترل سریع';

  @override
  String get seeAll => 'مشاهده همه';

  @override
  String get quickStart => 'شروع سریع';

  @override
  String get kitchen => 'آشپزخانه';

  @override
  String get riceCooker => 'پلوپز';

  @override
  String get keepWarm => 'گرم‌نگهداری';

  @override
  String get ecoMode => 'حالت اقتصادی';

  @override
  String get childLock => 'قفل کودک';

  @override
  String get labelAuto => 'خودکار';

  @override
  String get labelEnergy => 'انرژی';

  @override
  String get labelSafety => 'ایمنی';

  @override
  String get afterCooking => 'بعد از پخت';

  @override
  String get ecoCaption => 'کاهش مصرف';

  @override
  String get ecoSavingValue => '۱۵٪';

  @override
  String get locked => 'قفل است';

  @override
  String get unlocked => 'باز است';

  @override
  String get notifications => 'اعلان‌ها';

  @override
  String get notifReadyTitle => 'برنج آماده است';

  @override
  String get notifReadyBody => 'پخت برنج سفید تمام شد';

  @override
  String get notifReadyTime => '۲ ساعت پیش';

  @override
  String get notifFirmwareTitle => 'نرم‌افزار ۱.۲.۰ نصب شد';

  @override
  String get notifFirmwareBody => 'پلوپز گرینلی پرو شما به‌روز است';

  @override
  String get notifFirmwareTime => 'دیروز';

  @override
  String get notifWelcomeTitle => 'به گرینلی خوش آمدید';

  @override
  String get notifWelcomeBody => 'پلوپز شما متصل و آماده است';

  @override
  String get notifWelcomeTime => 'دوشنبه';

  @override
  String get scanning => 'در حال جست‌وجوی پلوپزهای اطراف…';

  @override
  String get foundDevices => 'پلوپزهای اطراف';

  @override
  String get alreadyConnected => 'به این گوشی متصل است';

  @override
  String get readyToPair => 'آماده اتصال';

  @override
  String get connect => 'اتصال';

  @override
  String get deviceProName => 'گرینلی پرو ۵ لیتری';

  @override
  String get deviceMiniName => 'گرینلی مینی ۳ لیتری';

  @override
  String get keepWarmInfo => 'نگه‌داشتن دمای ۶۵ درجه پس از پایان پخت';

  @override
  String get ecoInfo => 'حدود ۱۵ درصد برق کمتر مصرف می‌کند';

  @override
  String get childLockInfo => 'همه کنترل‌های پلوپز را قفل می‌کند';

  @override
  String get childLockHint =>
      'قفل کودک روشن است. برای تغییر تنظیمات آن را خاموش کنید.';

  @override
  String get mode => 'حالت';

  @override
  String get cookTime => 'زمان پخت';

  @override
  String get dialStart => 'شروع';

  @override
  String get dialDone => 'پایان';

  @override
  String get innerTemp => 'دمای داخل';

  @override
  String get power => 'توان';

  @override
  String get tapToStart => 'برای شروع پخت بزنید';

  @override
  String get tapToStop => 'برای توقف بزنید';

  @override
  String get tapToTurnOff => 'برای خاموش کردن بزنید';

  @override
  String get phaseIdle => 'آماده';

  @override
  String get phaseHeating => 'گرم شدن';

  @override
  String get phaseCooking => 'در حال پخت';

  @override
  String get phaseSteaming => 'بخارپز';

  @override
  String get phaseKeepWarm => 'گرم‌نگهداری';

  @override
  String get riceReady => 'برنج شما آماده است!';

  @override
  String get keepWarmOn => 'گرم‌نگهداری روشن است و دما روی ۶۵ درجه می‌ماند.';

  @override
  String get programsTitle => 'برنامه‌ها';

  @override
  String get programsSubtitle => 'تنظیم مناسب برنج خود را انتخاب کنید';

  @override
  String get activityTitle => 'فعالیت';

  @override
  String get activitySubtitle => 'عملکرد پلوپز شما';

  @override
  String get week => 'هفته';

  @override
  String get month => 'ماه';

  @override
  String get mealsCooked => 'وعده‌های پخته‌شده';

  @override
  String get last7Days => '۷ روز گذشته';

  @override
  String get last4Weeks => '۴ هفته گذشته';

  @override
  String get statMeals => 'وعده';

  @override
  String get statEnergy => 'کیلووات‌ساعت';

  @override
  String get statAverage => 'میانگین دقیقه';

  @override
  String get recentActivity => 'فعالیت‌های اخیر';

  @override
  String get noCooksYet => 'هنوز پختی ثبت نشده';

  @override
  String get noCooksHint => 'یک برنامه را شروع کنید تا اینجا نمایش داده شود.';

  @override
  String get today => 'امروز';

  @override
  String get yesterday => 'دیروز';

  @override
  String get thisWeek => 'این هفته';

  @override
  String get settingsTitle => 'تنظیمات';

  @override
  String get settingsSubtitle => 'پروفایل، دستگاه و ترجیحات شما';

  @override
  String get homeCook => 'آشپز خانگی';

  @override
  String get editName => 'ویرایش نام';

  @override
  String get nameHint => 'نام شما';

  @override
  String get defaultName => 'حسین';

  @override
  String get deviceName => 'پلوپز آشپزخانه';

  @override
  String get connected => 'متصل';

  @override
  String get firmwareLabel => 'نرم‌افزار دستگاه ۱.۲.۰';

  @override
  String get checkUpdates => 'بررسی به‌روزرسانی';

  @override
  String get checkingUpdates => 'در حال بررسی به‌روزرسانی…';

  @override
  String get upToDate => 'نرم‌افزار شما به‌روز است';

  @override
  String get upToDateInfo => 'پلوپز گرینلی پرو شما آخرین نسخه را دارد.';

  @override
  String get preferences => 'ترجیحات';

  @override
  String get notificationsTitle => 'اعلان‌ها';

  @override
  String get notificationsInfo => 'وقتی برنج آماده شد مطلع شوید';

  @override
  String get soundsTitle => 'صدای پخت';

  @override
  String get soundsInfo => 'هنگام پایان پخت صدا پخش شود';

  @override
  String get resetDemo => 'بازنشانی داده‌های نمایشی';

  @override
  String get resetDemoInfo => 'بازگرداندن سابقه پخت نمونه';

  @override
  String get resetConfirmTitle => 'داده‌های نمایشی بازنشانی شود؟';

  @override
  String get resetConfirmBody => 'سابقه پخت شما به داده‌های نمونه برمی‌گردد.';

  @override
  String get reset => 'بازنشانی';

  @override
  String get demoReset => 'داده‌های نمایشی بازگردانده شد';

  @override
  String get language => 'زبان';

  @override
  String get languageInfo => 'زبان برنامه را انتخاب کنید';

  @override
  String get chooseLanguage => 'انتخاب زبان';

  @override
  String get minutesUnit => 'دقیقه';

  @override
  String get wattsUnit => 'وات';

  @override
  String get kwhUnit => 'کیلووات‌ساعت';

  @override
  String get decimalSeparator => '٫';
}
