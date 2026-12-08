import 'package:fl_clash/common/common.dart';
import 'package:flutter_test/flutter_test.dart';

const sample = '''
[General]
bypass-system = true

[Proxy]
ServerA = ss, a.example.com, 8388, encrypt-method=aes-256-gcm, password=secret

[Proxy Group]
Proxy = select, ServerA, 日本AI
日本AI = select, policy-regex-filter=^(?=.*(JP|日本)), url=http://example.com/generate_204, interval=600
Auto = url-test, ServerA, url=http://example.com/generate_204, interval=300
Broken = select

[Rule]
DOMAIN-SUFFIX,example.com,日本AI
IP-CIDR,192.168.0.0/16,DIRECT,no-resolve
GEOIP,CN,DIRECT
USER-AGENT,WeChat*,Proxy
GARBAGE
FINAL,Proxy
''';

void main() {
  group('parseAppConf', () {
    var next = 0;
    int nextId() => ++next;

    setUp(() => next = 0);

    test('parses groups and rules, ignoring server sections', () {
      final result = parseAppConf(sample, nextId: nextId);
      expect(result.groups.map((group) => group.name), [
        'Proxy',
        '日本AI',
        'Auto',
        'Broken',
      ]);
      final japan = result.groups[1];
      expect(japan.filter, r'^(?=.*(JP|日本))');
      expect(japan.interval, 600);
      final proxy = result.groups[0];
      expect(proxy.memberRefs, contains(shadowNameRef('ServerA')));
      expect(proxy.memberRefs, contains(shadowGroupRef(japan.id)));
      final auto = result.groups[2];
      expect(auto.type, ShadowGroupType.urlTest);
      expect(auto.testUrl, 'http://example.com/generate_204');
    });

    test('maps FINAL to MATCH and PROXY to the master switch', () {
      final result = parseAppConf(sample, nextId: nextId);
      final japan = result.groups[1];
      expect(result.rules.length, 4);
      expect(result.rules[0].type, 'DOMAIN-SUFFIX');
      expect(result.rules[0].target, shadowGroupRef(japan.id));
      expect(result.rules[1].noResolve, isTrue);
      expect(result.rules[1].target, 'DIRECT');
      expect(result.rules[3].type, 'MATCH');
      expect(result.rules[3].target, shadowGroupRef(result.groups[0].id));

      final bare = parseAppConf('[Rule]\nFINAL,PROXY\n', nextId: nextId);
      expect(bare.rules.single.target, shadowMasterTarget);
    });

    test('unsupported and malformed lines warn instead of crashing', () {
      final result = parseAppConf(sample, nextId: nextId);
      expect(result.warnings.join('\n'), contains('USER-AGENT'));
      expect(result.warnings.join('\n'), contains('GARBAGE'));
    });

    test('a group line without an equals sign is skipped', () {
      final result = parseAppConf(
        '[Proxy Group]\nnot a group\n[Rule]\nFINAL,DIRECT\n',
        nextId: nextId,
      );
      expect(result.groups, isEmpty);
      expect(result.rules.single.type, 'MATCH');
      expect(result.warnings, isNotEmpty);
    });

    test('unknown rule targets fall back to the master switch', () {
      final result = parseAppConf(
        '[Rule]\nDOMAIN-SUFFIX,example.com,NoSuchGroup\n',
        nextId: nextId,
      );
      expect(result.rules.single.target, shadowMasterTarget);
      expect(result.warnings.join(), contains('NoSuchGroup'));
    });

    test('empty input imports nothing', () {
      final result = parseAppConf('', nextId: nextId);
      expect(result.groups, isEmpty);
      expect(result.rules, isEmpty);
      expect(result.warnings, isEmpty);
    });
  });
}
