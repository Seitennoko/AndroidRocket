import 'dart:io';

import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/core/controller.dart';
import 'package:fl_clash/core/interface.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/models/models.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:fl_clash/state.dart';
import 'package:fl_clash/views/dashboard/dashboard.dart';
import 'package:fl_clash/views/dashboard/shadow_config.dart';
import 'package:fl_clash/views/dashboard/shadow_data_view.dart';
import 'package:fl_clash/views/dashboard/widgets/widgets.dart';
import 'package:flutter/widgets.dart';
import 'package:prism_ui/theme_data.dart' show ThemeMode;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/app_paths.dart';
import '../../helpers/preferences.dart';
import '../../helpers/test_app.dart';
import '../../helpers/test_profiles.dart';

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
  @override
  void applyProfileDebounce({bool silence = false, bool force = false}) {}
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
    {
      'name': '故障轉移',
      'type': 'fallback',
      'proxies': ['HK-1', 'JP-1'],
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
  late _MockCore core;
  late Profile profileA;
  late Profile profileB;
  late ProviderContainer container;

  setUpAll(() async {
    await useAppPaths(Directory.systemTemp.createTempSync('shadow_home_test'));
    registerFallbackValue(
      const ChangeProxyParams(groupName: '', proxyName: ''),
    );
    registerFallbackValue(
      const TestDelayParams(proxyName: '', testUrl: '', timeout: 0),
    );
  });

  ShadowData initialData() => ShadowData(
    selections: {
      '總開關': '前置',
      '前置': '__sr_sub_${profileA.id}',
      '__sr_sub_${profileA.id}': '機場甲·JP-1',
    },
  );

  void seedGroups() {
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
        ],
      ),
    ];
  }

  setUp(() async {
    await mockPreferences({});
    core = _MockCore();
    when(
      () => core.changeProxy(any()),
    ).thenAnswer((_) async => const ChangeProxyResult(changed: true));
    when(() => core.testDelay(any())).thenAnswer((invocation) async {
      final params = invocation.positionalArguments.single as TestDelayParams;
      return Delay(name: params.proxyName, url: params.testUrl, value: -1);
    });
    profileA = Profile.normal(label: '機場甲', url: 'https://a.example.com/sub');
    profileB = Profile.normal(label: '機場乙', url: 'https://b.example.com/sub');
    container = ProviderContainer(
      overrides: [
        currentProfileIdProvider.overrideWithBuild((_, _) => profileA.id),
        profilesProvider.overrideWith(() => TestProfiles([profileA, profileB])),
        customProxiesProvider.overrideWith(_TestCustomProxies.new),
        shadowDataProvider.overrideWith(() => _TestShadowData(initialData())),
        setupActionProvider.overrideWith(_RecordingSetupAction.new),
        coreHandlerProvider.overrideWithValue(CoreController.scoped(core)),
        subscriptionConfigsProvider.overrideWith(
          (ref) async => {profileA.id: configA(), profileB.id: configB()},
        ),
        patchClashConfigProvider.overrideWithBuild(
          (_, _) => const PatchClashConfig(),
        ),
      ],
    );
    globalState.container = container;
    container.listen(groupsProvider, (_, _) {});
    container.listen(customProxiesProvider, (_, _) {});
    container.listen(shadowDataProvider, (_, _) {});
    container.listen(shadowCatalogProvider, (_, _) {});
    seedGroups();
  });

  tearDown(() => container.dispose());

  Future<void> pumpHome(
    WidgetTester tester, {
    ThemeMode themeMode = ThemeMode.light,
    double height = 844,
    Locale locale = const Locale('zh', 'HK'),
  }) async {
    tester.view.physicalSize = Size(390, height);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    container.read(viewSizeProvider.notifier).value = Size(390, height);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: TestApp(
          locale: locale,
          themeMode: themeMode,
          child: const DashboardView(platform: SupportPlatform.Android),
        ),
      ),
    );
    await tester.runAsync(() async {
      await container.read(customProxiesProvider.future);
      await container.read(shadowCatalogProvider.future);
      await Future<void>.delayed(Duration.zero);
      await container.read(shadowCatalogProvider.future);
    });
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  Future<void> teardown(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 5));
  }

  testWidgets('home renders in Taiwan Traditional without overflow', (
    tester,
  ) async {
    await pumpHome(tester, locale: const Locale('zh', 'TW'));

    expect(find.text('本地伺服器'), findsOneWidget);
    expect(find.text('全域路由'), findsOneWidget);
    expect(find.text('連通性測試'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await teardown(tester);
  });

  testWidgets('home lists local plus one section per subscription, '
      'never subscription-internal groups', (tester) async {
    await pumpHome(tester);

    expect(find.text('本地伺服器'), findsOneWidget);
    expect(find.text('機場甲'), findsOneWidget);
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -320));
    await tester.pump();
    expect(find.text('機場乙'), findsWidgets);
    await tester.ensureVisible(find.text('landing', skipOffstage: false));
    await tester.pump();
    expect(find.text('landing'), findsOneWidget);
    expect(find.text('人工智能'), findsNothing);
    expect(find.text('故障轉移'), findsNothing);
    expect(find.text('HK-1'), findsNothing);
    expect(find.byType(CurrentOutboundCard), findsNothing);
    expect(find.byType(ServiceStatusCard), findsNothing);
    expect(tester.takeException(), isNull);
    await teardown(tester);
  });

  testWidgets('expanding a subscription animates and reveals its nodes', (
    tester,
  ) async {
    await pumpHome(tester);

    await tester.tap(find.text('機場甲'));
    await tester.pump();
    final rotations = tester
        .widgetList<AnimatedRotation>(find.byType(AnimatedRotation))
        .toList();
    expect(rotations.any((r) => r.turns == 0.25), isTrue);

    await tester.pump(const Duration(milliseconds: 150));
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('HK-1'), findsOneWidget);
    expect(find.text('JP-1'), findsWidgets);
    expect(tester.takeException(), isNull);
    await teardown(tester);
  });

  testWidgets('tapping an own node selects ISP and shows the dot', (
    tester,
  ) async {
    await pumpHome(tester, height: 1600);

    await tester.ensureVisible(find.text('landing', skipOffstage: false));
    await tester.pump();
    await tester.tap(find.text('landing'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(container.read(shadowDataProvider).currentNodeRef, 'o:7');
    final derived = container.read(selectedMapProvider);
    expect(derived['總開關'], 'ISP');
    expect(derived['ISP'], 'landing');
    expect(container.read(shadowTopNodeNameProvider), 'landing');
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(const Duration(milliseconds: 300));
    final dots = find.byWidgetPredicate(
      (widget) =>
          widget is DecoratedBox &&
          widget.decoration is ShapeDecoration &&
          (widget.decoration as ShapeDecoration).color ==
              const Color(0xFFFF9500),
      skipOffstage: false,
    );
    expect(dots, findsWidgets);
    expect(tester.takeException(), isNull);
    await teardown(tester);
  });

  testWidgets('a failed direct own node shows the 代理通過 hint', (tester) async {
    await pumpHome(tester, height: 1600);

    await tester.ensureVisible(find.text('landing', skipOffstage: false));
    await tester.pump();
    await tester.tap(find.text('landing'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.textContaining('直連失敗'), findsOneWidget);
    expect(find.text('設定'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await teardown(tester);
  });

  testWidgets('mode switching never changes the top node', (tester) async {
    await pumpHome(tester);
    expect(find.text('JP-1'), findsWidgets);

    final setup = container.read(setupActionProvider.notifier);
    setup.changeMode(Mode.global);
    await tester.pump();
    expect(find.text('JP-1'), findsWidgets);
    expect(container.read(selectedMapProvider)['GLOBAL'], '總開關');

    setup.changeMode(Mode.direct);
    await tester.pump();
    expect(find.text('JP-1'), findsWidgets);

    setup.changeMode(Mode.rule);
    await tester.pump();
    expect(find.text('JP-1'), findsWidgets);
    expect(tester.takeException(), isNull);
    await teardown(tester);
  });

  testWidgets('the data page holds the status cards', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    container.read(viewSizeProvider.notifier).value = const Size(390, 844);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const TestApp(
          locale: Locale('zh', 'HK'),
          child: ShadowDataView(),
        ),
      ),
    );
    await tester.pump();
    expect(find.byType(CurrentOutboundCard), findsOneWidget);
    expect(find.byType(ServiceStatusCard), findsOneWidget);
    expect(tester.takeException(), isNull);
    await teardown(tester);
  });

  testWidgets('the config page starts empty and shows added groups', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    container.read(viewSizeProvider.notifier).value = const Size(390, 844);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const TestApp(
          locale: Locale('zh', 'HK'),
          child: ShadowConfigView(),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.textContaining('還沒有分組'), findsOneWidget);

    await container
        .read(shadowActionProvider.notifier)
        .putGroup(const ShadowGroup(id: 1, name: '日本AI', memberRefs: []));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('日本AI'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await teardown(tester);
  });

  testWidgets('home renders in dark theme', (tester) async {
    await pumpHome(tester, themeMode: ThemeMode.dark);
    expect(find.text('本地伺服器'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await teardown(tester);
  });
}
