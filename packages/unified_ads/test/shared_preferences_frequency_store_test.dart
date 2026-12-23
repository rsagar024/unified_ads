import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
// Public import only: this also checks that the store is exported.
import 'package:unified_ads/unified_ads.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('persists show timestamps and action counters', () async {
    final shows = [
      DateTime.utc(2026, 12, 1, 10),
      DateTime.utc(2026, 12, 1, 11),
    ];
    final store = SharedPreferencesFrequencyStore();

    expect(await store.read(AdFormat.interstitial), isEmpty);
    expect(await store.readActionCount(), isNull);

    await store.write(AdFormat.interstitial, shows);
    await store.writeActionCount(7);
    await store.writeActionMark(AdFormat.interstitial, 5);

    // A new instance reads the same backing storage, as after an app restart.
    final reopened = SharedPreferencesFrequencyStore();
    expect(await reopened.read(AdFormat.interstitial), shows);
    expect(await reopened.read(AdFormat.rewarded), isEmpty);
    expect(await reopened.readActionCount(), 7);
    expect(await reopened.readActionMark(AdFormat.interstitial), 5);
    expect(await reopened.readActionMark(AdFormat.rewarded), isNull);
  });

  test('skips stored timestamps that do not parse', () async {
    SharedPreferences.setMockInitialValues({
      'unified_ads_freq_interstitial': [
        'not-a-date',
        '2026-12-01T10:00:00.000Z',
      ],
    });

    final shows = await SharedPreferencesFrequencyStore().read(
      AdFormat.interstitial,
    );

    expect(shows, [DateTime.utc(2026, 12, 1, 10)]);
  });
}
