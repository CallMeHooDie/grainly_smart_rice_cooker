import 'package:grainly/core/l10n/app_strings.dart';
import 'package:grainly/core/utils/formatters.dart';
import 'package:grainly/features/cooker/domain/entities/cook_program.dart';

class AppStringsEn extends AppStrings {
  const AppStringsEn();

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

  @override
  String digits(String input) => input;

  @override
  String weekdayShort(DateTime date) => _weekdays[date.weekday - 1];

  @override
  String dayLabel(DateTime date, DateTime now) {
    final diff = Formatters.daysBetween(date, now);
    if (diff == 0) return today;
    if (diff == 1) return yesterday;
    return '${weekdayShort(date)} ${date.day} ${_months[date.month - 1]}';
  }

  @override
  String weeksAgo(int weeks) => '${weeks}w ago';

  @override
  String greeting(String name) => 'Hello, $name 👋';

  @override
  String deviceAdded(String name) => '$name connected (demo)';

  @override
  String finishedAfter(String program, int minutes) =>
      '$program finished after $minutes min.';

  @override
  String get aboutLine =>
      'Grainly ${AppStrings.appVersion}. A student project, the cooker is simulated.';

  @override
  String programName(CookProgramType type) => switch (type) {
        CookProgramType.white => 'White Rice',
        CookProgramType.brown => 'Brown Rice',
        CookProgramType.sushi => 'Sushi Rice',
        CookProgramType.jasmine => 'Jasmine Rice',
        CookProgramType.porridge => 'Porridge',
        CookProgramType.steam => 'Steam',
      };

  @override
  String programShort(CookProgramType type) => switch (type) {
        CookProgramType.white => 'White',
        CookProgramType.brown => 'Brown',
        CookProgramType.sushi => 'Sushi',
        CookProgramType.jasmine => 'Jasmine',
        CookProgramType.porridge => 'Porridge',
        CookProgramType.steam => 'Steam',
      };

  @override
  String programInfo(CookProgramType type) => switch (type) {
        CookProgramType.white =>
          'Fluffy everyday rice with a soft, tender bite.',
        CookProgramType.brown =>
          'Whole grain rice with a nutty, chewy texture.',
        CookProgramType.sushi =>
          'Short grain rice, sticky and glossy for rolls and bowls.',
        CookProgramType.jasmine =>
          'Fragrant long grain rice with a light floral aroma.',
        CookProgramType.porridge =>
          'Slow cooked until silky, warm and comforting.',
        CookProgramType.steam =>
          'Gentle steam for vegetables, fish and dumplings.',
      };

  @override
  String get appName => 'Grainly';

  @override
  String get tagline => 'Perfect rice, every time.';

  @override
  String get navHome => 'Home';

  @override
  String get navPrograms => 'Programs';

  @override
  String get navActivity => 'Activity';

  @override
  String get navSettings => 'Settings';

  @override
  String get startCooking => 'Start cooking';

  @override
  String get back => 'Back';

  @override
  String get cookerOptions => 'Cooker options';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get done => 'Done';

  @override
  String get great => 'Great';

  @override
  String get stateOn => 'On';

  @override
  String get stateOff => 'Off';

  @override
  String get welcomeBack => 'Welcome back to your kitchen';

  @override
  String get addDevice => 'Add Device';

  @override
  String get energyThisMonth => 'Energy used this month';

  @override
  String get quickControls => 'Quick controls';

  @override
  String get seeAll => 'See all';

  @override
  String get quickStart => 'Quick start';

  @override
  String get kitchen => 'Kitchen';

  @override
  String get riceCooker => 'Rice Cooker';

  @override
  String get keepWarm => 'Keep Warm';

  @override
  String get ecoMode => 'Eco Mode';

  @override
  String get childLock => 'Child Lock';

  @override
  String get labelAuto => 'Auto';

  @override
  String get labelEnergy => 'Energy';

  @override
  String get labelSafety => 'Safety';

  @override
  String get afterCooking => 'After cooking';

  @override
  String get ecoCaption => 'Power use';

  @override
  String get ecoSavingValue => '-15%';

  @override
  String get locked => 'Locked';

  @override
  String get unlocked => 'Unlocked';

  @override
  String get notifications => 'Notifications';

  @override
  String get notifReadyTitle => 'Rice is ready';

  @override
  String get notifReadyBody => 'White Rice finished cooking';

  @override
  String get notifReadyTime => '2h ago';

  @override
  String get notifFirmwareTitle => 'Firmware 1.2.0 installed';

  @override
  String get notifFirmwareBody => 'Your Grainly Pro 5L is up to date';

  @override
  String get notifFirmwareTime => 'Yesterday';

  @override
  String get notifWelcomeTitle => 'Welcome to Grainly';

  @override
  String get notifWelcomeBody => 'Your cooker is connected and ready';

  @override
  String get notifWelcomeTime => 'Mon';

  @override
  String get scanning => 'Looking for cookers nearby…';

  @override
  String get foundDevices => 'Cookers nearby';

  @override
  String get alreadyConnected => 'Connected to this phone';

  @override
  String get readyToPair => 'Ready to pair';

  @override
  String get connect => 'Connect';

  @override
  String get deviceProName => 'Grainly Pro 5L';

  @override
  String get deviceMiniName => 'Grainly Mini 3L';

  @override
  String get keepWarmInfo => 'Hold 65°C after cooking ends';

  @override
  String get ecoInfo => 'Uses about 15% less power';

  @override
  String get childLockInfo => 'Locks every control on the cooker';

  @override
  String get childLockHint =>
      'Child lock is on. Turn it off to change the cooker.';

  @override
  String get mode => 'Mode';

  @override
  String get cookTime => 'Cook time';

  @override
  String get dialStart => 'Start';

  @override
  String get dialDone => 'Done';

  @override
  String get innerTemp => 'Inner temp';

  @override
  String get power => 'Power';

  @override
  String get tapToStart => 'Tap to start cooking';

  @override
  String get tapToStop => 'Tap to stop';

  @override
  String get tapToTurnOff => 'Tap to turn off';

  @override
  String get phaseIdle => 'Ready';

  @override
  String get phaseHeating => 'Heating up';

  @override
  String get phaseCooking => 'Cooking';

  @override
  String get phaseSteaming => 'Steaming';

  @override
  String get phaseKeepWarm => 'Keeping warm';

  @override
  String get riceReady => 'Your rice is ready!';

  @override
  String get keepWarmOn => 'Keep warm is on and holding 65°C.';

  @override
  String get programsTitle => 'Programs';

  @override
  String get programsSubtitle => 'Pick the right setting for your grain';

  @override
  String get activityTitle => 'Activity';

  @override
  String get activitySubtitle => 'How your cooker has been doing';

  @override
  String get week => 'Week';

  @override
  String get month => 'Month';

  @override
  String get mealsCooked => 'Meals cooked';

  @override
  String get last7Days => 'Last 7 days';

  @override
  String get last4Weeks => 'Last 4 weeks';

  @override
  String get statMeals => 'Meals';

  @override
  String get statEnergy => 'kWh used';

  @override
  String get statAverage => 'Avg. min';

  @override
  String get recentActivity => 'Recent activity';

  @override
  String get noCooksYet => 'No cooks yet';

  @override
  String get noCooksHint => 'Start a program and it will show up here.';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get thisWeek => 'This week';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsSubtitle => 'Your profile, cooker and preferences';

  @override
  String get homeCook => 'Home cook';

  @override
  String get editName => 'Edit name';

  @override
  String get nameHint => 'Your name';

  @override
  String get defaultName => 'Hossein';

  @override
  String get deviceName => 'Kitchen cooker';

  @override
  String get connected => 'Connected';

  @override
  String get firmwareLabel => 'Firmware 1.2.0';

  @override
  String get checkUpdates => 'Check for updates';

  @override
  String get checkingUpdates => 'Checking for updates…';

  @override
  String get upToDate => 'You’re up to date';

  @override
  String get upToDateInfo =>
      'Your Grainly Pro 5L is running the latest firmware.';

  @override
  String get preferences => 'Preferences';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsInfo => 'Get alerted when your rice is ready';

  @override
  String get soundsTitle => 'Cooking sounds';

  @override
  String get soundsInfo => 'Play a chime when cooking ends';

  @override
  String get resetDemo => 'Reset demo data';

  @override
  String get resetDemoInfo => 'Restore the sample cooking history';

  @override
  String get resetConfirmTitle => 'Reset demo data?';

  @override
  String get resetConfirmBody =>
      'Your cooking history goes back to the sample data.';

  @override
  String get reset => 'Reset';

  @override
  String get demoReset => 'Demo data restored';

  @override
  String get language => 'Language';

  @override
  String get languageInfo => 'Choose the language of the app';

  @override
  String get chooseLanguage => 'Choose language';

  @override
  String get minutesUnit => 'min';

  @override
  String get wattsUnit => 'W';

  @override
  String get kwhUnit => 'kWh';

  @override
  String get decimalSeparator => '.';
}
