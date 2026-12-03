// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Tidy Nook';

  @override
  String get daily => 'Daily box';

  @override
  String get dailyReady => 'Today\'s box is waiting for you';

  @override
  String get dailyDone => 'Done · New box tomorrow';

  @override
  String get open => 'Open';

  @override
  String streak(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n-day streak',
      one: '1-day streak',
    );
    return '$_temp0';
  }

  @override
  String get dailyWin => 'Daily box done!';

  @override
  String nextReward(String item, int a, int b) {
    return 'Next reward: $item · $a/$b';
  }

  @override
  String newFriend(String item) {
    return 'New in your home: $item';
  }

  @override
  String get allRewards => 'You collected every reward';

  @override
  String dailyTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n daily boxes in total',
      one: '1 daily box in total',
    );
    return '$_temp0';
  }

  @override
  String get level => 'Level';

  @override
  String get hint => 'Hint';

  @override
  String get next => 'Next level';

  @override
  String get sound => 'Sound';

  @override
  String get home => 'Home';

  @override
  String get seeHouse => 'See home';

  @override
  String get tut => 'Drag each item to its spot';

  @override
  String get note => 'No timers · No fail';

  @override
  String get sub => 'One more box unpacked';

  @override
  String get newItem => 'New for your home';

  @override
  String get hEye => 'Your new home';

  @override
  String hTitle(int d, int n) {
    return '$d/$n boxes unpacked';
  }

  @override
  String get hAll => 'Home is ready. Welcome in!';

  @override
  String cont(int n) {
    return 'Continue · Level $n';
  }

  @override
  String get again => 'Play again';

  @override
  String get support => 'Support';

  @override
  String get settings => 'Settings';

  @override
  String get language => 'Language';

  @override
  String get soundLbl => 'Sound effects';

  @override
  String get reset => 'Reset progress';

  @override
  String get resetBtn => 'Reset';

  @override
  String get resetQ =>
      'All levels and your home will start over. Are you sure?';

  @override
  String get cancel => 'Cancel';

  @override
  String get copy => 'Copy';

  @override
  String get copied => 'Copied';

  @override
  String get close => 'Close';

  @override
  String get tapOpen => 'Tap to open';

  @override
  String get style => 'Pick a style';

  @override
  String styleN(int n) {
    return 'Style $n';
  }

  @override
  String get houseTip => 'Tap furniture to change its color';

  @override
  String roomDone(String room) {
    return '$room complete!';
  }

  @override
  String get ver => 'Version 1.3.0';

  @override
  String get levelName0 => 'Egg Carton';

  @override
  String get levelName1 => 'Pencil Case';

  @override
  String get levelName2 => 'Sock Drawer';

  @override
  String get levelName3 => 'Cutlery Drawer';

  @override
  String get levelName4 => 'Bookshelf';

  @override
  String get levelName5 => 'Makeup Bag';

  @override
  String get levelName6 => 'Spice Rack';

  @override
  String get levelName7 => 'Fridge Door';

  @override
  String get levelName8 => 'Toolbox';

  @override
  String get levelName9 => 'Holiday Suitcase';

  @override
  String get levelName10 => 'Bathroom Cabinet';

  @override
  String get levelName11 => 'Towel Shelf';

  @override
  String get levelName12 => 'Toy Box';

  @override
  String get levelName13 => 'Shoe Rack';

  @override
  String get levelName14 => 'School Bag';

  @override
  String get levelName15 => 'Jewelry Box';

  @override
  String get levelName16 => 'Paint Set';

  @override
  String get levelName17 => 'Wardrobe';

  @override
  String get levelName18 => 'Sewing Box';

  @override
  String get levelName19 => 'Yarn Basket';

  @override
  String get levelName20 => 'Button Tin';

  @override
  String get levelName21 => 'Record Crate';

  @override
  String get levelName22 => 'Tea Caddy';

  @override
  String get levelName23 => 'Desk Organizer';

  @override
  String get levelName24 => 'Picnic Basket';

  @override
  String get levelName25 => 'Grill Tray';

  @override
  String get levelName26 => 'Beach Bag';

  @override
  String get levelName27 => 'Seed Box';

  @override
  String get levelName28 => 'Potting Bench';

  @override
  String get levelName29 => 'Fruit Crate';

  @override
  String get decorName0 => 'Potted plant';

  @override
  String get decorName1 => 'Floor lamp';

  @override
  String get decorName2 => 'Rug';

  @override
  String get decorName3 => 'Wall clock';

  @override
  String get decorName4 => 'Painting';

  @override
  String get decorName5 => 'Bed';

  @override
  String get decorName6 => 'Pendant lamp';

  @override
  String get decorName7 => 'Kitchen table';

  @override
  String get decorName8 => 'Armchair';

  @override
  String get decorName9 => 'Curtained window';

  @override
  String get decorName10 => 'Bathtub';

  @override
  String get decorName11 => 'Mirror';

  @override
  String get decorName12 => 'Play tent';

  @override
  String get decorName13 => 'Pouf';

  @override
  String get decorName14 => 'Kids\' bed';

  @override
  String get decorName15 => 'Full-length mirror';

  @override
  String get decorName16 => 'Star garland';

  @override
  String get decorName17 => 'Clothes rack';

  @override
  String get decorName18 => 'Sewing table';

  @override
  String get decorName19 => 'Rocking chair';

  @override
  String get decorName20 => 'Easel';

  @override
  String get decorName21 => 'Record player';

  @override
  String get decorName22 => 'Beanbag';

  @override
  String get decorName23 => 'Bookcase';

  @override
  String get decorName24 => 'Garden table';

  @override
  String get decorName25 => 'String lights';

  @override
  String get decorName26 => 'Hammock';

  @override
  String get decorName27 => 'Raised flower bed';

  @override
  String get decorName28 => 'Birdhouse';

  @override
  String get decorName29 => 'Apple tree';

  @override
  String get roomName0 => 'Kitchen';

  @override
  String get roomName1 => 'Study';

  @override
  String get roomName2 => 'Bedroom';

  @override
  String get roomName3 => 'Bathroom';

  @override
  String get roomName4 => 'Kids\' Room';

  @override
  String get roomName5 => 'Dressing Room';

  @override
  String get roomName6 => 'Attic Studio';

  @override
  String get roomName7 => 'Reading Nook';

  @override
  String get roomName8 => 'Patio';

  @override
  String get roomName9 => 'Garden';

  @override
  String get winTitle0 => 'Spotless!';

  @override
  String get winTitle1 => 'So neat!';

  @override
  String get winTitle2 => 'Just right!';

  @override
  String get petName0 => 'Cat';

  @override
  String get petName1 => 'Fishbowl';

  @override
  String get petName2 => 'Flower garden';

  @override
  String get petName3 => 'Bunny';

  @override
  String get petName4 => 'Songbird';

  @override
  String get petName5 => 'Puppy';

  @override
  String get dailyTheme0 => 'Surprise Box';

  @override
  String get dailyTheme1 => 'Treasure Chest';

  @override
  String get dailyTheme2 => 'Odds and Ends';

  @override
  String get dailyTheme3 => 'Junk Drawer';

  @override
  String get dailyTheme4 => 'Craft Box';

  @override
  String get bonusTitle => 'Bonus boxes';

  @override
  String get bonusLocked => 'Finish 12 levels to unlock bonus boxes';

  @override
  String bonusBoxN(int n) {
    return 'Bonus box $n';
  }

  @override
  String bonusProgress(int a, int b) {
    return '$a/$b to a new style';
  }

  @override
  String get bonusPlay => 'Play';

  @override
  String newStyleFor(String item) {
    return 'New style for the $item!';
  }

  @override
  String get mysteryTip => 'Mystery box: only the shapes are shown';

  @override
  String get surpriseTitle => 'Surprise box';

  @override
  String get surpriseText =>
      'Watch a short ad to unlock a third style for this piece.';

  @override
  String get surpriseGot => 'Third style unlocked!';

  @override
  String get watchAd => 'Watch ad';

  @override
  String get noThanks => 'No thanks';

  @override
  String get adNotReady => 'No ad available right now. Please try again later.';

  @override
  String get streakSaveTitle => 'Keep your streak';

  @override
  String streakSaveText(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'You missed a day. Watch a short ad to keep your $n-day streak.',
      one: 'You missed a day. Watch a short ad to keep your 1-day streak.',
    );
    return '$_temp0';
  }

  @override
  String get streakSaved => 'Streak saved!';

  @override
  String get shop => 'Shop';

  @override
  String get removeAds => 'Remove ads';

  @override
  String get removeAdsText =>
      'One-time purchase. No ads between levels and unlimited hints.';

  @override
  String get supporterPack => 'Supporter Pack';

  @override
  String get supporterText =>
      'No ads, unlimited hints, a third style for every piece and a puppy for your home.';

  @override
  String get restorePurchases => 'Restore purchases';

  @override
  String get purchaseThanks => 'Thank you for your support!';

  @override
  String get purchasePending => 'Your purchase is pending.';

  @override
  String get purchaseFailed => 'The purchase did not go through.';

  @override
  String get purchasesRestored => 'Purchases restored.';

  @override
  String get owned => 'Owned';

  @override
  String get buy => 'Buy';

  @override
  String buyFor(String price) {
    return 'Buy for $price';
  }

  @override
  String get privacyChoices => 'Privacy choices';

  @override
  String get vibration => 'Vibration';

  @override
  String get reminder => 'Daily reminder';

  @override
  String get reminderText => 'Remind me about the daily box at 7 pm';

  @override
  String get reminderAsk => 'Want a reminder when a new daily box is ready?';

  @override
  String get reminderYes => 'Remind me';

  @override
  String get notifTitle => 'Your daily box is ready';

  @override
  String get notifBody => 'A new box is waiting to be tidied.';

  @override
  String hintsLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n free hints left today',
      one: '1 free hint left today',
      zero: 'No free hints left today',
    );
    return '$_temp0';
  }

  @override
  String get hintAdText =>
      'No free hints left today. Watch a short ad for one more hint?';

  @override
  String get hintsUnlimited => 'Unlimited hints';

  @override
  String get adLabel => 'Advertisement';

  @override
  String get levelName30 => 'Laundry Basket';

  @override
  String get levelName31 => 'Ironing Kit';

  @override
  String get levelName32 => 'Peg Bag';

  @override
  String get levelName33 => 'Cleaning Caddy';

  @override
  String get levelName34 => 'Linen Cupboard';

  @override
  String get levelName35 => 'Candle Box';

  @override
  String get levelName36 => 'Game Night';

  @override
  String get levelName37 => 'Lantern Shelf';

  @override
  String get levelName38 => 'Bird Feeder Kit';

  @override
  String get levelName39 => 'Stargazing Box';

  @override
  String get levelName40 => 'Seedling Tray';

  @override
  String get levelName41 => 'Herb Box';

  @override
  String get levelName42 => 'Mushroom Basket';

  @override
  String get levelName43 => 'Flower Crate';

  @override
  String get levelName44 => 'Harvest Basket';

  @override
  String get decorName30 => 'Washing machine';

  @override
  String get decorName31 => 'Ironing board';

  @override
  String get decorName32 => 'Drying rack';

  @override
  String get decorName33 => 'Cleaning shelf';

  @override
  String get decorName34 => 'Clothesline';

  @override
  String get decorName35 => 'Hanging lantern';

  @override
  String get decorName36 => 'Bistro set';

  @override
  String get decorName37 => 'Potted palm';

  @override
  String get decorName38 => 'Bird feeder';

  @override
  String get decorName39 => 'Telescope';

  @override
  String get decorName40 => 'Seedling shelf';

  @override
  String get decorName41 => 'Herb planter';

  @override
  String get decorName42 => 'Wheelbarrow';

  @override
  String get decorName43 => 'Flower buckets';

  @override
  String get decorName44 => 'Hanging fern';

  @override
  String get roomName10 => 'Laundry Room';

  @override
  String get roomName11 => 'Balcony';

  @override
  String get roomName12 => 'Greenhouse';

  @override
  String get winterLevelName0 => 'Mitten Basket';

  @override
  String get winterLevelName1 => 'Ornament Box';

  @override
  String get winterLevelName2 => 'Cookie Tin';

  @override
  String get winterLevelName3 => 'Cocoa Tray';

  @override
  String get winterLevelName4 => 'Gift Wrap Box';

  @override
  String get winterLevelName5 => 'Pinecone Basket';

  @override
  String get winterLevelName6 => 'Snow Globe Shelf';

  @override
  String get chestDecorName0 => 'Garden gnome';

  @override
  String get chestDecorName1 => 'Birdbath';

  @override
  String get chestDecorName2 => 'Window flower box';

  @override
  String get chestDecorName3 => 'Lantern post';

  @override
  String get chapter3 => 'Chapter 3';

  @override
  String get drawerTip => 'Drawer: fill the outside first, then it opens';

  @override
  String drawerLeft(int n) {
    return '$n more to open';
  }

  @override
  String get tasksTitle => 'Daily tasks';

  @override
  String get tasksSubtitle => 'Three small things for today';

  @override
  String tasksProgress(int a, int b) {
    return '$a/$b done today';
  }

  @override
  String get taskLabelDone => 'Done';

  @override
  String taskTextBoxes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Finish $n boxes',
      one: 'Finish 1 box',
    );
    return '$_temp0';
  }

  @override
  String get taskTextNewLevel => 'Finish a new level';

  @override
  String get taskTextDaily => 'Finish the daily box';

  @override
  String get taskTextBonus => 'Finish a bonus box';

  @override
  String get taskTextStyle => 'Change a style in your house';

  @override
  String get taskTextHint => 'Use a hint';

  @override
  String get taskTextMystery => 'Finish a mystery box';

  @override
  String get taskTextReplay => 'Play a finished level again';

  @override
  String get taskTextDrawer => 'Finish a box with a drawer';

  @override
  String get taskTextWinter => 'Finish a winter box';

  @override
  String taskProgress(int a, int b) {
    return '$a/$b';
  }

  @override
  String get taskReward => '+1 hint';

  @override
  String get taskDone => 'Task done! +1 hint';

  @override
  String get tasksAllDone => 'All tasks done. See you tomorrow!';

  @override
  String get taskDoubleTitle => 'Double your hint';

  @override
  String get taskDoubleText =>
      'Watch a short ad to get one more hint for this task.';

  @override
  String get taskDoubled => 'Hint doubled!';

  @override
  String get chestTitle => 'Task chest';

  @override
  String chestProgress(int a, int b) {
    return '$a/$b days';
  }

  @override
  String get chestHint => 'Finish all three tasks on a day to fill one step.';

  @override
  String get chestReady => 'Your task chest is full!';

  @override
  String get chestOpen => 'Open';

  @override
  String chestGotDecor(String item) {
    return 'New decoration: $item!';
  }

  @override
  String chestGotHints(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n hints for you!',
      one: '1 hint for you!',
    );
    return '$_temp0';
  }

  @override
  String get winterTitle => 'Winter boxes';

  @override
  String get winterCardText => '7 winter boxes';

  @override
  String get winterUntil => 'Available until 15 January';

  @override
  String get winterReward => 'Finish all 7 for a snowman in your garden';

  @override
  String get winterTip => 'Winter box: a little gift for the season';

  @override
  String winterProgress(int a, int b) {
    return '$a/$b done';
  }

  @override
  String winterDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n days left',
      one: '1 day left',
    );
    return '$_temp0';
  }

  @override
  String get winterAllDone => 'All winter boxes done!';

  @override
  String get winterBack => 'Back next winter';

  @override
  String get snowmanName => 'Snowman';

  @override
  String get snowmanGot => 'A snowman for your garden!';

  @override
  String get taskClaim => 'Claim';

  @override
  String get taskClaimed => 'Hint added';

  @override
  String get taskFinished => 'Task done!';

  @override
  String get taskDoubleOffer => '+1 hint for an ad';

  @override
  String get chestThanks => 'Lovely!';

  @override
  String get privacy => 'Privacy policy';

  @override
  String get privacyText =>
      'Effective date: 15 November 2026\nDeveloper: Demir Games Studio (individual developer, Turkey)\n\nTidy Nook has no accounts and never asks for your name, e-mail address or contact details. The game saves your progress on your own device. Ads, purchases and optional usage statistics involve Google services, explained below.\n\nAds\n\nThe game shows ads through Google AdMob: a short full-screen ad now and then when you leave a finished box (never during a level, and not in the first levels), and optional ads you choose to watch for a reward, such as a surprise box, saving a streak or one more hint. To show and measure ads, AdMob may use your device\'s advertising ID, approximate location (worked out from your IP address), device and app information, and how you interact with ads. We do not receive this data and cannot identify you from it.\n\nWhere the law requires it (for example in the EEA and the UK), we ask for your consent with Google\'s consent form (UMP) when the app starts. You can change your choice any time in Settings > Privacy choices (this row only appears where it is required). You can also reset or delete your advertising ID in your Android settings. The one-time purchase \"Remove ads\" removes the ads between levels and makes hints unlimited.\n\nPurchases\n\nPurchases are handled entirely by Google Play. We never see or store your card or payment details. The app only learns whether a purchase is active, so it can unlock it on your device. \"Restore purchases\" in Settings brings it back after a reinstall.\n\nUsage statistics and crash reports\n\nTo fix bugs and improve levels, the game may send anonymous usage events (for example, that a level was started or finished) and crash reports to Google Firebase (Analytics and Crashlytics). They can include a random app instance ID, your device model, your Android version and the technical details of a crash. They do not include your name or e-mail address.\n\nNotifications\n\nThe optional daily reminder is scheduled on your device. It does not use a server, and nothing about it is sent to us. You can turn it off in Settings > Daily reminder or in your Android settings.\n\nInternet\n\nThe game works offline. It connects to the internet only to load ads, check purchases and send the statistics described above.\n\nWhat stays on your device\n\nYour game progress is saved on your own device: completed levels, bonus boxes, the furniture styles you picked and unlocked, your daily box streak, your purchases and your language, sound, vibration and reminder settings. We do not receive it.\n\n• You can erase it all with Settings > Reset progress.\n• Uninstalling the app erases it all.\n• If Google backup is turned on for your phone, Android may back this data up to your Google account. Google manages that backup; we have no access to it.\n\nSharing\n\nWe do not sell your data. The only companies involved are Google services that the app uses: AdMob (ads), Google Play (purchases and consent) and Firebase (statistics and crash reports). Their own privacy policies apply to the data they handle.\n\nChildren\n\nTidy Nook is made for a general audience and is not directed at children under 13. We do not knowingly collect personal information from children.\n\nChanges\n\nIf this policy changes, the new version is published with a new effective date.\n\nContact\n\nQuestions: destek@demirgamesstudio.com';

  @override
  String get winterDecorName0 => 'Pine garland';

  @override
  String get winterDecorName1 => 'Holly wreath';

  @override
  String get winterDecorName2 => 'Warm roof lights';

  @override
  String get winterDecorName3 => 'Wooden sled';

  @override
  String get winterDecorName4 => 'Paper star lantern';

  @override
  String get winterGiftName => 'Little fir tree';

  @override
  String get winterGiftTitle => 'A winter gift for you!';

  @override
  String get winterGiftText =>
      'Thanks for playing the winter boxes. A little fir tree now stands by your greenhouse, yours to keep.';

  @override
  String get winterGiftGot => 'A little fir tree for your garden!';

  @override
  String get styleWinter => 'Winter style';

  @override
  String get winterPackName => 'Winter Cozy Pack';

  @override
  String get winterPackBlurb =>
      'Make your house cozy for winter. Yours to keep, all year.';

  @override
  String get winterPackFeature1 => '5 winter decorations for your house';

  @override
  String get winterPackFeature2 => 'A winter style for 6 pieces of furniture';

  @override
  String get winterPackFeature3 => 'One-time purchase, kept forever';

  @override
  String get winterPackNote => 'Ads and hints stay as they are.';

  @override
  String get winterPackShopText =>
      '5 winter decorations and a winter style for 6 pieces.';

  @override
  String get winterPackPill => 'Cozy Pack';

  @override
  String get winterPackSnowmanLine =>
      'Make it even cozier with the Winter Cozy Pack';

  @override
  String get winterPackThanks => 'Your house is ready for winter!';

  @override
  String get winterPackPreviewTitle => 'What\'s inside';
}
