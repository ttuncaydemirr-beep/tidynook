// AdMob ad unit IDs and the Play product IDs, all in one place (ported from Arrowtile's ads_config.dart).
//
// Release builds use the real Tidy Nook AdMob units (owner, 2026-11-14); the AdMob APP ID is in
// android/app/src/main/res/values/ads.xml. Planned: move all real IDs to GitHub Secrets in the first update
// after production approval (docs/REKLAM-DENETIMI-1.3.0.md).
// Tidy Nook shows NO banner (owner's Banner Decisions doc), so there is no banner unit at all.
// Debug and profile builds ALWAYS use the test units (clicking your own real ads gets AdMob accounts closed).
import 'package:flutter/foundation.dart';

class AdsConfig {
  AdsConfig._();

  // Google's official test ad units (Android).
  static const String testInterstitialId = 'ca-app-pub-3940256099942544/1033173712';
  static const String testRewardedId = 'ca-app-pub-3940256099942544/5224354917';

  // Real Tidy Nook units from AdMob (owner, 2026-11-14). Used only by release builds.
  static const String releaseInterstitialId = 'ca-app-pub-3269207938446570/1070833575';
  static const String releaseRewardedId = 'ca-app-pub-3269207938446570/8216881763';

  static String get interstitialId => kReleaseMode ? releaseInterstitialId : testInterstitialId;
  static String get rewardedId => kReleaseMode ? releaseRewardedId : testRewardedId;

  static bool isTestUnit(String id) => id.startsWith('ca-app-pub-3940256099942544/');

  /// True while a release build still uses Google's test units (no revenue). Only used for logging.
  static bool get usingTestIdsInRelease =>
      kReleaseMode &&
      (isTestUnit(releaseInterstitialId) || isTestUnit(releaseRewardedId));

  /// Single switch for interstitials. ON: the owner approved the capped rules (2026-11-12).
  /// false turns them off everywhere (boxes are still counted, rewarded ads stay).
  static const bool interstitialsEnabled = true;

  /// Highest ad content rating for every ad request (rewarded and interstitial): "T" (teen), matching the
  /// game's 13+ target audience. The app is not child-directed, but it does not tag itself as
  /// "not child-directed" either: tagForChildDirectedTreatment stays UNSPECIFIED (see docs/MONETIZATION.md).
  static const String maxAdContentRating = 'T';

  /// To see the EEA consent form outside the EEA in a DEBUG build:
  /// `flutter run --dart-define=UMP_DEBUG_EEA=true`. No effect in release builds.
  static const bool umpDebugGeographyEea = bool.fromEnvironment('UMP_DEBUG_EEA');

  /// Optional hashed test-device id printed by UMP in logcat (debug builds only).
  static const String umpTestDeviceId = '';
}
