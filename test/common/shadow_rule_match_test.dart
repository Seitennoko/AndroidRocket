import 'dart:typed_data';

import 'package:fl_clash/common/geo_data.dart';
import 'package:fl_clash/common/shadow_rule_match.dart';
import 'package:flutter_test/flutter_test.dart';

GeoData _geo() {
  return GeoData(
    sites: {
      'cn': [const GeoDomainEntry(2, 'example.cn', {})],
      'geolocation-!cn': [const GeoDomainEntry(2, 'foreign.example.com', {})],
    },
    ips: {
      'cn': [
        GeoCidr(Uint8List.fromList([203, 0, 113, 0]), 24),
      ],
    },
  );
}

const _tail = [
  'GEOSITE,cn,DIRECT',
  'GEOSITE,geolocation-!cn,總開關',
  'GEOIP,CN,DIRECT',
  'MATCH,總開關',
];

void main() {
  group('parseIpLiteral', () {
    test('ipv4 and ipv6 forms', () {
      expect(
        parseIpLiteral('203.0.113.7'),
        equals(Uint8List.fromList([203, 0, 113, 7])),
      );
      expect(parseIpLiteral('203.0.113.256'), isNull);
      expect(parseIpLiteral('example.com'), isNull);
      final v6 = parseIpLiteral('2001:db8::1');
      expect(v6, isNotNull);
      expect(v6![0], 0x20);
      expect(v6[15], 1);
      expect(parseIpLiteral('2001:db8:::1'), isNull);
      expect(parseIpLiteral('::ffff:203.0.113.7')![12], 203);
    });
  });

  group('shadowMatchRule', () {
    test('geosite order decides before geoip', () {
      final verdict = shadowMatchRule(
        query: const ShadowRuleQuery(host: 'www.example.cn'),
        rules: _tail,
        geo: _geo(),
      );
      expect(verdict.matched?.rule, 'GEOSITE,cn,DIRECT');
      expect(verdict.matched?.target, 'DIRECT');
      expect(verdict.provisional, isFalse);
    });

    test('foreign domain takes the geolocation rule', () {
      final verdict = shadowMatchRule(
        query: const ShadowRuleQuery(host: 'cdn.foreign.example.com'),
        rules: _tail,
        geo: _geo(),
      );
      expect(verdict.matched?.target, '總開關');
      expect(verdict.matched?.rule, 'GEOSITE,geolocation-!cn,總開關');
    });

    test('ip input skips domain rules and hits geoip', () {
      final verdict = shadowMatchRule(
        query: const ShadowRuleQuery(host: '203.0.113.7'),
        rules: _tail,
        geo: _geo(),
      );
      expect(verdict.matched?.rule, 'GEOIP,CN,DIRECT');
    });

    test('domain geoip needs resolution', () {
      final unresolved = shadowMatchRule(
        query: const ShadowRuleQuery(host: 'unknown.example.org'),
        rules: _tail,
        geo: _geo(),
      );
      expect(unresolved.matched?.rule, 'MATCH,總開關');
      expect(unresolved.undecided, contains('GEOIP,CN,DIRECT'));
      expect(unresolved.provisional, isTrue);

      final resolved = shadowMatchRule(
        query: ShadowRuleQuery(
          host: 'unknown.example.org',
          resolvedIps: [
            Uint8List.fromList([203, 0, 113, 7]),
          ],
        ),
        rules: _tail,
        geo: _geo(),
      );
      expect(resolved.matched?.rule, 'GEOIP,CN,DIRECT');
      expect(resolved.resolvedIps, ['203.0.113.7']);
    });

    test('no-resolve ip rules miss for domains', () {
      final verdict = shadowMatchRule(
        query: ShadowRuleQuery(
          host: 'unknown.example.org',
          resolvedIps: [
            Uint8List.fromList([203, 0, 113, 7]),
          ],
        ),
        rules: const ['IP-CIDR,203.0.113.0/24,DIRECT,no-resolve', 'MATCH,總開關'],
        geo: _geo(),
      );
      expect(verdict.matched?.rule, 'MATCH,總開關');
      expect(verdict.provisional, isFalse);
    });

    test('udp gates and sub-rule port routing', () {
      final rules = [
        'SUB-RULE,(AND,((NETWORK,UDP),(DST-PORT,53))),__sr_udp',
        'NETWORK,UDP,DIRECT',
        ..._tail,
      ];
      final subRules = {'__sr_udp': _tail};
      final dns = shadowMatchRule(
        query: const ShadowRuleQuery(
          host: 'www.example.cn',
          dstPort: 53,
          network: 'udp',
        ),
        rules: rules,
        subRules: subRules,
        geo: _geo(),
      );
      expect(dns.matched?.rule, 'GEOSITE,cn,DIRECT');
      expect(dns.matched?.subRule, '__sr_udp');

      final quic = shadowMatchRule(
        query: const ShadowRuleQuery(
          host: 'cdn.foreign.example.com',
          dstPort: 443,
          network: 'udp',
        ),
        rules: rules,
        subRules: subRules,
        geo: _geo(),
      );
      expect(quic.matched?.rule, 'NETWORK,UDP,DIRECT');

      final tcp = shadowMatchRule(
        query: const ShadowRuleQuery(host: 'cdn.foreign.example.com'),
        rules: rules,
        subRules: subRules,
        geo: _geo(),
      );
      expect(tcp.matched?.rule, 'GEOSITE,geolocation-!cn,總開關');
    });

    test('process rules stay undecided and mark the match provisional', () {
      final verdict = shadowMatchRule(
        query: const ShadowRuleQuery(host: 'www.example.cn'),
        rules: const ['PROCESS-NAME,example.app,DIRECT', ..._tail],
        geo: _geo(),
      );
      expect(verdict.matched?.rule, 'GEOSITE,cn,DIRECT');
      expect(verdict.undecided, ['PROCESS-NAME,example.app,DIRECT']);
      expect(verdict.provisional, isTrue);
    });

    test('missing geo data leaves geo rules undecided', () {
      final verdict = shadowMatchRule(
        query: const ShadowRuleQuery(host: 'www.example.cn'),
        rules: _tail,
      );
      expect(verdict.matched?.rule, 'MATCH,總開關');
      expect(verdict.undecided, hasLength(3));
    });

    test('domain rules and port ranges', () {
      final verdict = shadowMatchRule(
        query: const ShadowRuleQuery(host: 'api.example.com', dstPort: 8443),
        rules: const [
          'DOMAIN-SUFFIX,example.com,用戶組',
          'DST-PORT,8000-9000,DIRECT',
          'MATCH,總開關',
        ],
      );
      expect(verdict.matched?.target, '用戶組');

      final byPort = shadowMatchRule(
        query: const ShadowRuleQuery(host: 'other.example.org', dstPort: 8443),
        rules: const ['DST-PORT,8000-9000/443,DIRECT', 'MATCH,總開關'],
      );
      expect(byPort.matched?.target, 'DIRECT');
    });
  });

  group('shadowGeoNeeds', () {
    test('collects categories and countries through logic and sub-rules', () {
      final needs = shadowGeoNeeds(
        const [
          'GEOSITE,google,總開關',
          'AND,((GEOIP,US),(NETWORK,TCP)),總開關',
          'SUB-RULE,(NETWORK,UDP),__sr_udp',
        ],
        const {
          '__sr_udp': ['GEOSITE,cn,DIRECT', 'GEOIP,CN,DIRECT'],
        },
      );
      expect(needs.categories, {'google', 'cn'});
      expect(needs.countries, {'us', 'cn'});
    });
  });
}
