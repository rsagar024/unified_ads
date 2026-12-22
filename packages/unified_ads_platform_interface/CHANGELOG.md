## 1.2.0

* **Security hardening** (see the [1.2.0 migration note](https://github.com/rsagar024/unified_ads/blob/master/doc/migration/1.2.0-hardening.md)):
  * `AdapterRegistry` locks once `UnifiedAds.init` runs. `register` / `unregister` then throw a `StateError`;
    `clear()` (test-only) also resets the lock.
  * `NetworkConfig.validateExtras` checks `extras`: JSON-safe values only, at most 16 entries per map or list, strings up
    to 256 characters. `copyWith(extras: ...)` validates too.
  * `AdsLogger.current` can no longer be replaced by assigning a field: use `AdsLogger.setLogger` or
    `UnifiedAds.logger`. The old `AdsLogger.current = ...` setter still compiles but is **deprecated** and is removed in
    2.0.0. In debug builds the default logger now prints warnings and errors to the console; release builds stay silent.
  * Ad IDs are masked in log output (`ca-a…3712`).
  * `ConsentState` gains optional `signature` and `issuer` fields for tamper-evident consent.
* `AdNetworkAdapter.events` closes on `dispose` and is re-created on the next init.
* New `AdErrorCode.consentRequired` and `AdErrorCode.policyViolation`. **Migration:** an exhaustive `switch` over
  `AdErrorCode` needs cases for them (or a wildcard).
* New `AdapterError` event (a subtype of the sealed `AdEvent`) for adapter exceptions that unified_ads swallowed.
  **Migration:** an exhaustive `switch` over `AdEvent` needs a case for it.
* New `NetworkConfig.requiredFormats`: config validation fails unless the network has an ad-unit ID for at least one
  of the listed formats.
* Requires Dart >= 3.13.0 and Flutter >= 3.47.0 (was 3.12.2 / 3.44.0).
* README: the CI and iOS-simulator badges were removed.

## 1.1.0

* New `AdPacing` model and `AdConfig.pacing` (cooldown, show every N actions, initial delay per full-screen format).
* New `AdErrorCode.adsBlocked`, returned while ads are switched off with `UnifiedAds.setAdFree`. **Migration note:**
  an exhaustive `switch` over `AdErrorCode` needs a new case.
* **BREAKING (iOS, ecosystem):** released together with the other unified_ads packages, which are now
  **Swift Package Manager only** on iOS (CocoaPods support removed). This package has no native code. See the
  [migration guide](https://github.com/rsagar024/unified_ads/blob/master/doc/migration/1.1.0-swift-package-manager.md).
* New `AdConfig.showTimeout` (default 15 s): how long a full-screen `show()` may wait for the SDK to
  report "shown" or "failed to show". Additive, non-breaking.
* README: package-specific guide for adapter authors, including the full `AdNetworkAdapter` contract.

## 1.0.0

Initial release.

* `AdNetworkAdapter` contract and `AdapterRegistry`. Adapters register themselves from their `dartPluginClass`.
* `BridgedAdNetworkAdapter`: a base class for Pigeon/method-channel adapters. It never throws, maps
  `PlatformException` → `AdError`, tracks loaded ads, and translates native events.
* `BridgedAdNetworkAdapter.logMetaBidding`: a protected helper the mediation adapters use to report the opt-in Meta
  bidding adapter.
* Shared models: `AdNetwork`, `AdFormat`, `AdConfig`, `NetworkConfig`, `PlatformValue`, `AdError` / `AdErrorCode`,
  `AdResult`, the sealed `AdEvent` hierarchy, `BannerSize`, `BannerRequest`, `RewardItem`, `FrequencyCap`,
  `PreloadPolicy`, `TestModeSupport`.
* `ConsentState` / `ConsentProvider`, `TrackingStatus` / `TrackingAuthorization`.
* `AdsLogger` with levels and pluggable sinks, silent by default.
* `UnsupportedAdNetworkAdapter` for documented stubs.
