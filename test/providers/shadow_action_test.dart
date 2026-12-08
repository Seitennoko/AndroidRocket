import 'dart:io';

import 'package:drift/native.dart';
import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/core/controller.dart';
import 'package:fl_clash/core/interface.dart';
import 'package:fl_clash/database/database.dart' hide CustomProxies;
import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/models/models.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:riverpod/riverpod.dart';

import '../helpers/app_paths.dart';
import '../helpers/preferences.dart';
import '../helpers/test_profiles.dart';

class _MockCore extends Mock implements CoreHandlerInterface {}

class _TestShadowData extends ShadowDataNotifier {
  _TestShadowData(this.initial);

  final ShadowData initial;

  @override
  ShadowData build() => initial;

  @override
  Future<void> save(ShadowData data) async {
    state = data;
  }
}

class _RecordingSetupAction extends SetupAction {
  int applyCount = 0;

  @override
  void applyProfileDebounce({bool silence = false, bool force = false}) {
    applyCount++;
  }
}

class _TestProfilesAction extends ProfilesAction {
  int updateCount = 0;

  @override
  Future<void> updateProfile(
    Profile profile, {
    bool showLoading = false,
  }) async {
    updateCount++;
    ref
        .read(profilesProvider.notifier)
        .put(profile.copyWith(lastUpdateDate: DateTime(2026, 12, 7)));
  }
}

class _TestCustomProxies extends CustomProxies {
  @override
  Stream<List<CustomProxy>> build() => Stream.value([
    CustomProxy.fromDefinition(const {
      'name': 'landing',
      'type': 'socks5',
      'server': 'isp.example.com',
      'port': 1080,
    }, id: 7),
  ]);
}

Map<String, dynamic> configA() => {
  'proxies': [
    {'name': 'HK-1', 'type': 'ss', 'server': 'hk.example.com', 'port': 8388},
    {'name': 'JP-1', 'type': 'ss', 'server': 'jp.example.com', 'port': 8388},
  ],
  'proxy-groups': [
    {
      'name': '人工智能',
      'type': 'select',
      'proxies': ['HK-1'],
    },
  ],
  'rules': ['MATCH,人工智能'],
};

Map<String, dynamic> configB() => {
  'proxies': [
    {'name': 'US-1', 'type': 'ss', 'server': 'us.example.com', 'port': 8388},
  ],
  'rules': ['MATCH,DIRECT'],
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _MockCore core;
  late _RecordingSetupAction setupAction;
  late Profile profileA;
  late Profile profileB;

  setUpAll(() async {
    await useAppPaths(Directory.systemTemp.createTempSync('shadow_test'));
    registerFallbackValue(
      const ChangeProxyParams(groupName: '', proxyName: ''),
    );
    registerFallbackValue(
      const TestDelayParams(proxyName: '', testUrl: '', timeout: 0),
    );
  });

  setUp(() async {
    await mockPreferences({});
    core = _MockCore();
    when(
      () => core.changeProxy(any()),
    ).thenAnswer((_) async => const ChangeProxyResult(changed: true));
    setupAction = _RecordingSetupAction();
    profileA = Profile.normal(label: '機場甲', url: 'https://a.example.com/sub');
    profileB = Profile.normal(label: '機場乙', url: 'https://b.example.com/sub');
  });

  ProviderContainer makeContainer({
    ShadowData data = const ShadowData(),
    List<Profile>? profiles,
  }) {
    final container = ProviderContainer(
      overrides: [
        currentProfileIdProvider.overrideWithBuild((_, _) => profileA.id),
        profilesProvider.overrideWith(
          () => TestProfiles(profiles ?? [profileA, profileB]),
        ),
        customProxiesProvider.overrideWith(_TestCustomProxies.new),
        shadowDataProvider.overrideWith(() => _TestShadowData(data)),
        setupActionProvider.overrideWith(() => setupAction),
        profilesActionProvider.overrideWith(_TestProfilesAction.new),
        coreHandlerProvider.overrideWithValue(CoreController.scoped(core)),
        subscriptionConfigsProvider.overrideWith(
          (ref) async => {profileA.id: configA(), profileB.id: configB()},
        ),
        patchClashConfigProvider.overrideWithBuild(
          (_, _) => const PatchClashConfig(),
        ),
      ],
    );
    addTearDown(container.dispose);
    container.listen(shadowDataProvider, (_, _) {});
    container.listen(groupsProvider, (_, _) {});
    container.listen(customProxiesProvider, (_, _) {});
    container.listen(shadowCatalogProvider, (_, _) {});
    return container;
  }

  void seedGroups(ProviderContainer container) {
    container.read(groupsProvider.notifier).value = [
      const Group(
        type: GroupType.Selector,
        name: '總開關',
        hidden: false,
        all: [
          Proxy(name: 'ISP', type: 'Selector'),
          Proxy(name: '前置', type: 'Selector'),
          Proxy(name: 'DIRECT', type: 'Direct'),
        ],
      ),
      const Group(
        type: GroupType.Selector,
        name: 'ISP',
        hidden: false,
        all: [Proxy(name: 'landing', type: 'socks5')],
      ),
      Group(
        type: GroupType.Selector,
        name: '前置',
        hidden: false,
        all: [
          Proxy(name: '__sr_sub_${profileA.id}', type: 'Selector'),
          Proxy(name: '__sr_sub_${profileB.id}', type: 'Selector'),
        ],
      ),
      Group(
        type: GroupType.Selector,
        name: '__sr_sub_${profileA.id}',
        hidden: false,
        all: const [
          Proxy(name: '機場甲·HK-1', type: 'ss'),
          Proxy(name: '機場甲·JP-1', type: 'ss'),
        ],
      ),
      Group(
        type: GroupType.Selector,
        name: '__sr_sub_${profileB.id}',
        hidden: false,
        all: const [Proxy(name: '機場乙·US-1', type: 'ss')],
      ),
      const Group(
        type: GroupType.Selector,
        name: 'GLOBAL',
        hidden: false,
        all: [
          Proxy(name: 'DIRECT', type: 'Direct'),
          Proxy(name: '總開關', type: 'Selector'),
          Proxy(name: 'landing', type: 'socks5'),
        ],
      ),
    ];
  }

  group('ShadowAction subscriptions', () {
    test(
      'add via Subscribe creates a section, delete removes only it',
      () async {
        final container = makeContainer(profiles: [profileA]);
        final action = container.read(shadowActionProvider.notifier);

        final error = await action.addSubscription(
          url: 'https://b.example.com/sub',
          label: '機場乙',
          settings: const SubscriptionSettings(filter: 'US'),
          autoUpdateDuration: const Duration(hours: 6),
        );
        expect(error, isNull);
        final profiles = container.read(profilesProvider);
        expect(profiles.length, 2);
        final added = profiles.firstWhere((p) => p.label == '機場乙');
        expect(added.autoUpdate, isTrue);
        expect(
          container.read(shadowDataProvider).settings[added.id]?.filter,
          'US',
        );

        var catalog = await container.read(shadowCatalogProvider.future);
        expect(catalog.bySubscription.keys, contains(added.id));

        await action.deleteSubscription(added.id);
        expect(container.read(profilesProvider).length, 1);
        expect(
          container.read(shadowDataProvider).settings.containsKey(added.id),
          isFalse,
        );
        catalog = await container.read(shadowCatalogProvider.future);
        expect(catalog.bySubscription.keys, [profileA.id]);
        expect(catalog.bySubscription[profileA.id]!.length, 2);

        // Re-adding the same subscription works again.
        await action.addSubscription(
          url: 'https://b.example.com/sub',
          label: '機場乙',
          settings: const SubscriptionSettings(),
          autoUpdateDuration: null,
        );
        expect(container.read(profilesProvider).length, 2);
        catalog = await container.read(shadowCatalogProvider.future);
        expect(catalog.bySubscription.keys.length, 2);
      },
    );

    test('editing subscription settings refilters its nodes', () async {
      final container = makeContainer();
      var catalog = await container.read(shadowCatalogProvider.future);
      expect(catalog.bySubscription[profileA.id]!.length, 2);

      await container
          .read(shadowActionProvider.notifier)
          .setSubscriptionSettings(
            profileA.id,
            const SubscriptionSettings(filter: 'HK'),
          );
      catalog = await container.read(shadowCatalogProvider.future);
      expect(catalog.bySubscription[profileA.id]!.length, 1);
      expect(catalog.bySubscription[profileA.id]!.single.originalName, 'HK-1');
      expect(setupAction.applyCount, greaterThan(0));
    });

    test('initial state has no pre-added groups or rules', () async {
      final container = makeContainer();
      final data = container.read(shadowDataProvider);
      expect(data.groups, isEmpty);
      expect(data.rules, isEmpty);
      final fold = await container.read(shadowFoldProvider.future);
      expect(fold.catalog.groupNames, isEmpty);
      expect(fold.config['rules'], [
        'GEOSITE,cn,DIRECT',
        'GEOSITE,geolocation-!cn,總開關',
        'GEOIP,CN,DIRECT',
        'MATCH,總開關',
      ]);
    });
  });

  group('ShadowAction selections', () {
    test('tapping a landing node selects ISP under the master', () async {
      final container = makeContainer(
        data: const ShadowData(ownDialers: {7: 's:1'}),
      );
      seedGroups(container);
      await container.read(customProxiesProvider.future);
      await container.read(shadowCatalogProvider.future);
      await Future<void>.delayed(Duration.zero);
      final catalog = await container.read(shadowCatalogProvider.future);
      final landing = catalog.own.single;
      container
          .read(shadowActionProvider.notifier)
          .selectNode(landing, catalog);
      expect(container.read(shadowDataProvider).currentNodeRef, 'o:7');
      final derived = container.read(selectedMapProvider);
      expect(derived['ISP'], 'landing');
      expect(derived['總開關'], 'ISP');
    });

    test('a stored DIRECT override never reaches the derived '
        'selections', () async {
      final container = makeContainer(
        data: const ShadowData(currentNodeRef: 'o:7', directOverride: true),
      );
      seedGroups(container);
      await container.read(customProxiesProvider.future);
      await container.read(shadowCatalogProvider.future);
      await Future<void>.delayed(Duration.zero);
      final catalog = await container.read(shadowCatalogProvider.future);
      final derived = shadowDerivedSelections(
        catalog,
        container.read(shadowDataProvider),
      );
      expect(derived['總開關'], 'ISP');
      expect(derived.values, isNot(contains('DIRECT')));
      expect(container.read(shadowTopNodeNameProvider), 'landing');
    });

    test('loading clears a stored DIRECT override and persists it', () async {
      await mockPreferences({
        'shadowData': const ShadowData(
          currentNodeRef: 'o:7',
          directOverride: true,
        ).encode(),
      });
      final container = ProviderContainer();
      addTearDown(container.dispose);
      container.listen(shadowDataProvider, (_, _) {});
      await Future<void>.delayed(const Duration(milliseconds: 50));
      final data = container.read(shadowDataProvider);
      expect(data.directOverride, isFalse);
      expect(data.currentNodeRef, 'o:7');
      final stored = await preferences.getShadowData();
      expect(stored.directOverride, isFalse);
    });

    test('tapping a plain node selects it under 前置', () async {
      final container = makeContainer();
      seedGroups(container);
      final catalog = await container.read(shadowCatalogProvider.future);
      final hk = catalog.bySubscription[profileA.id]!.first;
      container.read(shadowActionProvider.notifier).selectNode(hk, catalog);
      expect(
        container.read(shadowDataProvider).currentNodeRef,
        shadowNodeRef(profileA.id, 'HK-1'),
      );
      final derived = container.read(selectedMapProvider);
      expect(derived['__sr_sub_${profileA.id}'], '機場甲·HK-1');
      expect(derived['前置'], '__sr_sub_${profileA.id}');
      expect(derived['總開關'], '前置');
    });
  });

  group('mode switching', () {
    test('never changes the top node, and GLOBAL follows the master', () async {
      final container = makeContainer(
        data: ShadowData(
          selections: {
            '總開關': '前置',
            '前置': '__sr_sub_${profileA.id}',
            '__sr_sub_${profileA.id}': '機場甲·JP-1',
          },
        ),
      );
      seedGroups(container);
      await container.read(shadowCatalogProvider.future);

      final setup = container.read(setupActionProvider.notifier);
      expect(container.read(shadowTopNodeNameProvider), '機場甲·JP-1');

      setup.changeMode(Mode.global);
      expect(container.read(patchClashConfigProvider).mode, Mode.global);
      expect(container.read(shadowTopNodeNameProvider), '機場甲·JP-1');
      expect(container.read(selectedMapProvider)['GLOBAL'], '總開關');

      setup.changeMode(Mode.direct);
      expect(container.read(shadowTopNodeNameProvider), '機場甲·JP-1');

      setup.changeMode(Mode.rule);
      expect(container.read(shadowTopNodeNameProvider), '機場甲·JP-1');
    });
  });

  group('migration', () {
    test('M3 name-keyed dialers become references', () async {
      await mockPreferences({
        'shadowNodeDialers': '{"${profileA.id}":{"HK-1":"機場乙"}}',
      });
      database = Database(NativeDatabase.memory());
      addTearDown(() => database.close());
      await database.profilesDao.setAll([profileA, profileB]);
      await database.customProxiesDao.order(
        proxy: CustomProxy.fromDefinition(const {
          'name': 'landing',
          'type': 'socks5',
          'server': 'isp.example.com',
          'port': 1080,
        }, id: 7),
        order: 'a0',
      );
      await database.proxyDialersDao.set(profileA.id, 7, 'HK-1');

      final container = makeContainer();
      await container.read(shadowActionProvider.notifier).migrateIfNeeded();
      final data = await preferences.getShadowData();
      expect(
        data.nodeDialerOf(profileA.id, 'HK-1'),
        shadowSubscriptionRef(profileB.id),
      );
      expect(data.ownDialers[7], shadowNodeRef(profileA.id, 'HK-1'));
      expect(await preferences.getShadowMigrated(), isTrue);
    });
  });
}
