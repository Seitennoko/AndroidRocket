import 'dart:async';
import 'dart:io';

import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/core/controller.dart';
import 'package:fl_clash/core/interface.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/models/models.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:fl_clash/state.dart';
import 'package:fl_clash/views/dashboard/dashboard.dart';
import 'package:flutter/services.dart' show SystemUiOverlayStyle;
import 'package:flutter/widgets.dart';
import 'package:prism_ui/context.dart' show BuildContextExtension;
import 'package:prism_ui/scaffold.dart' show ScaffoldBar;
import 'package:prism_ui/text.dart' show EmojiText;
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

Map<String, dynamic> configBig() => {
  'proxies': [
    for (var i = 1; i <= 49; i++)
      {
        'name': 'N-${i.toString().padLeft(2, '0')}',
        'type': 'ss',
        'server': 'n$i.example.com',
        'port': 8388,
      },
  ],
  'rules': ['MATCH,DIRECT'],
};

Map<String, dynamic> configSmall() => {
  'proxies': [
    {'name': 'HK-1', 'type': 'ss', 'server': 'hk.example.com', 'port': 8388},
    {'name': 'JP-1', 'type': 'ss', 'server': 'jp.example.com', 'port': 8388},
  ],
  'rules': ['MATCH,DIRECT'],
};

final _dotFinder = find.byWidgetPredicate(
  (widget) =>
      widget is DecoratedBox &&
      widget.decoration is ShapeDecoration &&
      (widget.decoration as ShapeDecoration).color == const Color(0xFFFF9500),
  skipOffstage: false,
);

void main() {
  late _MockCore core;
  late Profile profileA;
  late Profile profileB;
  late ProviderContainer container;

  setUpAll(() async {
    await useAppPaths(
      Directory.systemTemp.createTempSync('shadow_home_bugs_test'),
    );
    registerFallbackValue(
      const ChangeProxyParams(groupName: '', proxyName: ''),
    );
    registerFallbackValue(
      const TestDelayParams(proxyName: '', testUrl: '', timeout: 0),
    );
  });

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
        all: [
          for (var i = 1; i <= 49; i++)
            Proxy(name: '機場甲·N-${i.toString().padLeft(2, '0')}', type: 'ss'),
        ],
      ),
      Group(
        type: GroupType.Selector,
        name: '__sr_sub_${profileB.id}',
        hidden: false,
        all: const [
          Proxy(name: '機場乙·HK-1', type: 'ss'),
          Proxy(name: '機場乙·JP-1', type: 'ss'),
        ],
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

  Future<void> setUpContainer({
    ShadowData Function(Profile a, Profile b)? dataBuilder,
    bool withGroups = true,
    Mode mode = Mode.rule,
  }) async {
    await mockPreferences({});
    core = _MockCore();
    when(
      () => core.changeProxy(any()),
    ).thenAnswer((_) async => const ChangeProxyResult(changed: true));
    when(() => core.testDelay(any())).thenAnswer((invocation) async {
      final params = invocation.positionalArguments.single as TestDelayParams;
      return Delay(name: params.proxyName, url: params.testUrl, value: 123);
    });
    profileA = Profile.normal(label: '機場甲', url: 'https://a.example.com/sub');
    profileB = Profile.normal(label: '機場乙', url: 'https://b.example.com/sub');
    final data = dataBuilder?.call(profileA, profileB) ?? const ShadowData();
    container = ProviderContainer(
      overrides: [
        currentProfileIdProvider.overrideWithBuild((_, _) => profileA.id),
        profilesProvider.overrideWith(() => TestProfiles([profileA, profileB])),
        customProxiesProvider.overrideWith(_TestCustomProxies.new),
        shadowDataProvider.overrideWith(() => _TestShadowData(data)),
        setupActionProvider.overrideWith(_RecordingSetupAction.new),
        coreHandlerProvider.overrideWithValue(CoreController.scoped(core)),
        subscriptionConfigsProvider.overrideWith(
          (ref) async => {profileA.id: configBig(), profileB.id: configSmall()},
        ),
        patchClashConfigProvider.overrideWithBuild(
          (_, _) => PatchClashConfig(mode: mode),
        ),
      ],
    );
    globalState.container = container;
    container.listen(groupsProvider, (_, _) {});
    container.listen(customProxiesProvider, (_, _) {});
    container.listen(shadowDataProvider, (_, _) {});
    container.listen(shadowCatalogProvider, (_, _) {});
    if (withGroups) {
      seedGroups();
    }
  }

  tearDown(() => container.dispose());

  Future<void> pumpHome(
    WidgetTester tester, {
    ThemeMode themeMode = ThemeMode.light,
    double topPadding = 24,
  }) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    tester.view.padding = FakeViewPadding(top: topPadding, bottom: 16);
    tester.view.viewPadding = FakeViewPadding(top: topPadding, bottom: 16);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPadding);
    addTearDown(tester.view.resetViewPadding);
    container.read(viewSizeProvider.notifier).value = const Size(390, 844);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: TestApp(
          locale: const Locale('zh', 'HK'),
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

  Finder textOf(String text) => find.text(text, skipOffstage: false);

  Rect rectOf(WidgetTester tester, String text) =>
      tester.getRect(textOf(text).first);

  /// Lets a 250ms expand/collapse animation start and finish: the
  /// first frame only starts the ticker.
  Future<void> settleAnimation(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump();
  }

  group('status bar dye', () {
    testWidgets('the mobile bar is dyed blue with light status icons', (
      tester,
    ) async {
      await tester.runAsync(setUpContainer);
      await pumpHome(tester);

      final bar = tester.widget<ScaffoldBar>(find.byType(ScaffoldBar).first);
      expect(bar.backgroundColor, const Color(0xFF2E7CD6));
      final overlays = tester
          .widgetList<AnnotatedRegion<SystemUiOverlayStyle>>(
            find.byType(AnnotatedRegion<SystemUiOverlayStyle>),
          )
          .map((region) => region.value.statusBarIconBrightness);
      expect(overlays, contains(Brightness.light));
      expect(tester.takeException(), isNull);
      await teardown(tester);
    });
  });

  group('chain subtitle order', () {
    testWidgets('own protocol precedes the front protocol', (tester) async {
      await tester.runAsync(
        () => setUpContainer(
          dataBuilder: (a, b) => ShadowData(ownDialers: {7: 'n:${b.id}:HK-1'}),
        ),
      );
      await pumpHome(tester);

      expect(textOf('SOCKS5 > SS'), findsOneWidget);
      expect(textOf('SS > SOCKS5'), findsNothing);
      expect(tester.takeException(), isNull);
      await teardown(tester);
    });
  });

  group('bug 1: section body geometry', () {
    testWidgets('one-node local section shows its row flush under the header', (
      tester,
    ) async {
      await tester.runAsync(setUpContainer);
      await pumpHome(tester);

      expect(find.text('本地伺服器'), findsOneWidget);
      expect(textOf('landing'), findsOneWidget);
      final header = rectOf(tester, '本地伺服器');
      final row = rectOf(tester, 'landing');
      expect(
        row.top - header.bottom,
        lessThan(56),
        reason: 'first row must sit within one row height under the header',
      );
      expect(find.text('landing').hitTestable(), findsOneWidget);
      expect(tester.takeException(), isNull);
      await teardown(tester);
    });

    testWidgets('49-node section first row is flush under the header '
        'after scrolling the page first', (tester) async {
      await tester.runAsync(setUpContainer);
      await pumpHome(tester);

      await tester.drag(find.byType(CustomScrollView), const Offset(0, -200));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.ensureVisible(find.text('機場甲'));
      await tester.pump();

      await tester.tapAt(tester.getCenter(find.text('機場甲')));
      await settleAnimation(tester);

      expect(textOf('N-01'), findsOneWidget);
      final header = rectOf(tester, '機場甲');
      final row = rectOf(tester, 'N-01');
      expect(
        row.top - header.bottom,
        lessThan(56),
        reason: 'first row must sit within one row height under the header',
      );
      expect(find.text('N-01').hitTestable(), findsOneWidget);
      expect(tester.takeException(), isNull);
      await teardown(tester);
    });

    testWidgets('a tall status strip adds no blank gap inside a section', (
      tester,
    ) async {
      await tester.runAsync(setUpContainer);
      await pumpHome(tester, topPadding: 160);

      expect(textOf('landing'), findsOneWidget);
      final header = rectOf(tester, '本地伺服器');
      final row = rectOf(tester, 'landing');
      expect(
        row.top - header.bottom,
        lessThan(56),
        reason:
            'the inner list must not inherit the page top padding; '
            'the M4.1 blank gap pushed rows a full strip down',
      );
      expect(find.text('landing').hitTestable(), findsOneWidget);
      expect(tester.takeException(), isNull);
      await teardown(tester);
    });

    testWidgets('collapsed section body height is zero and expanding '
        'animates through intermediate heights', (tester) async {
      await tester.runAsync(setUpContainer);
      await pumpHome(tester);

      final before = rectOf(tester, '機場乙').top - rectOf(tester, '機場甲').top;
      await tester.tapAt(tester.getCenter(find.text('機場甲')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 60));
      final mid = rectOf(tester, '機場乙').top - rectOf(tester, '機場甲').top;
      await settleAnimation(tester);
      final after = rectOf(tester, '機場乙').top - rectOf(tester, '機場甲').top;

      expect(mid, greaterThan(before));
      expect(mid, lessThan(after));
      expect(after - before, closeTo(49 * 56, 2));

      await tester.tapAt(tester.getCenter(find.text('機場甲')));
      await settleAnimation(tester);
      final collapsed = rectOf(tester, '機場乙').top - rectOf(tester, '機場甲').top;
      expect(collapsed, closeTo(before, 2));
      expect(tester.takeException(), isNull);
      await teardown(tester);
    });
  });

  group('sort by delay', () {
    testWidgets('the sort toggle orders section nodes by measured delay', (
      tester,
    ) async {
      await tester.runAsync(
        () => setUpContainer(
          dataBuilder: (a, b) => const ShadowData(sortByDelay: true),
        ),
      );
      container.read(delayDataSourceProvider.notifier).value = {
        defaultTestUrl: {'機場甲·N-02': 50, '機場甲·N-01': 300},
      };
      await pumpHome(tester);

      await tester.ensureVisible(find.text('機場甲'));
      await tester.pump();
      await tester.tapAt(tester.getCenter(find.text('機場甲')));
      await settleAnimation(tester);

      expect(rectOf(tester, 'N-02').top, lessThan(rectOf(tester, 'N-01').top));
      expect(tester.takeException(), isNull);
      await teardown(tester);
    });
  });

  group('bug 6: expand/collapse reliability', () {
    testWidgets('toggling a 49-node section 20 times always lands', (
      tester,
    ) async {
      await tester.runAsync(setUpContainer);
      await pumpHome(tester);

      double headerGap() =>
          rectOf(tester, '機場乙').top - rectOf(tester, '機場甲').top;
      final collapsedGap = headerGap();

      for (var i = 0; i < 20; i++) {
        await tester.ensureVisible(find.text('機場甲'));
        await tester.pump();
        await tester.tapAt(tester.getCenter(find.text('機場甲')));
        await settleAnimation(tester);
        final expanded = i.isEven;
        final state = container.read(shadowExpandedSectionsProvider);
        expect(
          state.contains('sub:${profileA.id}'),
          expanded,
          reason: 'toggle ${i + 1} state',
        );
        if (expanded) {
          expect(headerGap(), greaterThan(collapsedGap + 2000));
          expect(find.text('N-01').hitTestable(), findsOneWidget);
        } else {
          expect(headerGap(), closeTo(collapsedGap, 2));
        }
      }
      expect(tester.takeException(), isNull);
      await teardown(tester);
    });

    testWidgets('rapid re-tap mid-animation still collapses', (tester) async {
      await tester.runAsync(setUpContainer);
      await pumpHome(tester);

      double headerGap() =>
          rectOf(tester, '機場乙').top - rectOf(tester, '機場甲').top;
      final collapsedGap = headerGap();

      await tester.ensureVisible(find.text('機場甲'));
      await tester.pump();
      await tester.tapAt(tester.getCenter(find.text('機場甲')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 60));
      await tester.tapAt(tester.getCenter(find.text('機場甲')));
      await settleAnimation(tester);
      expect(headerGap(), closeTo(collapsedGap, 2));
      expect(
        container.read(shadowExpandedSectionsProvider),
        isNot(contains('sub:${profileA.id}')),
      );
      expect(tester.takeException(), isNull);
      await teardown(tester);
    });

    testWidgets('collapse works after a catalog rebuild while expanded', (
      tester,
    ) async {
      await tester.runAsync(setUpContainer);
      await pumpHome(tester);

      await tester.ensureVisible(find.text('機場甲'));
      await tester.pump();
      await tester.tapAt(tester.getCenter(find.text('機場甲')));
      await settleAnimation(tester);
      expect(textOf('N-01'), findsOneWidget);

      container.invalidate(subscriptionConfigsProvider);
      await tester.runAsync(() async {
        await container.read(shadowCatalogProvider.future);
      });
      await tester.pump(const Duration(milliseconds: 100));

      await tester.ensureVisible(find.text('機場甲'));
      await tester.pump();
      await tester.tapAt(tester.getCenter(find.text('機場甲')));
      await settleAnimation(tester);
      expect(
        container.read(shadowExpandedSectionsProvider),
        isNot(contains('sub:${profileA.id}')),
      );
      expect(find.text('N-01').hitTestable(), findsNothing);
      expect(tester.takeException(), isNull);
      await teardown(tester);
    });
  });

  group('bug 5: own node selection chain', () {
    testWidgets('tapping the own node selects it at real geometry', (
      tester,
    ) async {
      await tester.runAsync(setUpContainer);
      await pumpHome(tester);

      await tester.tapAt(tester.getCenter(textOf('landing')));
      await tester.pump(const Duration(milliseconds: 100));

      expect(container.read(shadowTopNodeNameProvider), 'landing');
      expect(_dotFinder, findsOneWidget);
      expect(container.read(shadowDataProvider).currentNodeRef, 'o:7');
      final derived = container.read(selectedMapProvider);
      expect(derived['總開關'], 'ISP');
      expect(derived['ISP'], 'landing');
      expect(tester.takeException(), isNull);
      await teardown(tester);
    });

    testWidgets('selection shows even when the core reports no groups', (
      tester,
    ) async {
      await tester.runAsync(() => setUpContainer(withGroups: false));
      await pumpHome(tester);

      await tester.tapAt(tester.getCenter(textOf('landing')));
      await tester.pump(const Duration(milliseconds: 100));

      expect(container.read(shadowTopNodeNameProvider), 'landing');
      expect(_dotFinder, findsOneWidget);
      expect(tester.takeException(), isNull);
      await teardown(tester);
    });
  });

  group('connectivity row tests expanded sections', () {
    testWidgets('tapping the row tests every expanded-section node '
        'and skips collapsed sections', (tester) async {
      await tester.runAsync(setUpContainer);
      await pumpHome(tester);

      // Local section is expanded by default; expand 機場甲, keep
      // 機場乙 collapsed.
      await tester.ensureVisible(find.text('機場甲'));
      await tester.pump();
      await tester.tapAt(tester.getCenter(find.text('機場甲')));
      await settleAnimation(tester);

      await tester.tapAt(tester.getCenter(find.text('連通性測試')));
      await tester.pump(const Duration(milliseconds: 300));

      final tested = verify(
        () => core.testDelay(captureAny()),
      ).captured.cast<TestDelayParams>();
      final names = tested.map((p) => p.proxyName).toSet();
      expect(names, hasLength(50));
      expect(names.contains('landing'), isTrue);
      expect(names.contains('機場甲·N-49'), isTrue);
      expect(names.any((name) => name.startsWith('機場乙·')), isFalse);
      expect(find.textContaining('123'), findsWidgets);
      expect(tester.takeException(), isNull);
      await teardown(tester);
    });

    testWidgets('progress shows while the run is in flight', (tester) async {
      await tester.runAsync(setUpContainer);
      await pumpHome(tester);

      final pending = <(TestDelayParams, Completer<Delay>)>[];
      when(() => core.testDelay(any())).thenAnswer((invocation) {
        final params = invocation.positionalArguments.single as TestDelayParams;
        final completer = Completer<Delay>();
        pending.add((params, completer));
        return completer.future;
      });
      await tester.tapAt(tester.getCenter(find.text('連通性測試')));
      await tester.pump(const Duration(milliseconds: 100));
      expect(
        find.byKey(const ValueKey('shadow-connectivity-testing')),
        findsOneWidget,
      );
      expect(find.textContaining('/1'), findsOneWidget);
      for (final (params, completer) in pending) {
        completer.complete(
          Delay(name: params.proxyName, url: params.testUrl, value: 123),
        );
      }
      await tester.pump(const Duration(milliseconds: 300));
      expect(
        find.byKey(const ValueKey('shadow-connectivity-testing')),
        findsNothing,
      );
      expect(tester.takeException(), isNull);
      await teardown(tester);
    });

    testWidgets('with nothing expanded the tap guides instead of '
        'silently doing nothing', (tester) async {
      await tester.runAsync(setUpContainer);
      await pumpHome(tester);

      await tester.tapAt(tester.getCenter(find.text('本地伺服器')));
      await settleAnimation(tester);
      expect(container.read(shadowExpandedSectionsProvider), isEmpty);

      await tester.tapAt(tester.getCenter(find.text('連通性測試')));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.textContaining('先展開分段'), findsOneWidget);
      verifyNever(() => core.testDelay(any()));
      expect(tester.takeException(), isNull);
      await teardown(tester);
    });

    testWidgets('the home actions keep refresh only, no bolt', (tester) async {
      await tester.runAsync(setUpContainer);
      await pumpHome(tester);

      expect(
        find.byKey(const ValueKey('shadow-home-delay-test')),
        findsNothing,
      );
      expect(find.text('連通性測試'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await teardown(tester);
    });
  });

  group('requirement 7: single current node', () {
    testWidgets('selecting across sections keeps exactly one dot', (
      tester,
    ) async {
      await tester.runAsync(setUpContainer);
      await pumpHome(tester);

      await tester.tapAt(tester.getCenter(textOf('landing')));
      await tester.pump(const Duration(milliseconds: 100));
      expect(_dotFinder, findsOneWidget);
      expect(container.read(shadowTopNodeNameProvider), 'landing');

      await tester.ensureVisible(find.text('機場甲'));
      await tester.pump();
      await tester.tapAt(tester.getCenter(find.text('機場甲')));
      await settleAnimation(tester);
      await tester.tapAt(tester.getCenter(textOf('N-01')));
      await tester.pump(const Duration(milliseconds: 100));

      expect(_dotFinder, findsOneWidget);
      expect(container.read(shadowTopNodeNameProvider), '機場甲·N-01');
      expect(
        container.read(shadowDataProvider).currentNodeRef,
        shadowNodeRef(profileA.id, 'N-01'),
      );
      final derived = container.read(selectedMapProvider);
      expect(derived['總開關'], '前置');
      expect(derived['前置'], '__sr_sub_${profileA.id}');
      expect(derived['__sr_sub_${profileA.id}'], '機場甲·N-01');
      expect(tester.takeException(), isNull);
      await teardown(tester);
    });

    testWidgets('a stored DIRECT override no longer hides the selection '
        'and migration clears it', (tester) async {
      await tester.runAsync(
        () => setUpContainer(
          dataBuilder: (a, b) =>
              const ShadowData(currentNodeRef: 'o:7', directOverride: true),
        ),
      );
      await pumpHome(tester);

      expect(_dotFinder, findsOneWidget);
      expect(container.read(shadowTopNodeNameProvider), 'landing');
      final derived = container.read(selectedMapProvider);
      expect(derived['總開關'], isNot('DIRECT'));
      expect(derived['總開關'], 'ISP');

      container.read(shadowActionProvider.notifier).migrateLegacySelection();
      await tester.pump(const Duration(milliseconds: 100));
      final data = container.read(shadowDataProvider);
      expect(data.directOverride, isFalse);
      expect(data.currentNodeRef, 'o:7');
      expect(ShadowData.decode(data.encode()).directOverride, isFalse);
      expect(tester.takeException(), isNull);
      await teardown(tester);
    });

    testWidgets('the current node survives a storage round trip', (
      tester,
    ) async {
      await tester.runAsync(setUpContainer);
      await pumpHome(tester);

      await tester.tapAt(tester.getCenter(textOf('landing')));
      await tester.pump(const Duration(milliseconds: 100));
      final encoded = container.read(shadowDataProvider).encode();
      final restored = ShadowData.decode(encoded);
      expect(restored.currentNodeRef, 'o:7');
      expect(restored.directOverride, isFalse);
      expect(tester.takeException(), isNull);
      await teardown(tester);
    });

    testWidgets('legacy per-group selections migrate to the leaf node', (
      tester,
    ) async {
      await tester.runAsync(
        () => setUpContainer(
          dataBuilder: (a, b) => ShadowData(
            selections: {
              '總開關': '前置',
              '前置': '__sr_sub_${a.id}',
              '__sr_sub_${a.id}': '機場甲·N-01',
              'GLOBAL': '總開關',
            },
          ),
        ),
      );
      await pumpHome(tester);

      expect(container.read(shadowTopNodeNameProvider), '機場甲·N-01');
      container.read(shadowActionProvider.notifier).migrateLegacySelection();
      await tester.pump(const Duration(milliseconds: 100));
      final data = container.read(shadowDataProvider);
      expect(data.currentNodeRef, shadowNodeRef(profileA.id, 'N-01'));
      expect(data.selections, isEmpty);
      expect(tester.takeException(), isNull);
      await teardown(tester);
    });
  });

  group('option A: no master switch row', () {
    testWidgets('the control card shows node, routing and connectivity '
        'only', (tester) async {
      await tester.runAsync(setUpContainer);
      await pumpHome(tester);

      expect(find.text('總開關'), findsNothing);
      expect(find.text('ISP'), findsNothing);
      expect(find.text('前置'), findsNothing);
      expect(find.text('DIRECT'), findsNothing);
      expect(find.text('全域路由'), findsOneWidget);
      expect(find.text('連通性測試'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await teardown(tester);
    });

    testWidgets('dark theme renders the three-row card without overflow', (
      tester,
    ) async {
      await tester.runAsync(
        () => setUpContainer(
          dataBuilder: (a, b) => const ShadowData(currentNodeRef: 'o:7'),
        ),
      );
      await pumpHome(tester, themeMode: ThemeMode.dark);

      expect(find.text('總開關'), findsNothing);
      expect(find.text('全域路由'), findsOneWidget);
      expect(find.text('連通性測試'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await teardown(tester);
    });

    testWidgets('direct mode mutes the top node but keeps its name', (
      tester,
    ) async {
      await tester.runAsync(
        () => setUpContainer(
          mode: Mode.direct,
          dataBuilder: (a, b) => const ShadowData(currentNodeRef: 'o:7'),
        ),
      );
      await pumpHome(tester);

      expect(container.read(shadowTopNodeNameProvider), 'landing');
      final topName = tester.widget<EmojiText>(
        find
            .byWidgetPredicate(
              (widget) => widget is EmojiText && widget.text == 'landing',
            )
            .first,
      );
      final context = tester.element(find.text('全域路由')) as BuildContext;
      expect(topName.style?.color, context.colorScheme.onSurfaceVariant);
      expect(tester.takeException(), isNull);
      await teardown(tester);
    });

    for (final mode in [Mode.rule, Mode.global]) {
      testWidgets('$mode keeps the same top node and egress chain', (
        tester,
      ) async {
        await tester.runAsync(
          () => setUpContainer(
            mode: mode,
            dataBuilder: (a, b) => const ShadowData(currentNodeRef: 'o:7'),
          ),
        );
        await pumpHome(tester);

        await tester.tapAt(tester.getCenter(textOf('landing').last));
        await tester.pump(const Duration(milliseconds: 100));
        expect(container.read(shadowTopNodeNameProvider), 'landing');
        final derived = container.read(selectedMapProvider);
        expect(derived['GLOBAL'], '總開關');
        expect(derived['總開關'], 'ISP');
        expect(derived['ISP'], 'landing');
        final topName = tester.widget<EmojiText>(
          find
              .byWidgetPredicate(
                (widget) => widget is EmojiText && widget.text == 'landing',
              )
              .first,
        );
        final context = tester.element(find.text('全域路由')) as BuildContext;
        expect(
          topName.style?.color,
          isNot(context.colorScheme.onSurfaceVariant),
        );
        expect(tester.takeException(), isNull);
        await teardown(tester);
      });
    }
  });
}
