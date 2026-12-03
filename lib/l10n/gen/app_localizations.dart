import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('tr'),
  ];

  /// Application name (not translated)
  ///
  /// In en, this message translates to:
  /// **'Tidy Nook'**
  String get appTitle;

  /// No description provided for @daily.
  ///
  /// In en, this message translates to:
  /// **'Daily box'**
  String get daily;

  /// No description provided for @dailyReady.
  ///
  /// In en, this message translates to:
  /// **'Today\'s box is waiting for you'**
  String get dailyReady;

  /// No description provided for @dailyDone.
  ///
  /// In en, this message translates to:
  /// **'Done · New box tomorrow'**
  String get dailyDone;

  /// No description provided for @open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get open;

  /// No description provided for @streak.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1-day streak} other{{n}-day streak}}'**
  String streak(int n);

  /// No description provided for @dailyWin.
  ///
  /// In en, this message translates to:
  /// **'Daily box done!'**
  String get dailyWin;

  /// No description provided for @nextReward.
  ///
  /// In en, this message translates to:
  /// **'Next reward: {item} · {a}/{b}'**
  String nextReward(String item, int a, int b);

  /// No description provided for @newFriend.
  ///
  /// In en, this message translates to:
  /// **'New in your home: {item}'**
  String newFriend(String item);

  /// No description provided for @allRewards.
  ///
  /// In en, this message translates to:
  /// **'You collected every reward'**
  String get allRewards;

  /// No description provided for @dailyTotal.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 daily box in total} other{{n} daily boxes in total}}'**
  String dailyTotal(int n);

  /// No description provided for @level.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get level;

  /// No description provided for @hint.
  ///
  /// In en, this message translates to:
  /// **'Hint'**
  String get hint;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next level'**
  String get next;

  /// No description provided for @sound.
  ///
  /// In en, this message translates to:
  /// **'Sound'**
  String get sound;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @seeHouse.
  ///
  /// In en, this message translates to:
  /// **'See home'**
  String get seeHouse;

  /// No description provided for @tut.
  ///
  /// In en, this message translates to:
  /// **'Drag each item to its spot'**
  String get tut;

  /// No description provided for @note.
  ///
  /// In en, this message translates to:
  /// **'No timers · No fail'**
  String get note;

  /// No description provided for @sub.
  ///
  /// In en, this message translates to:
  /// **'One more box unpacked'**
  String get sub;

  /// No description provided for @newItem.
  ///
  /// In en, this message translates to:
  /// **'New for your home'**
  String get newItem;

  /// No description provided for @hEye.
  ///
  /// In en, this message translates to:
  /// **'Your new home'**
  String get hEye;

  /// No description provided for @hTitle.
  ///
  /// In en, this message translates to:
  /// **'{d}/{n} boxes unpacked'**
  String hTitle(int d, int n);

  /// No description provided for @hAll.
  ///
  /// In en, this message translates to:
  /// **'Home is ready. Welcome in!'**
  String get hAll;

  /// No description provided for @cont.
  ///
  /// In en, this message translates to:
  /// **'Continue · Level {n}'**
  String cont(int n);

  /// No description provided for @again.
  ///
  /// In en, this message translates to:
  /// **'Play again'**
  String get again;

  /// No description provided for @support.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get support;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @soundLbl.
  ///
  /// In en, this message translates to:
  /// **'Sound effects'**
  String get soundLbl;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset progress'**
  String get reset;

  /// No description provided for @resetBtn.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get resetBtn;

  /// No description provided for @resetQ.
  ///
  /// In en, this message translates to:
  /// **'All levels and your home will start over. Are you sure?'**
  String get resetQ;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get copied;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @tapOpen.
  ///
  /// In en, this message translates to:
  /// **'Tap to open'**
  String get tapOpen;

  /// No description provided for @style.
  ///
  /// In en, this message translates to:
  /// **'Pick a style'**
  String get style;

  /// No description provided for @styleN.
  ///
  /// In en, this message translates to:
  /// **'Style {n}'**
  String styleN(int n);

  /// No description provided for @houseTip.
  ///
  /// In en, this message translates to:
  /// **'Tap furniture to change its color'**
  String get houseTip;

  /// No description provided for @roomDone.
  ///
  /// In en, this message translates to:
  /// **'{room} complete!'**
  String roomDone(String room);

  /// App version label shown in settings
  ///
  /// In en, this message translates to:
  /// **'Version 1.3.0'**
  String get ver;

  /// No description provided for @levelName0.
  ///
  /// In en, this message translates to:
  /// **'Egg Carton'**
  String get levelName0;

  /// No description provided for @levelName1.
  ///
  /// In en, this message translates to:
  /// **'Pencil Case'**
  String get levelName1;

  /// No description provided for @levelName2.
  ///
  /// In en, this message translates to:
  /// **'Sock Drawer'**
  String get levelName2;

  /// No description provided for @levelName3.
  ///
  /// In en, this message translates to:
  /// **'Cutlery Drawer'**
  String get levelName3;

  /// No description provided for @levelName4.
  ///
  /// In en, this message translates to:
  /// **'Bookshelf'**
  String get levelName4;

  /// No description provided for @levelName5.
  ///
  /// In en, this message translates to:
  /// **'Makeup Bag'**
  String get levelName5;

  /// No description provided for @levelName6.
  ///
  /// In en, this message translates to:
  /// **'Spice Rack'**
  String get levelName6;

  /// No description provided for @levelName7.
  ///
  /// In en, this message translates to:
  /// **'Fridge Door'**
  String get levelName7;

  /// No description provided for @levelName8.
  ///
  /// In en, this message translates to:
  /// **'Toolbox'**
  String get levelName8;

  /// No description provided for @levelName9.
  ///
  /// In en, this message translates to:
  /// **'Holiday Suitcase'**
  String get levelName9;

  /// No description provided for @levelName10.
  ///
  /// In en, this message translates to:
  /// **'Bathroom Cabinet'**
  String get levelName10;

  /// No description provided for @levelName11.
  ///
  /// In en, this message translates to:
  /// **'Towel Shelf'**
  String get levelName11;

  /// No description provided for @levelName12.
  ///
  /// In en, this message translates to:
  /// **'Toy Box'**
  String get levelName12;

  /// No description provided for @levelName13.
  ///
  /// In en, this message translates to:
  /// **'Shoe Rack'**
  String get levelName13;

  /// No description provided for @levelName14.
  ///
  /// In en, this message translates to:
  /// **'School Bag'**
  String get levelName14;

  /// No description provided for @levelName15.
  ///
  /// In en, this message translates to:
  /// **'Jewelry Box'**
  String get levelName15;

  /// No description provided for @levelName16.
  ///
  /// In en, this message translates to:
  /// **'Paint Set'**
  String get levelName16;

  /// No description provided for @levelName17.
  ///
  /// In en, this message translates to:
  /// **'Wardrobe'**
  String get levelName17;

  /// No description provided for @levelName18.
  ///
  /// In en, this message translates to:
  /// **'Sewing Box'**
  String get levelName18;

  /// No description provided for @levelName19.
  ///
  /// In en, this message translates to:
  /// **'Yarn Basket'**
  String get levelName19;

  /// No description provided for @levelName20.
  ///
  /// In en, this message translates to:
  /// **'Button Tin'**
  String get levelName20;

  /// No description provided for @levelName21.
  ///
  /// In en, this message translates to:
  /// **'Record Crate'**
  String get levelName21;

  /// No description provided for @levelName22.
  ///
  /// In en, this message translates to:
  /// **'Tea Caddy'**
  String get levelName22;

  /// No description provided for @levelName23.
  ///
  /// In en, this message translates to:
  /// **'Desk Organizer'**
  String get levelName23;

  /// No description provided for @levelName24.
  ///
  /// In en, this message translates to:
  /// **'Picnic Basket'**
  String get levelName24;

  /// No description provided for @levelName25.
  ///
  /// In en, this message translates to:
  /// **'Grill Tray'**
  String get levelName25;

  /// No description provided for @levelName26.
  ///
  /// In en, this message translates to:
  /// **'Beach Bag'**
  String get levelName26;

  /// No description provided for @levelName27.
  ///
  /// In en, this message translates to:
  /// **'Seed Box'**
  String get levelName27;

  /// No description provided for @levelName28.
  ///
  /// In en, this message translates to:
  /// **'Potting Bench'**
  String get levelName28;

  /// No description provided for @levelName29.
  ///
  /// In en, this message translates to:
  /// **'Fruit Crate'**
  String get levelName29;

  /// No description provided for @decorName0.
  ///
  /// In en, this message translates to:
  /// **'Potted plant'**
  String get decorName0;

  /// No description provided for @decorName1.
  ///
  /// In en, this message translates to:
  /// **'Floor lamp'**
  String get decorName1;

  /// No description provided for @decorName2.
  ///
  /// In en, this message translates to:
  /// **'Rug'**
  String get decorName2;

  /// No description provided for @decorName3.
  ///
  /// In en, this message translates to:
  /// **'Wall clock'**
  String get decorName3;

  /// No description provided for @decorName4.
  ///
  /// In en, this message translates to:
  /// **'Painting'**
  String get decorName4;

  /// No description provided for @decorName5.
  ///
  /// In en, this message translates to:
  /// **'Bed'**
  String get decorName5;

  /// No description provided for @decorName6.
  ///
  /// In en, this message translates to:
  /// **'Pendant lamp'**
  String get decorName6;

  /// No description provided for @decorName7.
  ///
  /// In en, this message translates to:
  /// **'Kitchen table'**
  String get decorName7;

  /// No description provided for @decorName8.
  ///
  /// In en, this message translates to:
  /// **'Armchair'**
  String get decorName8;

  /// No description provided for @decorName9.
  ///
  /// In en, this message translates to:
  /// **'Curtained window'**
  String get decorName9;

  /// No description provided for @decorName10.
  ///
  /// In en, this message translates to:
  /// **'Bathtub'**
  String get decorName10;

  /// No description provided for @decorName11.
  ///
  /// In en, this message translates to:
  /// **'Mirror'**
  String get decorName11;

  /// No description provided for @decorName12.
  ///
  /// In en, this message translates to:
  /// **'Play tent'**
  String get decorName12;

  /// No description provided for @decorName13.
  ///
  /// In en, this message translates to:
  /// **'Pouf'**
  String get decorName13;

  /// No description provided for @decorName14.
  ///
  /// In en, this message translates to:
  /// **'Kids\' bed'**
  String get decorName14;

  /// No description provided for @decorName15.
  ///
  /// In en, this message translates to:
  /// **'Full-length mirror'**
  String get decorName15;

  /// No description provided for @decorName16.
  ///
  /// In en, this message translates to:
  /// **'Star garland'**
  String get decorName16;

  /// No description provided for @decorName17.
  ///
  /// In en, this message translates to:
  /// **'Clothes rack'**
  String get decorName17;

  /// No description provided for @decorName18.
  ///
  /// In en, this message translates to:
  /// **'Sewing table'**
  String get decorName18;

  /// No description provided for @decorName19.
  ///
  /// In en, this message translates to:
  /// **'Rocking chair'**
  String get decorName19;

  /// No description provided for @decorName20.
  ///
  /// In en, this message translates to:
  /// **'Easel'**
  String get decorName20;

  /// No description provided for @decorName21.
  ///
  /// In en, this message translates to:
  /// **'Record player'**
  String get decorName21;

  /// No description provided for @decorName22.
  ///
  /// In en, this message translates to:
  /// **'Beanbag'**
  String get decorName22;

  /// No description provided for @decorName23.
  ///
  /// In en, this message translates to:
  /// **'Bookcase'**
  String get decorName23;

  /// No description provided for @decorName24.
  ///
  /// In en, this message translates to:
  /// **'Garden table'**
  String get decorName24;

  /// No description provided for @decorName25.
  ///
  /// In en, this message translates to:
  /// **'String lights'**
  String get decorName25;

  /// No description provided for @decorName26.
  ///
  /// In en, this message translates to:
  /// **'Hammock'**
  String get decorName26;

  /// No description provided for @decorName27.
  ///
  /// In en, this message translates to:
  /// **'Raised flower bed'**
  String get decorName27;

  /// No description provided for @decorName28.
  ///
  /// In en, this message translates to:
  /// **'Birdhouse'**
  String get decorName28;

  /// No description provided for @decorName29.
  ///
  /// In en, this message translates to:
  /// **'Apple tree'**
  String get decorName29;

  /// No description provided for @roomName0.
  ///
  /// In en, this message translates to:
  /// **'Kitchen'**
  String get roomName0;

  /// No description provided for @roomName1.
  ///
  /// In en, this message translates to:
  /// **'Study'**
  String get roomName1;

  /// No description provided for @roomName2.
  ///
  /// In en, this message translates to:
  /// **'Bedroom'**
  String get roomName2;

  /// No description provided for @roomName3.
  ///
  /// In en, this message translates to:
  /// **'Bathroom'**
  String get roomName3;

  /// No description provided for @roomName4.
  ///
  /// In en, this message translates to:
  /// **'Kids\' Room'**
  String get roomName4;

  /// No description provided for @roomName5.
  ///
  /// In en, this message translates to:
  /// **'Dressing Room'**
  String get roomName5;

  /// No description provided for @roomName6.
  ///
  /// In en, this message translates to:
  /// **'Attic Studio'**
  String get roomName6;

  /// No description provided for @roomName7.
  ///
  /// In en, this message translates to:
  /// **'Reading Nook'**
  String get roomName7;

  /// No description provided for @roomName8.
  ///
  /// In en, this message translates to:
  /// **'Patio'**
  String get roomName8;

  /// No description provided for @roomName9.
  ///
  /// In en, this message translates to:
  /// **'Garden'**
  String get roomName9;

  /// No description provided for @winTitle0.
  ///
  /// In en, this message translates to:
  /// **'Spotless!'**
  String get winTitle0;

  /// No description provided for @winTitle1.
  ///
  /// In en, this message translates to:
  /// **'So neat!'**
  String get winTitle1;

  /// No description provided for @winTitle2.
  ///
  /// In en, this message translates to:
  /// **'Just right!'**
  String get winTitle2;

  /// No description provided for @petName0.
  ///
  /// In en, this message translates to:
  /// **'Cat'**
  String get petName0;

  /// No description provided for @petName1.
  ///
  /// In en, this message translates to:
  /// **'Fishbowl'**
  String get petName1;

  /// No description provided for @petName2.
  ///
  /// In en, this message translates to:
  /// **'Flower garden'**
  String get petName2;

  /// No description provided for @petName3.
  ///
  /// In en, this message translates to:
  /// **'Bunny'**
  String get petName3;

  /// No description provided for @petName4.
  ///
  /// In en, this message translates to:
  /// **'Songbird'**
  String get petName4;

  /// No description provided for @petName5.
  ///
  /// In en, this message translates to:
  /// **'Puppy'**
  String get petName5;

  /// No description provided for @dailyTheme0.
  ///
  /// In en, this message translates to:
  /// **'Surprise Box'**
  String get dailyTheme0;

  /// No description provided for @dailyTheme1.
  ///
  /// In en, this message translates to:
  /// **'Treasure Chest'**
  String get dailyTheme1;

  /// No description provided for @dailyTheme2.
  ///
  /// In en, this message translates to:
  /// **'Odds and Ends'**
  String get dailyTheme2;

  /// No description provided for @dailyTheme3.
  ///
  /// In en, this message translates to:
  /// **'Junk Drawer'**
  String get dailyTheme3;

  /// No description provided for @dailyTheme4.
  ///
  /// In en, this message translates to:
  /// **'Craft Box'**
  String get dailyTheme4;

  /// Title of the endless bonus boxes section
  ///
  /// In en, this message translates to:
  /// **'Bonus boxes'**
  String get bonusTitle;

  /// Shown while bonus boxes are locked; 12 = bonusUnlockLevels
  ///
  /// In en, this message translates to:
  /// **'Finish 12 levels to unlock bonus boxes'**
  String get bonusLocked;

  /// Label of one bonus box
  ///
  /// In en, this message translates to:
  /// **'Bonus box {n}'**
  String bonusBoxN(int n);

  /// Progress to the next unlocked third style, e.g. 3/5
  ///
  /// In en, this message translates to:
  /// **'{a}/{b} to a new style'**
  String bonusProgress(int a, int b);

  /// Button that starts a bonus box
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get bonusPlay;

  /// Shown when a bonus box unlocks a third style; item is the furniture name
  ///
  /// In en, this message translates to:
  /// **'New style for the {item}!'**
  String newStyleFor(String item);

  /// Eyebrow text on mystery levels (grey shapes only)
  ///
  /// In en, this message translates to:
  /// **'Mystery box: only the shapes are shown'**
  String get mysteryTip;

  /// Title of the rewarded surprise box dialog
  ///
  /// In en, this message translates to:
  /// **'Surprise box'**
  String get surpriseTitle;

  /// Explains the rewarded ad that unlocks a third style
  ///
  /// In en, this message translates to:
  /// **'Watch a short ad to unlock a third style for this piece.'**
  String get surpriseText;

  /// Shown after the rewarded ad unlocked a third style
  ///
  /// In en, this message translates to:
  /// **'Third style unlocked!'**
  String get surpriseGot;

  /// Button to watch an optional rewarded ad
  ///
  /// In en, this message translates to:
  /// **'Watch ad'**
  String get watchAd;

  /// Button to decline an optional rewarded ad
  ///
  /// In en, this message translates to:
  /// **'No thanks'**
  String get noThanks;

  /// Shown when no rewarded ad is ready; nothing is granted
  ///
  /// In en, this message translates to:
  /// **'No ad available right now. Please try again later.'**
  String get adNotReady;

  /// Title of the card that offers to keep the daily streak
  ///
  /// In en, this message translates to:
  /// **'Keep your streak'**
  String get streakSaveTitle;

  /// Offer to keep the streak by watching a rewarded ad; n is the streak length in days (at least 2)
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{You missed a day. Watch a short ad to keep your 1-day streak.} other{You missed a day. Watch a short ad to keep your {n}-day streak.}}'**
  String streakSaveText(int n);

  /// Shown after the streak was saved
  ///
  /// In en, this message translates to:
  /// **'Streak saved!'**
  String get streakSaved;

  /// Title of the shop section in settings
  ///
  /// In en, this message translates to:
  /// **'Shop'**
  String get shop;

  /// Name of the remove-ads purchase
  ///
  /// In en, this message translates to:
  /// **'Remove ads'**
  String get removeAds;

  /// Description of the remove-ads purchase
  ///
  /// In en, this message translates to:
  /// **'One-time purchase. No ads between levels and unlimited hints.'**
  String get removeAdsText;

  /// Name of the Supporter Pack purchase
  ///
  /// In en, this message translates to:
  /// **'Supporter Pack'**
  String get supporterPack;

  /// Description of the Supporter Pack purchase
  ///
  /// In en, this message translates to:
  /// **'No ads, unlimited hints, a third style for every piece and a puppy for your home.'**
  String get supporterText;

  /// Button that restores earlier purchases
  ///
  /// In en, this message translates to:
  /// **'Restore purchases'**
  String get restorePurchases;

  /// Shown after a successful purchase
  ///
  /// In en, this message translates to:
  /// **'Thank you for your support!'**
  String get purchaseThanks;

  /// Shown while a purchase is pending
  ///
  /// In en, this message translates to:
  /// **'Your purchase is pending.'**
  String get purchasePending;

  /// Shown when a purchase failed or was cancelled
  ///
  /// In en, this message translates to:
  /// **'The purchase did not go through.'**
  String get purchaseFailed;

  /// Shown after purchases were restored
  ///
  /// In en, this message translates to:
  /// **'Purchases restored.'**
  String get purchasesRestored;

  /// Label on a purchase the player already owns
  ///
  /// In en, this message translates to:
  /// **'Owned'**
  String get owned;

  /// Buy button when Google Play gave no price (offline)
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get buy;

  /// Buy button; price is the localized price from Google Play, e.g. $2.99
  ///
  /// In en, this message translates to:
  /// **'Buy for {price}'**
  String buyFor(String price);

  /// Settings row that opens the Google consent (UMP) privacy options; only shown where required
  ///
  /// In en, this message translates to:
  /// **'Privacy choices'**
  String get privacyChoices;

  /// Settings switch for haptic feedback
  ///
  /// In en, this message translates to:
  /// **'Vibration'**
  String get vibration;

  /// Settings switch for the daily reminder notification
  ///
  /// In en, this message translates to:
  /// **'Daily reminder'**
  String get reminder;

  /// Subtitle of the daily reminder setting; the reminder fires at 19:00 local time
  ///
  /// In en, this message translates to:
  /// **'Remind me about the daily box at 7 pm'**
  String get reminderText;

  /// Question asked once after the first daily box win
  ///
  /// In en, this message translates to:
  /// **'Want a reminder when a new daily box is ready?'**
  String get reminderAsk;

  /// Button that turns the daily reminder on
  ///
  /// In en, this message translates to:
  /// **'Remind me'**
  String get reminderYes;

  /// Title of the daily reminder notification
  ///
  /// In en, this message translates to:
  /// **'Your daily box is ready'**
  String get notifTitle;

  /// Body of the daily reminder notification
  ///
  /// In en, this message translates to:
  /// **'A new box is waiting to be tidied.'**
  String get notifBody;

  /// Shown near the hint button; n is the number of free hints left today (3 per day, resets at local midnight)
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{No free hints left today} =1{1 free hint left today} other{{n} free hints left today}}'**
  String hintsLeft(int n);

  /// Asks whether to watch an optional rewarded ad for one more hint once the free hints are used up
  ///
  /// In en, this message translates to:
  /// **'No free hints left today. Watch a short ad for one more hint?'**
  String get hintAdText;

  /// Shown instead of the hint counter when the player owns Remove ads or the Supporter Pack
  ///
  /// In en, this message translates to:
  /// **'Unlimited hints'**
  String get hintsUnlimited;

  /// Small label above or near an ad
  ///
  /// In en, this message translates to:
  /// **'Advertisement'**
  String get adLabel;

  /// No description provided for @levelName30.
  ///
  /// In en, this message translates to:
  /// **'Laundry Basket'**
  String get levelName30;

  /// No description provided for @levelName31.
  ///
  /// In en, this message translates to:
  /// **'Ironing Kit'**
  String get levelName31;

  /// No description provided for @levelName32.
  ///
  /// In en, this message translates to:
  /// **'Peg Bag'**
  String get levelName32;

  /// No description provided for @levelName33.
  ///
  /// In en, this message translates to:
  /// **'Cleaning Caddy'**
  String get levelName33;

  /// No description provided for @levelName34.
  ///
  /// In en, this message translates to:
  /// **'Linen Cupboard'**
  String get levelName34;

  /// No description provided for @levelName35.
  ///
  /// In en, this message translates to:
  /// **'Candle Box'**
  String get levelName35;

  /// No description provided for @levelName36.
  ///
  /// In en, this message translates to:
  /// **'Game Night'**
  String get levelName36;

  /// No description provided for @levelName37.
  ///
  /// In en, this message translates to:
  /// **'Lantern Shelf'**
  String get levelName37;

  /// No description provided for @levelName38.
  ///
  /// In en, this message translates to:
  /// **'Bird Feeder Kit'**
  String get levelName38;

  /// No description provided for @levelName39.
  ///
  /// In en, this message translates to:
  /// **'Stargazing Box'**
  String get levelName39;

  /// No description provided for @levelName40.
  ///
  /// In en, this message translates to:
  /// **'Seedling Tray'**
  String get levelName40;

  /// No description provided for @levelName41.
  ///
  /// In en, this message translates to:
  /// **'Herb Box'**
  String get levelName41;

  /// No description provided for @levelName42.
  ///
  /// In en, this message translates to:
  /// **'Mushroom Basket'**
  String get levelName42;

  /// No description provided for @levelName43.
  ///
  /// In en, this message translates to:
  /// **'Flower Crate'**
  String get levelName43;

  /// No description provided for @levelName44.
  ///
  /// In en, this message translates to:
  /// **'Harvest Basket'**
  String get levelName44;

  /// No description provided for @decorName30.
  ///
  /// In en, this message translates to:
  /// **'Washing machine'**
  String get decorName30;

  /// No description provided for @decorName31.
  ///
  /// In en, this message translates to:
  /// **'Ironing board'**
  String get decorName31;

  /// No description provided for @decorName32.
  ///
  /// In en, this message translates to:
  /// **'Drying rack'**
  String get decorName32;

  /// No description provided for @decorName33.
  ///
  /// In en, this message translates to:
  /// **'Cleaning shelf'**
  String get decorName33;

  /// No description provided for @decorName34.
  ///
  /// In en, this message translates to:
  /// **'Clothesline'**
  String get decorName34;

  /// No description provided for @decorName35.
  ///
  /// In en, this message translates to:
  /// **'Hanging lantern'**
  String get decorName35;

  /// No description provided for @decorName36.
  ///
  /// In en, this message translates to:
  /// **'Bistro set'**
  String get decorName36;

  /// No description provided for @decorName37.
  ///
  /// In en, this message translates to:
  /// **'Potted palm'**
  String get decorName37;

  /// No description provided for @decorName38.
  ///
  /// In en, this message translates to:
  /// **'Bird feeder'**
  String get decorName38;

  /// No description provided for @decorName39.
  ///
  /// In en, this message translates to:
  /// **'Telescope'**
  String get decorName39;

  /// No description provided for @decorName40.
  ///
  /// In en, this message translates to:
  /// **'Seedling shelf'**
  String get decorName40;

  /// No description provided for @decorName41.
  ///
  /// In en, this message translates to:
  /// **'Herb planter'**
  String get decorName41;

  /// No description provided for @decorName42.
  ///
  /// In en, this message translates to:
  /// **'Wheelbarrow'**
  String get decorName42;

  /// No description provided for @decorName43.
  ///
  /// In en, this message translates to:
  /// **'Flower buckets'**
  String get decorName43;

  /// No description provided for @decorName44.
  ///
  /// In en, this message translates to:
  /// **'Hanging fern'**
  String get decorName44;

  /// No description provided for @roomName10.
  ///
  /// In en, this message translates to:
  /// **'Laundry Room'**
  String get roomName10;

  /// No description provided for @roomName11.
  ///
  /// In en, this message translates to:
  /// **'Balcony'**
  String get roomName11;

  /// No description provided for @roomName12.
  ///
  /// In en, this message translates to:
  /// **'Greenhouse'**
  String get roomName12;

  /// No description provided for @winterLevelName0.
  ///
  /// In en, this message translates to:
  /// **'Mitten Basket'**
  String get winterLevelName0;

  /// No description provided for @winterLevelName1.
  ///
  /// In en, this message translates to:
  /// **'Ornament Box'**
  String get winterLevelName1;

  /// No description provided for @winterLevelName2.
  ///
  /// In en, this message translates to:
  /// **'Cookie Tin'**
  String get winterLevelName2;

  /// No description provided for @winterLevelName3.
  ///
  /// In en, this message translates to:
  /// **'Cocoa Tray'**
  String get winterLevelName3;

  /// No description provided for @winterLevelName4.
  ///
  /// In en, this message translates to:
  /// **'Gift Wrap Box'**
  String get winterLevelName4;

  /// No description provided for @winterLevelName5.
  ///
  /// In en, this message translates to:
  /// **'Pinecone Basket'**
  String get winterLevelName5;

  /// No description provided for @winterLevelName6.
  ///
  /// In en, this message translates to:
  /// **'Snow Globe Shelf'**
  String get winterLevelName6;

  /// No description provided for @chestDecorName0.
  ///
  /// In en, this message translates to:
  /// **'Garden gnome'**
  String get chestDecorName0;

  /// No description provided for @chestDecorName1.
  ///
  /// In en, this message translates to:
  /// **'Birdbath'**
  String get chestDecorName1;

  /// No description provided for @chestDecorName2.
  ///
  /// In en, this message translates to:
  /// **'Window flower box'**
  String get chestDecorName2;

  /// No description provided for @chestDecorName3.
  ///
  /// In en, this message translates to:
  /// **'Lantern post'**
  String get chestDecorName3;

  /// Name of the third chapter (levels 31-45)
  ///
  /// In en, this message translates to:
  /// **'Chapter 3'**
  String get chapter3;

  /// One-line hint for the drawer mechanic, shown the first time it appears (level 31)
  ///
  /// In en, this message translates to:
  /// **'Drawer: fill the outside first, then it opens'**
  String get drawerTip;

  /// Small counter under the closed drawer knob
  ///
  /// In en, this message translates to:
  /// **'{n} more to open'**
  String drawerLeft(int n);

  /// Title of the daily tasks card and screen
  ///
  /// In en, this message translates to:
  /// **'Daily tasks'**
  String get tasksTitle;

  /// Subtitle under the daily tasks title
  ///
  /// In en, this message translates to:
  /// **'Three small things for today'**
  String get tasksSubtitle;

  /// Short summary of today's tasks on the house card, e.g. 2/3
  ///
  /// In en, this message translates to:
  /// **'{a}/{b} done today'**
  String tasksProgress(int a, int b);

  /// Small badge on a finished task row
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get taskLabelDone;

  /// Task text
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{Finish 1 box} other{Finish {n} boxes}}'**
  String taskTextBoxes(int n);

  /// Task text
  ///
  /// In en, this message translates to:
  /// **'Finish a new level'**
  String get taskTextNewLevel;

  /// Task text
  ///
  /// In en, this message translates to:
  /// **'Finish the daily box'**
  String get taskTextDaily;

  /// Task text
  ///
  /// In en, this message translates to:
  /// **'Finish a bonus box'**
  String get taskTextBonus;

  /// Task text
  ///
  /// In en, this message translates to:
  /// **'Change a style in your house'**
  String get taskTextStyle;

  /// Task text
  ///
  /// In en, this message translates to:
  /// **'Use a hint'**
  String get taskTextHint;

  /// Task text
  ///
  /// In en, this message translates to:
  /// **'Finish a mystery box'**
  String get taskTextMystery;

  /// Task text
  ///
  /// In en, this message translates to:
  /// **'Play a finished level again'**
  String get taskTextReplay;

  /// Task text
  ///
  /// In en, this message translates to:
  /// **'Finish a box with a drawer'**
  String get taskTextDrawer;

  /// Task text
  ///
  /// In en, this message translates to:
  /// **'Finish a winter box'**
  String get taskTextWinter;

  /// Progress inside one task, e.g. 1/2
  ///
  /// In en, this message translates to:
  /// **'{a}/{b}'**
  String taskProgress(int a, int b);

  /// Hint reward shown on a task row
  ///
  /// In en, this message translates to:
  /// **'+1 hint'**
  String get taskReward;

  /// No description provided for @taskDone.
  ///
  /// In en, this message translates to:
  /// **'Task done! +1 hint'**
  String get taskDone;

  /// No description provided for @tasksAllDone.
  ///
  /// In en, this message translates to:
  /// **'All tasks done. See you tomorrow!'**
  String get tasksAllDone;

  /// No description provided for @taskDoubleTitle.
  ///
  /// In en, this message translates to:
  /// **'Double your hint'**
  String get taskDoubleTitle;

  /// Optional rewarded ad (placement task_double)
  ///
  /// In en, this message translates to:
  /// **'Watch a short ad to get one more hint for this task.'**
  String get taskDoubleText;

  /// No description provided for @taskDoubled.
  ///
  /// In en, this message translates to:
  /// **'Hint doubled!'**
  String get taskDoubled;

  /// Title of the 7-step chest filled by finishing all daily tasks
  ///
  /// In en, this message translates to:
  /// **'Task chest'**
  String get chestTitle;

  /// Chest steps, e.g. 3/7 days
  ///
  /// In en, this message translates to:
  /// **'{a}/{b} days'**
  String chestProgress(int a, int b);

  /// No description provided for @chestHint.
  ///
  /// In en, this message translates to:
  /// **'Finish all three tasks on a day to fill one step.'**
  String get chestHint;

  /// No description provided for @chestReady.
  ///
  /// In en, this message translates to:
  /// **'Your task chest is full!'**
  String get chestReady;

  /// No description provided for @chestOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get chestOpen;

  /// Chest reward when every style is already owned
  ///
  /// In en, this message translates to:
  /// **'New decoration: {item}!'**
  String chestGotDecor(String item);

  /// Chest reward when everything is owned
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 hint for you!} other{{n} hints for you!}}'**
  String chestGotHints(int n);

  /// Title of the winter event
  ///
  /// In en, this message translates to:
  /// **'Winter boxes'**
  String get winterTitle;

  /// Text on the house screen event card
  ///
  /// In en, this message translates to:
  /// **'7 winter boxes'**
  String get winterCardText;

  /// No description provided for @winterUntil.
  ///
  /// In en, this message translates to:
  /// **'Available until 15 January'**
  String get winterUntil;

  /// No description provided for @winterReward.
  ///
  /// In en, this message translates to:
  /// **'Finish all 7 for a snowman in your garden'**
  String get winterReward;

  /// Eyebrow of a winter box
  ///
  /// In en, this message translates to:
  /// **'Winter box: a little gift for the season'**
  String get winterTip;

  /// Event progress, e.g. 3/7
  ///
  /// In en, this message translates to:
  /// **'{a}/{b} done'**
  String winterProgress(int a, int b);

  /// Days left of the winter event
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 day left} other{{n} days left}}'**
  String winterDaysLeft(int n);

  /// No description provided for @winterAllDone.
  ///
  /// In en, this message translates to:
  /// **'All winter boxes done!'**
  String get winterAllDone;

  /// Shown on the event card after the event or when all boxes are done
  ///
  /// In en, this message translates to:
  /// **'Back next winter'**
  String get winterBack;

  /// Name of the snowman garden decoration
  ///
  /// In en, this message translates to:
  /// **'Snowman'**
  String get snowmanName;

  /// No description provided for @snowmanGot.
  ///
  /// In en, this message translates to:
  /// **'A snowman for your garden!'**
  String get snowmanGot;

  /// Button on a finished daily task: adds its hint
  ///
  /// In en, this message translates to:
  /// **'Claim'**
  String get taskClaim;

  /// Line under a task whose hint was claimed
  ///
  /// In en, this message translates to:
  /// **'Hint added'**
  String get taskClaimed;

  /// Short message when a daily task gets finished (the hint is claimed in the tasks list)
  ///
  /// In en, this message translates to:
  /// **'Task done!'**
  String get taskFinished;

  /// Small optional button under a claimed task: watch an ad for one more hint
  ///
  /// In en, this message translates to:
  /// **'+1 hint for an ad'**
  String get taskDoubleOffer;

  /// Button that closes the task chest reward card
  ///
  /// In en, this message translates to:
  /// **'Lovely!'**
  String get chestThanks;

  /// Settings row and title of the in-app privacy policy screen
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacy;

  /// Full privacy policy as plain text; paragraphs separated by blank lines, short headings on their own lines
  ///
  /// In en, this message translates to:
  /// **'Effective date: 15 November 2026\nDeveloper: Demir Games Studio (individual developer, Turkey)\n\nTidy Nook has no accounts and never asks for your name, e-mail address or contact details. The game saves your progress on your own device. Ads, purchases and optional usage statistics involve Google services, explained below.\n\nAds\n\nThe game shows ads through Google AdMob: a short full-screen ad now and then when you leave a finished box (never during a level, and not in the first levels), and optional ads you choose to watch for a reward, such as a surprise box, saving a streak or one more hint. To show and measure ads, AdMob may use your device\'s advertising ID, approximate location (worked out from your IP address), device and app information, and how you interact with ads. We do not receive this data and cannot identify you from it.\n\nWhere the law requires it (for example in the EEA and the UK), we ask for your consent with Google\'s consent form (UMP) when the app starts. You can change your choice any time in Settings > Privacy choices (this row only appears where it is required). You can also reset or delete your advertising ID in your Android settings. The one-time purchase \"Remove ads\" removes the ads between levels and makes hints unlimited.\n\nPurchases\n\nPurchases are handled entirely by Google Play. We never see or store your card or payment details. The app only learns whether a purchase is active, so it can unlock it on your device. \"Restore purchases\" in Settings brings it back after a reinstall.\n\nUsage statistics and crash reports\n\nTo fix bugs and improve levels, the game may send anonymous usage events (for example, that a level was started or finished) and crash reports to Google Firebase (Analytics and Crashlytics). They can include a random app instance ID, your device model, your Android version and the technical details of a crash. They do not include your name or e-mail address.\n\nNotifications\n\nThe optional daily reminder is scheduled on your device. It does not use a server, and nothing about it is sent to us. You can turn it off in Settings > Daily reminder or in your Android settings.\n\nInternet\n\nThe game works offline. It connects to the internet only to load ads, check purchases and send the statistics described above.\n\nWhat stays on your device\n\nYour game progress is saved on your own device: completed levels, bonus boxes, the furniture styles you picked and unlocked, your daily box streak, your purchases and your language, sound, vibration and reminder settings. We do not receive it.\n\n• You can erase it all with Settings > Reset progress.\n• Uninstalling the app erases it all.\n• If Google backup is turned on for your phone, Android may back this data up to your Google account. Google manages that backup; we have no access to it.\n\nSharing\n\nWe do not sell your data. The only companies involved are Google services that the app uses: AdMob (ads), Google Play (purchases and consent) and Firebase (statistics and crash reports). Their own privacy policies apply to the data they handle.\n\nChildren\n\nTidy Nook is made for a general audience and is not directed at children under 13. We do not knowingly collect personal information from children.\n\nChanges\n\nIf this policy changes, the new version is published with a new effective date.\n\nContact\n\nQuestions: destek@demirgamesstudio.com'**
  String get privacyText;

  /// No description provided for @winterDecorName0.
  ///
  /// In en, this message translates to:
  /// **'Pine garland'**
  String get winterDecorName0;

  /// No description provided for @winterDecorName1.
  ///
  /// In en, this message translates to:
  /// **'Holly wreath'**
  String get winterDecorName1;

  /// No description provided for @winterDecorName2.
  ///
  /// In en, this message translates to:
  /// **'Warm roof lights'**
  String get winterDecorName2;

  /// No description provided for @winterDecorName3.
  ///
  /// In en, this message translates to:
  /// **'Wooden sled'**
  String get winterDecorName3;

  /// No description provided for @winterDecorName4.
  ///
  /// In en, this message translates to:
  /// **'Paper star lantern'**
  String get winterDecorName4;

  /// No description provided for @winterGiftName.
  ///
  /// In en, this message translates to:
  /// **'Little fir tree'**
  String get winterGiftName;

  /// No description provided for @winterGiftTitle.
  ///
  /// In en, this message translates to:
  /// **'A winter gift for you!'**
  String get winterGiftTitle;

  /// No description provided for @winterGiftText.
  ///
  /// In en, this message translates to:
  /// **'Thanks for playing the winter boxes. A little fir tree now stands by your greenhouse, yours to keep.'**
  String get winterGiftText;

  /// No description provided for @winterGiftGot.
  ///
  /// In en, this message translates to:
  /// **'A little fir tree for your garden!'**
  String get winterGiftGot;

  /// No description provided for @styleWinter.
  ///
  /// In en, this message translates to:
  /// **'Winter style'**
  String get styleWinter;

  /// No description provided for @winterPackName.
  ///
  /// In en, this message translates to:
  /// **'Winter Cozy Pack'**
  String get winterPackName;

  /// No description provided for @winterPackBlurb.
  ///
  /// In en, this message translates to:
  /// **'Make your house cozy for winter. Yours to keep, all year.'**
  String get winterPackBlurb;

  /// No description provided for @winterPackFeature1.
  ///
  /// In en, this message translates to:
  /// **'5 winter decorations for your house'**
  String get winterPackFeature1;

  /// No description provided for @winterPackFeature2.
  ///
  /// In en, this message translates to:
  /// **'A winter style for 6 pieces of furniture'**
  String get winterPackFeature2;

  /// No description provided for @winterPackFeature3.
  ///
  /// In en, this message translates to:
  /// **'One-time purchase, kept forever'**
  String get winterPackFeature3;

  /// No description provided for @winterPackNote.
  ///
  /// In en, this message translates to:
  /// **'Ads and hints stay as they are.'**
  String get winterPackNote;

  /// No description provided for @winterPackShopText.
  ///
  /// In en, this message translates to:
  /// **'5 winter decorations and a winter style for 6 pieces.'**
  String get winterPackShopText;

  /// Small pill on the winter event card that opens the Winter Cozy Pack offer
  ///
  /// In en, this message translates to:
  /// **'Cozy Pack'**
  String get winterPackPill;

  /// Secondary line on the win card of the 7th winter box (snowman reveal)
  ///
  /// In en, this message translates to:
  /// **'Make it even cozier with the Winter Cozy Pack'**
  String get winterPackSnowmanLine;

  /// No description provided for @winterPackThanks.
  ///
  /// In en, this message translates to:
  /// **'Your house is ready for winter!'**
  String get winterPackThanks;

  /// No description provided for @winterPackPreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'What\'s inside'**
  String get winterPackPreviewTitle;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'de', 'en', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
