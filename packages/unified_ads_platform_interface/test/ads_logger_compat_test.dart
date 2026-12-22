import 'package:flutter_test/flutter_test.dart';
import 'package:unified_ads_platform_interface/unified_ads_platform_interface.dart';

void main() {
  test('deprecated AdsLogger.current setter forwards to setLogger', () {
    final records = <AdsLogRecord>[];
    final logger = AdsLogger(level: AdsLogLevel.info, sink: records.add);

    // 1.1.0-style assignment must keep compiling and working in 1.2.0.
    // ignore: deprecated_member_use_from_same_package
    AdsLogger.current = logger;

    expect(AdsLogger.current, same(logger));
    AdsLogger.current.info('hello');
    expect(records.map((r) => r.message), ['hello']);

    AdsLogger.setLogger(AdsLogger.silent);
    expect(AdsLogger.current, same(AdsLogger.silent));
  });
}
