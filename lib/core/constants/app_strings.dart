abstract final class AppStrings {
  // App
  static const String appName = 'Grainly';
  static const String tagline = 'Perfect rice, every time.';
  static const String appVersion = '1.0.0';

  // Navigation and shared
  static const String navHome = 'Home';
  static const String navPrograms = 'Programs';
  static const String navActivity = 'Activity';
  static const String navSettings = 'Settings';
  static const String startCooking = 'Start cooking';
  static const String back = 'Back';
  static const String cookerOptions = 'Cooker options';
  static const String cancel = 'Cancel';
  static const String save = 'Save';
  static const String done = 'Done';
  static const String great = 'Great';
  static const String minutesUnit = 'min';
  static const String stateOn = 'On';
  static const String stateOff = 'Off';

  // Home
  static String greeting(String name) => 'Hello, $name 👋';
  static const String welcomeBack = 'Welcome back to your kitchen';
  static const String addDevice = 'Add Device';
  static const String energyThisMonth = 'Energy used this month';
  static const String quickControls = 'Quick controls';
  static const String seeAll = 'See all';
  static const String quickStart = 'Quick start';
  static const String kitchen = 'Kitchen';
  static const String riceCooker = 'Rice Cooker';
  static const String keepWarm = 'Keep Warm';
  static const String ecoMode = 'Eco Mode';
  static const String childLock = 'Child Lock';
  static const String labelAuto = 'Auto';
  static const String labelEnergy = 'Energy';
  static const String labelSafety = 'Safety';
  static const String afterCooking = 'After cooking';
  static const String powerUse = 'Power use';
  static const String locked = 'Locked';
  static const String unlocked = 'Unlocked';

  // Notifications
  static const String notifications = 'Notifications';
  static const String notifReadyTitle = 'Rice is ready';
  static const String notifReadyBody = 'White Rice finished cooking';
  static const String notifReadyTime = '2h ago';
  static const String notifFirmwareTitle = 'Firmware 1.2.0 installed';
  static const String notifFirmwareBody = 'Your Grainly Pro 5L is up to date';
  static const String notifFirmwareTime = 'Yesterday';
  static const String notifWelcomeTitle = 'Welcome to Grainly';
  static const String notifWelcomeBody = 'Your cooker is connected and ready';
  static const String notifWelcomeTime = 'Mon';

  // Add device
  static const String scanning = 'Looking for cookers nearby…';
  static const String foundDevices = 'Cookers nearby';
  static const String alreadyConnected = 'Connected to this phone';
  static const String readyToPair = 'Ready to pair';
  static const String connect = 'Connect';
  static String deviceAdded(String name) => '$name connected (demo)';

  // Cooker page
  static const String keepWarmInfo = 'Hold 65°C after cooking ends';
  static const String ecoInfo = 'Uses about 15% less power';
  static const String childLockInfo = 'Locks every control on the cooker';
  static const String childLockHint =
      'Child lock is on. Turn it off to change the cooker.';
  static const String mode = 'Mode';
  static const String cookTime = 'Cook time';
  static const String dialStart = 'Start';
  static const String dialDone = 'Done';
  static const String innerTemp = 'Inner temp';
  static const String power = 'Power';
  static const String tapToStart = 'Tap to start cooking';
  static const String tapToStop = 'Tap to stop';
  static const String tapToTurnOff = 'Tap to turn off';
  static const String phaseIdle = 'Ready';
  static const String phaseHeating = 'Heating up';
  static const String phaseCooking = 'Cooking';
  static const String phaseSteaming = 'Steaming';
  static const String phaseKeepWarm = 'Keeping warm';
  static const String riceReady = 'Your rice is ready!';
  static String finishedAfter(String program, int minutes) =>
      '$program finished after $minutes min.';
  static const String keepWarmOn = 'Keep warm is on and holding 65°C.';

  // Programs
  static const String programsTitle = 'Programs';
  static const String programsSubtitle =
      'Pick the right setting for your grain';
  static const String whiteRice = 'White Rice';
  static const String whiteRiceInfo =
      'Fluffy everyday rice with a soft, tender bite.';
  static const String whiteShort = 'White';
  static const String brownRice = 'Brown Rice';
  static const String brownRiceInfo =
      'Whole grain rice with a nutty, chewy texture.';
  static const String brownShort = 'Brown';
  static const String sushiRice = 'Sushi Rice';
  static const String sushiRiceInfo =
      'Short grain rice, sticky and glossy for rolls and bowls.';
  static const String sushiShort = 'Sushi';
  static const String jasmineRice = 'Jasmine Rice';
  static const String jasmineRiceInfo =
      'Fragrant long grain rice with a light floral aroma.';
  static const String jasmineShort = 'Jasmine';
  static const String porridge = 'Porridge';
  static const String porridgeInfo =
      'Slow cooked until silky, warm and comforting.';
  static const String porridgeShort = 'Porridge';
  static const String steam = 'Steam';
  static const String steamInfo =
      'Gentle steam for vegetables, fish and dumplings.';
  static const String steamShort = 'Steam';

  // Activity
  static const String activityTitle = 'Activity';
  static const String activitySubtitle = 'How your cooker has been doing';
  static const String week = 'Week';
  static const String month = 'Month';
  static const String mealsCooked = 'Meals cooked';
  static const String last7Days = 'Last 7 days';
  static const String last4Weeks = 'Last 4 weeks';
  static const String statMeals = 'Meals';
  static const String statEnergy = 'kWh used';
  static const String statAverage = 'Avg. min';
  static const String recentActivity = 'Recent activity';
  static const String noCooksYet = 'No cooks yet';
  static const String noCooksHint = 'Start a program and it will show up here.';
  static const String today = 'Today';
  static const String yesterday = 'Yesterday';
  static const String thisWeek = 'This week';

  // Settings
  static const String settingsTitle = 'Settings';
  static const String settingsSubtitle = 'Your profile, cooker and preferences';
  static const String homeCook = 'Home cook';
  static const String editName = 'Edit name';
  static const String nameHint = 'Your name';
  static const String deviceName = 'Kitchen cooker';
  static const String deviceModel = 'Grainly Pro 5L';
  static const String connected = 'Connected';
  static const String firmwareLabel = 'Firmware 1.2.0';
  static const String checkUpdates = 'Check for updates';
  static const String checkingUpdates = 'Checking for updates…';
  static const String upToDate = 'You’re up to date';
  static const String upToDateInfo =
      'Your Grainly Pro 5L is running the latest firmware.';
  static const String preferences = 'Preferences';
  static const String notificationsTitle = 'Notifications';
  static const String notificationsInfo = 'Get alerted when your rice is ready';
  static const String soundsTitle = 'Cooking sounds';
  static const String soundsInfo = 'Play a chime when cooking ends';
  static const String resetDemo = 'Reset demo data';
  static const String resetDemoInfo = 'Restore the sample cooking history';
  static const String resetConfirmTitle = 'Reset demo data?';
  static const String resetConfirmBody =
      'Your cooking history goes back to the sample data.';
  static const String reset = 'Reset';
  static const String demoReset = 'Demo data restored';
  static const String aboutLine =
      'Grainly $appVersion. A student project, the cooker is simulated.';
}
