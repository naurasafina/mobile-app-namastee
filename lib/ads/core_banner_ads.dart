import 'package:flutter/foundation.dart';
import 'package:native_admob_flutter/native_admob_flutter.dart';

/// Fungsi untuk mendapatkan unit ID iklan Native
String get nativeAdUnitId {
  if (kDebugMode) {
    return MobileAds.nativeAdTestUnitId; // Unit ID pengujian untuk debug mode
  } else {
    return 'your-native-ad-unit-id'; // Ganti dengan Unit ID asli Anda
  }
}

/// Fungsi untuk mendapatkan unit ID iklan Banner
String get bannerAdUnitId {
  if (kDebugMode) {
    return MobileAds.bannerAdTestUnitId; // Unit ID pengujian untuk debug mode
  } else {
    return 'ca-app-pub-1932460900925218/7845380204'; // Ganti dengan Unit ID asli Anda
  }
}

/// Fungsi untuk mendapatkan unit ID iklan Interstitial
String get interstitialAdUnitId {
  if (kDebugMode) {
    return MobileAds.interstitialAdTestUnitId; // Unit ID pengujian untuk debug mode
  } else {
    return 'your-interstitial-ad-unit-id'; // Ganti dengan Unit ID asli Anda
  }
}

/// Fungsi untuk mendapatkan unit ID iklan Rewarded
String get rewardedAdUnitId {
  if (kDebugMode) {
    return MobileAds.rewardedAdTestUnitId; // Unit ID pengujian untuk debug mode
  } else {
    return 'your-rewarded-ad-unit-id'; // Ganti dengan Unit ID asli Anda
  }
}

/// Fungsi untuk mendapatkan unit ID iklan App Open
String get appOpenAdUnitId {
  if (kDebugMode) {
    return MobileAds.appOpenAdTestUnitId; // Unit ID pengujian untuk debug mode
  } else {
    return 'your-app-open-ad-unit-id'; // Ganti dengan Unit ID asli Anda
  }
}

/// Fungsi untuk mendapatkan unit ID iklan Rewarded Interstitial
String get rewardedInterstitialAdUnitId {
  if (kDebugMode) {
    return MobileAds.rewardedInterstitialAdTestUnitId; // Unit ID pengujian untuk debug mode
  } else {
    return 'your-rewarded-interstitial-ad-unit-id'; // Ganti dengan Unit ID asli Anda
  }
}
