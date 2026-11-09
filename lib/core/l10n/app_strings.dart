import 'package:grainly/features/cooker/domain/entities/cook_program.dart';

abstract class AppStrings {
  const AppStrings();

  /// Not translated.
  static const String appVersion = '1.0.0';

  // ---------------------------------------------------------------------
  // Language specific hooks
  // ---------------------------------------------------------------------

  String digits(String input);

  String weekdayShort(DateTime date);

  String dayLabel(DateTime date, DateTime now);

  String weeksAgo(int weeks);

  String greeting(String name);
  String deviceAdded(String name);
  String finishedAfter(String program, int minutes);
  String get aboutLine;

  String programName(CookProgramType type);
  String programShort(CookProgramType type);
  String programInfo(CookProgramType type);

  // ---------------------------------------------------------------------
  // Number and unit helpers shared by every language
  // ---------------------------------------------------------------------

  String integer(int value) => digits(value.toString());

  String decimal(double value, {int fractionDigits = 1}) {
    return digits(value.toStringAsFixed(fractionDigits))
        .replaceAll('.', decimalSeparator);
  }

  String minutes(int value) => '${integer(value)} $minutesUnit';

  String watts(int value) => '${integer(value)} $wattsUnit';

  String kwh(double value, {int fractionDigits = 1}) {
    return '${decimal(value, fractionDigits: fractionDigits)} $kwhUnit';
  }

  String temperature(num celsius) => '${integer(celsius.round())}°C';

  String get comma => ',';

  String dayAndTime(DateTime date, DateTime now) {
    return '${dayLabel(date, now)}$comma ${clock(date)}';
  }

  String clock(DateTime time) {
    return digits('${_two(time.hour)}:${_two(time.minute)}');
  }

  String countdown(Duration duration) {
    final total = duration.inSeconds < 0 ? 0 : duration.inSeconds;
    return digits('${_two(total ~/ 60)}:${_two(total % 60)}');
  }

  // ---------------------------------------------------------------------
  // Plain strings
  // ---------------------------------------------------------------------

  String get appName;
  String get tagline;
  String get navHome;
  String get navPrograms;
  String get navActivity;
  String get navSettings;
  String get startCooking;
  String get back;
  String get cookerOptions;
  String get cancel;
  String get save;
  String get done;
  String get great;
  String get stateOn;
  String get stateOff;
  String get welcomeBack;
  String get addDevice;
  String get energyThisMonth;
  String get quickControls;
  String get seeAll;
  String get quickStart;
  String get kitchen;
  String get riceCooker;
  String get keepWarm;
  String get ecoMode;
  String get childLock;
  String get labelAuto;
  String get labelEnergy;
  String get labelSafety;
  String get afterCooking;
  String get ecoCaption;
  String get ecoSavingValue;
  String get locked;
  String get unlocked;
  String get notifications;
  String get notifReadyTitle;
  String get notifReadyBody;
  String get notifReadyTime;
  String get notifFirmwareTitle;
  String get notifFirmwareBody;
  String get notifFirmwareTime;
  String get notifWelcomeTitle;
  String get notifWelcomeBody;
  String get notifWelcomeTime;
  String get scanning;
  String get foundDevices;
  String get alreadyConnected;
  String get readyToPair;
  String get connect;
  String get deviceProName;
  String get deviceMiniName;
  String get keepWarmInfo;
  String get ecoInfo;
  String get childLockInfo;
  String get childLockHint;
  String get mode;
  String get cookTime;
  String get dialStart;
  String get dialDone;
  String get innerTemp;
  String get power;
  String get tapToStart;
  String get tapToStop;
  String get tapToTurnOff;
  String get phaseIdle;
  String get phaseHeating;
  String get phaseCooking;
  String get phaseSteaming;
  String get phaseKeepWarm;
  String get riceReady;
  String get keepWarmOn;
  String get programsTitle;
  String get programsSubtitle;
  String get activityTitle;
  String get activitySubtitle;
  String get week;
  String get month;
  String get mealsCooked;
  String get last7Days;
  String get last4Weeks;
  String get statMeals;
  String get statEnergy;
  String get statAverage;
  String get recentActivity;
  String get noCooksYet;
  String get noCooksHint;
  String get today;
  String get yesterday;
  String get thisWeek;
  String get settingsTitle;
  String get settingsSubtitle;
  String get homeCook;
  String get editName;
  String get nameHint;
  String get defaultName;
  String get deviceName;
  String get connected;
  String get firmwareLabel;
  String get checkUpdates;
  String get checkingUpdates;
  String get upToDate;
  String get upToDateInfo;
  String get preferences;
  String get notificationsTitle;
  String get notificationsInfo;
  String get soundsTitle;
  String get soundsInfo;
  String get resetDemo;
  String get resetDemoInfo;
  String get resetConfirmTitle;
  String get resetConfirmBody;
  String get reset;
  String get demoReset;
  String get language;
  String get languageInfo;
  String get chooseLanguage;
  String get minutesUnit;
  String get wattsUnit;
  String get kwhUnit;
  String get decimalSeparator;
}

String _two(int value) => value.toString().padLeft(2, '0');
