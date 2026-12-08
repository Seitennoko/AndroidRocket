import 'package:fl_clash/common/constant.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('task switcher title is RocketClash, UA identity stays FlClash', () {
    expect(appTitle, 'RocketClash');
    expect(appName, 'FlClash');
  });
}
