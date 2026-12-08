import 'package:fl_clash/common/common.dart';
import 'package:flutter_test/flutter_test.dart';

Map<String, dynamic> subscriptionConfig() => {
  'proxies': [
    {'name': 'HK-1', 'type': 'ss', 'server': 'hk.example.com', 'port': 8388},
    {'name': 'JP-1', 'type': 'ss', 'server': 'jp.example.com', 'port': 8388},
    {'name': 'shared', 'type': 'vmess', 'server': 'a.example.com', 'port': 443},
  ],
  'proxy-groups': [
    {
      'name': '人工智能',
      'type': 'select',
      'proxies': ['HK-1', 'JP-1'],
    },
    {
      'name': 'Auto',
      'type': 'url-test',
      'proxies': ['HK-1'],
      'url': 'https://example.com/generate_204',
      'interval': 300,
    },
  ],
  'rules': ['DOMAIN-SUFFIX,example.com,人工智能', 'MATCH,人工智能'],
};

Map<String, dynamic> secondConfig() => {
  'proxies': [
    {
      'name': 'shared',
      'type': 'trojan',
      'server': 'b.example.com',
      'port': 443,
    },
    {'name': 'US-1', 'type': 'ss', 'server': 'us.example.com', 'port': 8388},
  ],
  'proxy-providers': {
    'remote': {
      'type': 'http',
      'url': 'https://example.com/provider',
      'path': './remote.yaml',
      'interval': 3600,
    },
  },
  'proxy-groups': [
    {
      'name': 'Main',
      'type': 'select',
      'proxies': ['US-1'],
    },
  ],
  'rules': ['MATCH,Main'],
};

ShadowFoldInput twoSubscriptions({ShadowData data = const ShadowData()}) {
  return ShadowFoldInput(
    subscriptions: [
      ShadowSubscriptionInput(
        id: 1,
        label: '機場甲',
        config: subscriptionConfig(),
      ),
      ShadowSubscriptionInput(id: 2, label: '機場乙', config: secondConfig()),
    ],
    ownProxies: const [
      ShadowOwnProxyInput(
        id: 7,
        definition: {
          'name': 'landing',
          'type': 'socks5',
          'server': 'isp.example.com',
          'port': 1080,
        },
      ),
    ],
    data: data,
    providerNodes: const {
      'sub2-remote': [(name: '機場乙·remote-1', type: 'ss')],
    },
  );
}

List<Map<String, dynamic>> groupsOf(Map<String, dynamic> config) =>
    (config['proxy-groups'] as List).cast<Map<String, dynamic>>();

List<Map<String, dynamic>> proxiesOf(Map<String, dynamic> config) =>
    (config['proxies'] as List).cast<Map<String, dynamic>>();

Map<String, dynamic> groupNamed(Map<String, dynamic> config, String name) =>
    groupsOf(config).firstWhere((group) => group['name'] == name);

void main() {
  group('buildShadowConfig', () {
    test('two subscriptions merge with no group or rule leakage', () {
      final result = buildShadowConfig(twoSubscriptions());
      final names = [
        for (final group in groupsOf(result.config)) group['name'],
      ];
      expect(names, isNot(contains('人工智能')));
      expect(names, isNot(contains('Auto')));
      expect(names, isNot(contains('Main')));
      final rules = (result.config['rules'] as List).cast<String>();
      expect(rules, [
        'GEOSITE,cn,DIRECT',
        'GEOSITE,geolocation-!cn,總開關',
        'GEOIP,CN,DIRECT',
        'MATCH,總開關',
      ]);
      final master = groupNamed(result.config, '總開關');
      expect(master['proxies'], ['ISP', '前置', 'DIRECT']);
    });

    test('same node name in two subscriptions is disambiguated', () {
      final result = buildShadowConfig(twoSubscriptions());
      final names = [
        for (final proxy in proxiesOf(result.config)) proxy['name'],
      ];
      expect(names, contains('機場甲·shared'));
      expect(names, contains('機場乙·shared'));
      expect(names.toSet().length, names.length);
      final catalog = result.catalog;
      expect(catalog.byGeneratedName['機場甲·shared']?.subscriptionId, 1);
      expect(catalog.byGeneratedName['機場乙·shared']?.originalName, 'shared');
    });

    test('subscription groups list every node of their subscription', () {
      final result = buildShadowConfig(twoSubscriptions());
      final first = groupNamed(result.config, '__sr_sub_1');
      expect(first['proxies'], ['機場甲·HK-1', '機場甲·JP-1', '機場甲·shared']);
      final second = groupNamed(result.config, '__sr_sub_2');
      expect(second['use'], ['sub2-remote']);
      final front = groupNamed(result.config, '前置');
      expect(front['proxies'], ['__sr_sub_1', '__sr_sub_2']);
      expect(
        result.catalog.bySubscription[2]?.map((node) => node.originalName),
        containsAll(['shared', 'US-1', 'remote-1']),
      );
    });

    test('own node dialer through a subscription group reaches the config', () {
      final result = buildShadowConfig(
        twoSubscriptions(data: const ShadowData(ownDialers: {7: 's:1'})),
      );
      final landing = proxiesOf(
        result.config,
      ).firstWhere((proxy) => proxy['name'] == 'landing');
      expect(landing['dialer-proxy'], '__sr_sub_1');
      final isp = groupNamed(result.config, 'ISP');
      expect(isp['proxies'], contains('landing'));
      expect(result.catalog.own.single.isLanding, isTrue);
      expect(result.catalog.own.single.dialerName, '__sr_sub_1');
    });

    test('subscription node dialer makes it a landing node', () {
      final result = buildShadowConfig(
        twoSubscriptions(
          data: const ShadowData(
            nodeDialers: {
              1: {'HK-1': 's:2'},
            },
          ),
        ),
      );
      final hk = proxiesOf(
        result.config,
      ).firstWhere((proxy) => proxy['name'] == '機場甲·HK-1');
      expect(hk['dialer-proxy'], '__sr_sub_2');
      final isp = groupNamed(result.config, 'ISP');
      expect(isp['proxies'], contains('機場甲·HK-1'));
    });

    test('provider node dialer clones the provider and excludes the node', () {
      final result = buildShadowConfig(
        twoSubscriptions(
          data: const ShadowData(
            nodeDialers: {
              2: {'remote-1': 's:1'},
            },
          ),
        ),
      );
      final providers = (result.config['proxy-providers'] as Map)
          .cast<String, dynamic>();
      final clone = providers['sub2-remote-sr-0'] as Map<String, dynamic>;
      expect(clone['dialer-proxy'], '__sr_sub_1');
      expect(clone['filter'], r'^remote-1$');
      final original = providers['sub2-remote'] as Map<String, dynamic>;
      expect(original['exclude-filter'], r'^remote-1$');
      final override = original['override'] as Map<String, dynamic>;
      expect(override['additional-prefix'], '機場乙·');
      final isp = groupNamed(result.config, 'ISP');
      expect(isp['proxies'], contains('機場乙·remote-1'));
    });

    test('a dialer loop is dropped with a warning', () {
      final result = buildShadowConfig(
        twoSubscriptions(
          data: const ShadowData(
            ownDialers: {7: 'n:1:HK-1'},
            nodeDialers: {
              1: {'HK-1': 'o:7'},
            },
          ),
        ),
      );
      final landing = proxiesOf(
        result.config,
      ).firstWhere((proxy) => proxy['name'] == 'landing');
      final hk = proxiesOf(
        result.config,
      ).firstWhere((proxy) => proxy['name'] == '機場甲·HK-1');
      final dialered = [
        landing['dialer-proxy'],
        hk['dialer-proxy'],
      ].whereType<String>().length;
      expect(dialered, 1);
      expect(result.warnings.join(), contains('回環'));
    });

    test('user groups resolve checked members and filter hits', () {
      final result = buildShadowConfig(
        twoSubscriptions(
          data: const ShadowData(
            groups: [
              ShadowGroup(
                id: 1,
                name: '日本AI',
                memberRefs: ['n:2:US-1'],
                filter: 'JP|HK',
              ),
            ],
            rules: [
              ShadowRule(
                id: 2,
                type: 'DOMAIN-SUFFIX',
                value: 'example.com',
                target: 'g:1',
              ),
            ],
          ),
        ),
      );
      final group = groupNamed(result.config, '日本AI');
      expect(
        group['proxies'],
        containsAll(['機場乙·US-1', '機場甲·JP-1', '機場甲·HK-1']),
      );
      expect(group['use'], ['sub2-remote']);
      expect(group['filter'], 'JP|HK');
      final front = groupNamed(result.config, '前置');
      expect((front['proxies'] as List).first, '日本AI');
      final rules = (result.config['rules'] as List).cast<String>();
      expect(rules.first, 'DOMAIN-SUFFIX,example.com,日本AI');
    });

    test('rules with dead targets are dropped, defaults stay', () {
      final result = buildShadowConfig(
        twoSubscriptions(
          data: const ShadowData(
            rules: [
              ShadowRule(
                id: 1,
                type: 'DOMAIN',
                value: 'a.test',
                target: 'g:99',
              ),
              ShadowRule(id: 2, type: 'USER-AGENT', value: 'x'),
              ShadowRule(id: 3, type: 'GEOIP', value: 'JP', target: 'DIRECT'),
            ],
          ),
        ),
      );
      final rules = (result.config['rules'] as List).cast<String>();
      expect(rules, [
        'GEOIP,JP,DIRECT',
        'GEOSITE,cn,DIRECT',
        'GEOSITE,geolocation-!cn,總開關',
        'GEOIP,CN,DIRECT',
        'MATCH,總開關',
      ]);
      expect(result.warnings.length, greaterThanOrEqualTo(2));
    });

    test('subscription filter and cap trim inline nodes', () {
      final result = buildShadowConfig(
        ShadowFoldInput(
          subscriptions: [
            ShadowSubscriptionInput(
              id: 1,
              label: '機場甲',
              config: subscriptionConfig(),
              settings: const SubscriptionSettings(
                filter: 'HK JP',
                maxNodes: 1,
              ),
            ),
          ],
        ),
      );
      expect(result.catalog.bySubscription[1]!.length, 1);
      expect(result.catalog.bySubscription[1]!.single.originalName, 'HK-1');
    });

    test('tri-state options override inline nodes and providers', () {
      final result = buildShadowConfig(
        ShadowFoldInput(
          subscriptions: [
            ShadowSubscriptionInput(
              id: 2,
              label: '機場乙',
              config: secondConfig(),
              settings: const SubscriptionSettings(
                udp: ShadowTriState.on,
                skipCertVerify: ShadowTriState.off,
                userAgent: 'TestAgent/1.0',
              ),
            ),
          ],
        ),
      );
      final us = proxiesOf(
        result.config,
      ).firstWhere((proxy) => proxy['name'] == '機場乙·US-1');
      expect(us['udp'], isTrue);
      expect(us['skip-cert-verify'], isFalse);
      final providers = (result.config['proxy-providers'] as Map)
          .cast<String, dynamic>();
      final remote = providers['sub2-remote'] as Map<String, dynamic>;
      final override = remote['override'] as Map<String, dynamic>;
      expect(override['udp'], isTrue);
      final header = remote['header'] as Map<String, dynamic>;
      expect(header['User-Agent'], ['TestAgent/1.0']);
    });

    test('deleting a subscription removes only its nodes and group', () {
      final before = buildShadowConfig(twoSubscriptions());
      expect(before.catalog.subGroupNames.keys, containsAll([1, 2]));
      final after = buildShadowConfig(
        ShadowFoldInput(
          subscriptions: [
            ShadowSubscriptionInput(
              id: 1,
              label: '機場甲',
              config: subscriptionConfig(),
            ),
          ],
          data: const ShadowData(
            nodeDialers: {
              2: {'US-1': 's:1'},
            },
          ),
        ),
      );
      expect(after.catalog.subGroupNames.keys, [1]);
      expect(after.catalog.bySubscription.keys, [1]);
      final names = [
        for (final proxy in proxiesOf(after.config)) proxy['name'],
      ];
      expect(names, isNot(contains('機場乙·US-1')));
      expect(after.config.containsKey('proxy-providers'), isFalse);
    });

    test('renaming a subscription keeps dialer references resolving', () {
      final result = buildShadowConfig(
        ShadowFoldInput(
          subscriptions: [
            ShadowSubscriptionInput(
              id: 1,
              label: '新名字',
              config: subscriptionConfig(),
            ),
            ShadowSubscriptionInput(
              id: 2,
              label: '機場乙',
              config: secondConfig(),
            ),
          ],
          ownProxies: const [
            ShadowOwnProxyInput(
              id: 7,
              definition: {
                'name': 'landing',
                'type': 'socks5',
                'server': 'isp.example.com',
                'port': 1080,
              },
            ),
          ],
          data: const ShadowData(ownDialers: {7: 'n:1:HK-1'}),
        ),
      );
      final landing = proxiesOf(
        result.config,
      ).firstWhere((proxy) => proxy['name'] == 'landing');
      expect(landing['dialer-proxy'], '新名字·HK-1');
    });

    test('own nodes alone still generate a working master switch', () {
      final result = buildShadowConfig(
        const ShadowFoldInput(
          ownProxies: [
            ShadowOwnProxyInput(
              id: 7,
              definition: {
                'name': 'landing',
                'type': 'socks5',
                'server': 'isp.example.com',
                'port': 1080,
              },
            ),
          ],
        ),
      );
      final master = groupNamed(result.config, '總開關');
      expect(master['proxies'], ['ISP', 'DIRECT']);
      expect(result.catalog.masterName, '總開關');
    });

    test('no nodes at all falls back to direct match', () {
      final result = buildShadowConfig(const ShadowFoldInput());
      expect(result.catalog.masterName, isNull);
      final rules = (result.config['rules'] as List).cast<String>();
      expect(rules.last, 'MATCH,DIRECT');
    });

    test('domain shortcuts precede GEOIP so categorized domains '
        'match without a real resolution', () {
      final result = buildShadowConfig(
        twoSubscriptions(
          data: const ShadowData(
            rules: [
              ShadowRule(
                id: 1,
                type: 'DOMAIN-SUFFIX',
                value: 'video.example',
                target: 'DIRECT',
              ),
            ],
          ),
        ),
      );
      final rules = (result.config['rules'] as List).cast<String>();
      expect(rules.first, 'DOMAIN-SUFFIX,video.example,DIRECT');
      expect(
        rules.indexOf('GEOSITE,cn,DIRECT'),
        lessThan(rules.indexOf('GEOIP,CN,DIRECT')),
      );
      expect(
        rules.indexOf('GEOSITE,geolocation-!cn,總開關'),
        lessThan(rules.indexOf('GEOIP,CN,DIRECT')),
      );
      expect(rules.last, 'MATCH,總開關');
    });

    test('default UDP settings reproduce the baseline rule chain', () {
      final result = buildShadowConfig(
        twoSubscriptions(
          data: const ShadowData(
            rules: [
              ShadowRule(
                id: 1,
                type: 'DOMAIN-SUFFIX',
                value: 'video.example',
                target: 'DIRECT',
              ),
            ],
          ),
        ),
      );
      final rules = (result.config['rules'] as List).cast<String>();
      expect(rules, [
        'DOMAIN-SUFFIX,video.example,DIRECT',
        'GEOSITE,cn,DIRECT',
        'GEOSITE,geolocation-!cn,總開關',
        'GEOIP,CN,DIRECT',
        'MATCH,總開關',
      ]);
      expect(result.config.containsKey('sub-rules'), isFalse);
    });

    test('UDP forwarding off sends all UDP direct before user rules', () {
      final result = buildShadowConfig(
        twoSubscriptions(
          data: const ShadowData(
            udp: ShadowUdpSettings(forward: false),
            rules: [
              ShadowRule(
                id: 1,
                type: 'NETWORK',
                value: 'UDP',
                target: shadowMasterTarget,
              ),
            ],
          ),
        ),
      );
      final rules = (result.config['rules'] as List).cast<String>();
      expect(rules.first, 'NETWORK,UDP,DIRECT');
      expect(rules, contains('NETWORK,UDP,總開關'));
    });

    test('STUN blocking rejects STUN before the UDP direct gate', () {
      final result = buildShadowConfig(
        twoSubscriptions(
          data: const ShadowData(
            udp: ShadowUdpSettings(forward: false, blockStun: true),
          ),
        ),
      );
      final rules = (result.config['rules'] as List).cast<String>();
      expect(rules.sublist(0, 4), [
        'DST-PORT,3478,REJECT',
        'DST-PORT,5349,REJECT',
        'DOMAIN-KEYWORD,stun,REJECT',
        'NETWORK,UDP,DIRECT',
      ]);
    });

    test('allowed ports gate UDP through a sub-rule chain', () {
      final result = buildShadowConfig(
        twoSubscriptions(
          data: const ShadowData(
            udp: ShadowUdpSettings(allowedPorts: '53, 443, 1000-2000'),
            rules: [
              ShadowRule(
                id: 1,
                type: 'DOMAIN-SUFFIX',
                value: 'video.example',
                target: 'DIRECT',
              ),
            ],
          ),
        ),
      );
      final rules = (result.config['rules'] as List).cast<String>();
      expect(
        rules.first,
        'SUB-RULE,(AND,((NETWORK,UDP),(DST-PORT,53/443/1000-2000))),'
        '__sr_udp',
      );
      expect(rules[1], 'NETWORK,UDP,DIRECT');
      final subRules = (result.config['sub-rules'] as Map)
          .cast<String, dynamic>();
      expect((subRules['__sr_udp'] as List).cast<String>(), [
        'DOMAIN-SUFFIX,video.example,DIRECT',
        'GEOSITE,cn,DIRECT',
        'GEOSITE,geolocation-!cn,總開關',
        'GEOIP,CN,DIRECT',
        'MATCH,總開關',
      ]);
      expect(
        rules.indexOf('GEOSITE,cn,DIRECT'),
        lessThan(rules.indexOf('GEOIP,CN,DIRECT')),
      );
    });

    test('allowed ports 0 allows no UDP forwarding', () {
      final result = buildShadowConfig(
        twoSubscriptions(
          data: const ShadowData(udp: ShadowUdpSettings(allowedPorts: '0')),
        ),
      );
      final rules = (result.config['rules'] as List).cast<String>();
      expect(rules.first, 'NETWORK,UDP,DIRECT');
      expect(result.config.containsKey('sub-rules'), isFalse);
    });

    test('invalid allowed ports warn and leave the chain untouched', () {
      final result = buildShadowConfig(
        twoSubscriptions(
          data: const ShadowData(udp: ShadowUdpSettings(allowedPorts: 'abc')),
        ),
      );
      final rules = (result.config['rules'] as List).cast<String>();
      expect(rules.first, 'GEOSITE,cn,DIRECT');
      expect(result.warnings.join(), contains('UDP 允許埠'));
    });

    test('UDP settings survive the ShadowData round trip', () {
      const data = ShadowData(
        sortByDelay: true,
        udp: ShadowUdpSettings(
          forward: false,
          blockStun: true,
          allowedPorts: '53,443',
        ),
      );
      expect(ShadowData.decode(data.encode()).udp, data.udp);
      expect(ShadowData.decode(data.encode()).sortByDelay, isTrue);
      expect(ShadowData.decode('{"nextId":1}').sortByDelay, isFalse);
      expect(
        const ShadowData().encode(),
        isNot(contains('"udp"')),
        reason: 'defaults stay out of the stored form',
      );
      expect(ShadowData.decode('{"nextId":1}').udp, const ShadowUdpSettings());
    });

    test('empty user group is skipped with a warning', () {
      final result = buildShadowConfig(
        twoSubscriptions(
          data: const ShadowData(groups: [ShadowGroup(id: 1, name: '空組')]),
        ),
      );
      final names = [
        for (final group in groupsOf(result.config)) group['name'],
      ];
      expect(names, isNot(contains('空組')));
      expect(result.warnings.join(), contains('空組'));
    });

    test('underlying sections pass through verbatim', () {
      final result = buildShadowConfig(
        const ShadowFoldInput(
          baseConfig: {
            'dns': {
              'enable': true,
              'enhanced-mode': 'fake-ip',
              'nameserver': ['https://dns.example.com/dns-query'],
            },
            'profile': {'store-fake-ip': false},
          },
        ),
      );
      final dns = result.config['dns'] as Map;
      expect(dns, {
        'enable': true,
        'enhanced-mode': 'fake-ip',
        'nameserver': ['https://dns.example.com/dns-query'],
      });
      expect((result.config['profile'] as Map)['store-fake-ip'], isFalse);
      expect(result.config.containsKey('sniffer'), isFalse);
      expect(result.config.containsKey('unified-delay'), isFalse);
      expect(result.config.containsKey('tcp-concurrent'), isFalse);
      expect(result.config.containsKey('mode'), isFalse);
    });

    test('container direct nameserver and sniff entries survive', () {
      final result = buildShadowConfig(
        const ShadowFoldInput(
          baseConfig: {
            'dns': {
              'enable': true,
              'direct-nameserver': ['9.9.9.9'],
              'nameserver-policy': {'+.example.com': '1.1.1.1'},
            },
            'sniffer': {
              'enable': false,
              'override-destination': false,
              'sniff': {
                'TLS': {
                  'ports': ['443'],
                },
              },
            },
          },
        ),
      );
      final dns = result.config['dns'] as Map;
      expect(dns['direct-nameserver'], ['9.9.9.9']);
      final policy = dns['nameserver-policy'] as Map;
      expect(policy['+.example.com'], '1.1.1.1');
      expect(policy.containsKey('geosite:cn'), isFalse);
      final sniffer = result.config['sniffer'] as Map;
      expect(sniffer['enable'], isFalse);
      expect(sniffer['override-destination'], isFalse);
      final sniff = sniffer['sniff'] as Map;
      expect((sniff['TLS'] as Map)['ports'], ['443']);
      expect(sniff.keys, isNot(contains('HTTP')));
      expect(sniff.keys, isNot(contains('QUIC')));
    });

    test('dangling nameserver detours remap to the master group', () {
      final input = twoSubscriptions();
      final result = buildShadowConfig(
        ShadowFoldInput(
          subscriptions: input.subscriptions,
          ownProxies: input.ownProxies,
          data: input.data,
          providerNodes: input.providerNodes,
          baseConfig: const {
            'dns': {
              'enable': true,
              'enhanced-mode': 'fake-ip',
              'nameserver': [
                'https://dns.google/dns-query#節點選擇',
                '8.8.8.8',
                'https://doh.pub/dns-query',
                'https://dns.alidns.com/dns-query#DIRECT',
              ],
              'nameserver-policy': {
                'geosite:cn': ['223.5.5.5#節點選擇'],
              },
              'direct-nameserver': ['https://dns.google/dns-query#節點選擇'],
            },
          },
        ),
      );
      final dns = result.config['dns'] as Map;
      expect(dns['nameserver'], [
        'https://dns.google/dns-query#總開關',
        '8.8.8.8',
        'https://doh.pub/dns-query',
        'https://dns.alidns.com/dns-query#DIRECT',
      ]);
      final policy = dns['nameserver-policy'] as Map;
      expect(policy['geosite:cn'], ['223.5.5.5#總開關']);
      expect(dns['direct-nameserver'], ['https://dns.google/dns-query#總開關']);
    });

    test('detour drops when no master group exists', () {
      final result = buildShadowConfig(
        const ShadowFoldInput(
          baseConfig: {
            'dns': {
              'enable': true,
              'nameserver': ['https://dns.google/dns-query#節點選擇'],
            },
          },
        ),
      );
      final dns = result.config['dns'] as Map;
      expect(dns['nameserver'], ['https://dns.google/dns-query']);
    });

    test('nameserver lists stay verbatim apart from detour mapping', () {
      final input = twoSubscriptions();
      final result = buildShadowConfig(
        ShadowFoldInput(
          subscriptions: input.subscriptions,
          ownProxies: input.ownProxies,
          data: input.data,
          providerNodes: input.providerNodes,
          baseConfig: const {
            'dns': {
              'enable': true,
              'enhanced-mode': 'fake-ip',
              'respect-rules': true,
              'nameserver': [
                'https://dns.google/dns-query#節點選擇',
                'https://cloudflare-dns.com/dns-query',
              ],
              'proxy-server-nameserver': [
                'https://dns.google/dns-query',
                '223.5.5.5',
                'udp://9.9.9.9',
                'https://dns.alidns.com/dns-query#節點選擇',
              ],
              'proxy-server-nameserver-policy': {
                '+.example.com': ['https://doh.pub/dns-query'],
                '+.other.example': ['https://dns.google/dns-query'],
              },
              'default-nameserver': ['system', 'https://dns.google/dns-query'],
            },
          },
        ),
      );
      final dns = result.config['dns'] as Map;
      expect(dns['default-nameserver'], [
        'system',
        'https://dns.google/dns-query',
      ]);
      expect(dns['proxy-server-nameserver'], [
        'https://dns.google/dns-query',
        '223.5.5.5',
        'udp://9.9.9.9',
        'https://dns.alidns.com/dns-query#總開關',
      ]);
      expect(dns.containsKey('direct-nameserver'), isFalse);
      final proxyPolicy = dns['proxy-server-nameserver-policy'] as Map;
      expect(proxyPolicy['+.example.com'], ['https://doh.pub/dns-query']);
      expect(proxyPolicy['+.other.example'], ['https://dns.google/dns-query']);
      expect(dns['nameserver'], [
        'https://dns.google/dns-query#總開關',
        'https://cloudflare-dns.com/dns-query',
      ]);
      expect(dns['respect-rules'], isTrue);
    });

    test('airport-shaped template yields a core-loadable dns', () {
      final input = twoSubscriptions();
      final result = buildShadowConfig(
        ShadowFoldInput(
          subscriptions: input.subscriptions,
          ownProxies: input.ownProxies,
          data: const ShadowData(ownDialers: {7: 's:1'}, currentNodeRef: 'o:7'),
          providerNodes: input.providerNodes,
          baseConfig: const {
            'dns': {
              'enable': true,
              'listen': '0.0.0.0:53',
              'enhanced-mode': 'fake-ip',
              'fake-ip-range': '198.18.0.1/16',
              'respect-rules': true,
              'nameserver': [
                'https://dns.google/dns-query#🚀 节点选择',
                'https://cloudflare-dns.com/dns-query#🚀 节点选择',
                '223.5.5.5',
              ],
              'fallback': ['https://dns.google/dns-query#🚀 节点选择'],
              'nameserver-policy': {
                'geosite:cn': ['https://dns.alidns.com/dns-query'],
                'geosite:private': ['system'],
              },
              'default-nameserver': ['223.5.5.5', '119.29.29.29'],
              'proxy-server-nameserver': ['https://dns.alidns.com/dns-query'],
            },
            'sniffer': {
              'enable': true,
              'sniff': {
                'TLS': {
                  'ports': ['443', '8443'],
                },
                'HTTP': {
                  'ports': ['80', '8080-8880'],
                },
              },
            },
            'tun': {'endpoint-independent-nat': true, 'mtu': 1400},
            'global-client-fingerprint': 'chrome',
          },
        ),
      );
      final dns = result.config['dns'] as Map;
      final groupNames = {
        for (final group in groupsOf(result.config)) group['name'] as String,
        'DIRECT',
        'GLOBAL',
      };
      Iterable<String> detoursOf(Object? value) sync* {
        final entries = switch (value) {
          final List list => list,
          final String text => [text],
          _ => const [],
        };
        for (final entry in entries) {
          final text = entry.toString();
          final hash = text.indexOf('#');
          if (hash >= 0) {
            yield text.substring(hash + 1);
          }
        }
      }

      for (final key in ['nameserver', 'fallback']) {
        for (final detour in detoursOf(dns[key])) {
          expect(groupNames, contains(detour), reason: '$key: $detour');
        }
      }
      expect((dns['nameserver'] as List), isNotEmpty);
      expect(
        (dns['nameserver'] as List).first,
        'https://dns.google/dns-query#總開關',
      );
      expect(dns['fallback'], ['https://dns.google/dns-query#總開關']);
      expect(dns['proxy-server-nameserver'], [
        'https://dns.alidns.com/dns-query',
      ]);
      expect(result.config['global-client-fingerprint'], 'chrome');
      final tun = result.config['tun'] as Map;
      expect(tun['endpoint-independent-nat'], isTrue);
      expect(tun['mtu'], 1400);
      expect(dns.containsKey('direct-nameserver'), isFalse);
      expect(dns['default-nameserver'], ['223.5.5.5', '119.29.29.29']);
      expect(dns['nameserver'], [
        'https://dns.google/dns-query#總開關',
        'https://cloudflare-dns.com/dns-query#總開關',
        '223.5.5.5',
      ]);
      final sniffer = result.config['sniffer'] as Map;
      expect((sniffer['sniff'] as Map).keys, isNot(contains('QUIC')));
      final landing = proxiesOf(
        result.config,
      ).firstWhere((p) => p['name'] == 'landing');
      expect(landing['udp'], isTrue);
      expect(landing['dialer-proxy'], '__sr_sub_1');
    });

    test('generated config differs from base only structurally', () {
      const base = <String, dynamic>{
        'mixed-port': 7890,
        'mode': 'rule',
        'log-level': 'info',
        'global-client-fingerprint': 'chrome',
        'geodata-mode': true,
        'tun': {'enable': true, 'stack': 'mixed', 'mtu': 1400},
        'dns': {
          'enable': true,
          'enhanced-mode': 'fake-ip',
          'fake-ip-range': '198.18.0.1/16',
          'nameserver': ['https://dns.google/dns-query#🚀 节点选择', '223.5.5.5'],
          'fallback': ['https://cloudflare-dns.com/dns-query#🚀 节点选择'],
          'nameserver-policy': {
            'geosite:cn': ['https://dns.alidns.com/dns-query'],
          },
          'default-nameserver': ['223.5.5.5'],
        },
        'hosts': {'example.com': '127.0.0.1'},
        'sniffer': {
          'enable': true,
          'sniff': {
            'TLS': {
              'ports': ['443'],
            },
          },
        },
        'profile': {'store-selected': true, 'store-fake-ip': true},
        'proxies': [
          {
            'name': 'template-node',
            'type': 'ss',
            'server': 'a.example.com',
            'port': 8388,
          },
        ],
        'proxy-groups': [
          {
            'name': '🚀 节点选择',
            'type': 'select',
            'proxies': ['template-node'],
          },
        ],
        'rules': ['MATCH,🚀 节点选择'],
      };
      final input = twoSubscriptions();
      final result = buildShadowConfig(
        ShadowFoldInput(
          subscriptions: input.subscriptions,
          ownProxies: input.ownProxies,
          data: input.data,
          providerNodes: input.providerNodes,
          baseConfig: base,
        ),
      );
      const structural = {
        'proxies',
        'proxy-providers',
        'proxy-groups',
        'rules',
        // Rule structure the fold generates for the UDP port gate;
        // absent unless the user set allowed ports.
        'sub-rules',
      };
      String stripDetour(Object? value) => switch (value) {
        final List list => list.map(stripDetour).join('|'),
        final Map map =>
          map.entries.map((e) => '${e.key}=${stripDetour(e.value)}').join('|'),
        final String text => text.split('#').first,
        _ => '$value',
      };
      for (final key in base.keys) {
        if (structural.contains(key)) {
          continue;
        }
        expect(
          stripDetour(result.config[key]),
          stripDetour(base[key]),
          reason: 'underlying key $key must pass through',
        );
      }
      for (final key in result.config.keys) {
        expect(
          base.containsKey(key) || structural.contains(key),
          isTrue,
          reason: 'fold must not invent key $key',
        );
      }
      expect(result.config['mode'], 'rule');
    });

    test('a node named DIRECT never shadows the built-in outbound', () {
      final result = buildShadowConfig(
        const ShadowFoldInput(
          subscriptions: [
            ShadowSubscriptionInput(
              id: 1,
              label: '機場甲',
              config: {
                'proxies': [
                  {
                    'name': 'DIRECT',
                    'type': 'ss',
                    'server': 'direct.example.com',
                    'port': 8388,
                  },
                ],
              },
            ),
          ],
          ownProxies: [
            ShadowOwnProxyInput(
              id: 3,
              definition: {
                'name': 'DIRECT',
                'type': 'socks5',
                'server': 'isp.example.com',
                'port': 1080,
              },
            ),
          ],
          data: ShadowData(
            groups: [
              ShadowGroup(id: 9, name: 'DIRECT', memberRefs: ['o:3']),
            ],
          ),
        ),
      );
      final names = [
        for (final proxy in proxiesOf(result.config)) proxy['name'],
      ];
      expect(names, isNot(contains('DIRECT')));
      expect(names, containsAll(['機場甲·DIRECT', 'DIRECT (本地)']));
      final groupNames = [
        for (final group in groupsOf(result.config)) group['name'],
      ];
      expect(groupNames, isNot(contains('DIRECT')));
      expect(result.warnings.join(), contains('DIRECT'));
      final master = groupNamed(result.config, '總開關');
      expect(master['proxies'], contains('DIRECT'));
      final rules = (result.config['rules'] as List).cast<String>();
      expect(rules, contains('GEOIP,CN,DIRECT'));
    });

    test('own nodes default udp on, explicit off survives', () {
      final result = buildShadowConfig(
        const ShadowFoldInput(
          ownProxies: [
            ShadowOwnProxyInput(
              id: 1,
              definition: {
                'name': 'landing',
                'type': 'socks5',
                'server': 'isp.example.com',
                'port': 1080,
              },
            ),
            ShadowOwnProxyInput(
              id: 2,
              definition: {
                'name': 'quiet',
                'type': 'http',
                'server': 'proxy.example.com',
                'port': 8080,
                'udp': false,
              },
            ),
          ],
        ),
      );
      final proxies = proxiesOf(result.config);
      final landing = proxies.firstWhere((p) => p['name'] == 'landing');
      final quiet = proxies.firstWhere((p) => p['name'] == 'quiet');
      expect(landing['udp'], isTrue);
      expect(quiet['udp'], isFalse);
    });

    test('url-test groups default to the http test url', () {
      final result = buildShadowConfig(
        twoSubscriptions(
          data: const ShadowData(
            groups: [
              ShadowGroup(
                id: 1,
                name: '自動',
                type: ShadowGroupType.urlTest,
                memberRefs: ['n:1:HK-1'],
              ),
            ],
          ),
        ),
      );
      final group = groupNamed(result.config, '自動');
      expect(group['url'], 'http://www.gstatic.com/generate_204');
    });

    test('group filter pattern steps over the prefix anchor', () {
      expect(shadowGroupFilterPattern('^日本'), r'^(?:[^·]*·)?日本');
      expect(shadowGroupFilterPattern('日本'), '日本');
      expect(shadowFilterMatches('HK JP', 'JP-1'), isTrue);
      expect(shadowFilterMatches('HK JP', 'US-1'), isFalse);
      expect(shadowFilterMatches(r'^JP-\d+$', 'JP-1'), isTrue);
      expect(shadowFilterPattern('HK JP'), 'HK|JP');
    });
  });
}
