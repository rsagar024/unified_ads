# Changelog

This repository is a pub workspace. Each package is versioned and published on its own, and keeps its own changelog:

| Package | Changelog |
|---|---|
| `unified_ads_platform_interface` | [packages/unified_ads_platform_interface/CHANGELOG.md](packages/unified_ads_platform_interface/CHANGELOG.md) |
| `unified_ads` | [packages/unified_ads/CHANGELOG.md](packages/unified_ads/CHANGELOG.md) |
| `unified_ads_admob` | [packages/unified_ads_admob/CHANGELOG.md](packages/unified_ads_admob/CHANGELOG.md) |
| `unified_ads_unity` | [packages/unified_ads_unity/CHANGELOG.md](packages/unified_ads_unity/CHANGELOG.md) |
| `unified_ads_applovin` | [packages/unified_ads_applovin/CHANGELOG.md](packages/unified_ads_applovin/CHANGELOG.md) |
| `unified_ads_ironsource` | [packages/unified_ads_ironsource/CHANGELOG.md](packages/unified_ads_ironsource/CHANGELOG.md) |
| `unified_ads_facebook` | [packages/unified_ads_facebook/CHANGELOG.md](packages/unified_ads_facebook/CHANGELOG.md) |
| `unified_ads_startapp` | [packages/unified_ads_startapp/CHANGELOG.md](packages/unified_ads_startapp/CHANGELOG.md) |
| `unified_ads_inmobi` | [packages/unified_ads_inmobi/CHANGELOG.md](packages/unified_ads_inmobi/CHANGELOG.md) |

## 1.2.0

A hardening and dependency release for all nine packages. Security and reliability fixes in the core and the platform
interface: adapter registry locking, `extras` and config size limits, masked ad IDs in logs, re-entrancy and dispose
fixes, and a new `AdapterError` event. Also new: `SharedPreferencesFrequencyStore` for caps and pacing that survive
restarts, and an optional AdMob `consentFormOwner` token. Most apps need no changes; an exhaustive `switch` over
`AdErrorCode` or `AdEvent` needs new cases, and `AdsLogger.current = ...` is deprecated. See
[the migration guide](doc/migration/1.2.0-hardening.md). SDKs: GMA Next-Gen 1.7.0 / iOS 13.13.0 (now collects coarse
location by default), AppLovin MAX 13.7.1, Unity Ads 4.22.0, LevelPlay 9.8.0, InMobi 11.6.0, Start.io Android 5.5.2,
Audience Network Android 6.22.1; Android built with AGP 9.5.3 and Kotlin 2.5.0, Pigeon 31.1.0
([SDK_STATUS.md §3.9](SDK_STATUS.md#39-re-verification-for-120-2026-12-22)). Every package now requires Dart >= 3.13.0
and Flutter >= 3.47.0. The adapters' Android Gradle scripts compile again under AGP 9.

## 1.1.0

iOS is Swift Package Manager only (see each package's changelog and
[the migration guide](doc/migration/1.1.0-swift-package-manager.md)). All nine packages were also re-verified against every vendor's current Android and iOS integration guide (2026-10-28; see
[SDK_STATUS.md §3.8](SDK_STATUS.md#38-re-verification-against-the-vendors-current-guides-2026-10-28-110)). New in the Dart API (additive): interstitial
pacing (`AdConfig.pacing` / `AdPacing`: cooldown, show every N actions, initial delay), an ad-free switch for Pro users
(`UnifiedAds.setAdFree`, new `AdErrorCode.adsBlocked`), `UnifiedAds.recordAction` and `FullScreenAd.canShow()`; see the
migration note in the `unified_ads` changelog. SDKs: GMA Next-Gen 1.6.0, LevelPlay 9.7.0, InMobi Android 11.5.1, FBAudienceNetwork iOS 6.22.1. Fixes: Unity
expired ads, LevelPlay iOS `setMetaData(withKey:value:)`, InMobi iOS `libz` + consent at init, Start.io iOS ad tag and
error codes, the Audience Network ATT flag below iOS 17. Each package README is now package-specific and restyled;
`unified_ads` carries the full guide.

## 1.0.0

Initial release of all nine packages.
