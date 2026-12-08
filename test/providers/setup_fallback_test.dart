import 'package:fl_clash/providers/action.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('configFallbackYaml', () {
    test('restores the last accepted YAML after a rejection', () {
      expect(
        configFallbackYaml(
          lastGoodYaml: 'good',
          attemptedYaml: 'bad',
          fileBased: true,
        ),
        'good',
      );
    });

    test('never restores the attempted YAML itself', () {
      expect(
        configFallbackYaml(
          lastGoodYaml: 'same',
          attemptedYaml: 'same',
          fileBased: true,
        ),
        isNull,
      );
    });

    test('no fallback without an accepted config', () {
      expect(
        configFallbackYaml(
          lastGoodYaml: null,
          attemptedYaml: 'bad',
          fileBased: true,
        ),
        isNull,
      );
    });

    test('no fallback for base-merged pushes', () {
      expect(
        configFallbackYaml(
          lastGoodYaml: 'good',
          attemptedYaml: 'bad',
          fileBased: false,
        ),
        isNull,
      );
    });
  });
}
