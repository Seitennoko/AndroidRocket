import 'dart:io';

import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:fl_clash/state.dart';
import 'package:fl_clash/views/dashboard/shadow_on_demand.dart';
import 'package:fl_clash/views/dashboard/shadow_rule_test.dart';
import 'package:fl_clash/views/dashboard/shadow_settings.dart';
import 'package:fl_clash/views/dashboard/shadow_udp.dart';
import 'package:fl_clash/views/tools.dart';
import 'package:fl_clash/widgets/widgets.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/app_paths.dart';
import '../../helpers/preferences.dart';
import '../../helpers/test_app.dart';
import '../../helpers/test_profiles.dart';

class _RecordingSetupAction extends SetupAction {
  @override
  void applyProfileDebounce({bool silence = false, bool force = false}) {}
}

void main() {
  late ProviderContainer container;

  setUpAll(() async {
    await useAppPaths(
      Directory.systemTemp.createTempSync('shadow_settings_test'),
    );
  });

  setUp(() async {
    await mockPreferences({});
    container = ProviderContainer(
      overrides: [
        profilesProvider.overrideWith(TestProfiles.new),
        setupActionProvider.overrideWith(_RecordingSetupAction.new),
        shadowFoldProvider.overrideWith(
          (ref) async => const ShadowFoldResult(
            config: {
              'rules': [
                'GEOSITE,cn,DIRECT',
                'GEOSITE,geolocation-!cn,總開關',
                'GEOIP,CN,DIRECT',
                'MATCH,總開關',
              ],
            },
            catalog: ShadowCatalog(masterName: '總開關'),
          ),
        ),
      ],
    );
    globalState.container = container;
  });

  tearDown(() => container.dispose());

  Future<void> pumpPage(
    WidgetTester tester,
    Widget page, {
    ThemeMode themeMode = ThemeMode.light,
  }) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    container.read(viewSizeProvider.notifier).value = const Size(390, 844);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: TestApp(
          locale: const Locale('zh', 'HK'),
          themeMode: themeMode,
          child: page,
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
  }

  Future<void> teardown(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 5));
  }

  testWidgets('shadow settings group SR rows in light and dark', (
    tester,
  ) async {
    for (final mode in [ThemeMode.light, ThemeMode.dark]) {
      await pumpPage(tester, const ToolsView(), themeMode: mode);
      expect(find.text('高階'), findsOneWidget);
      expect(find.text('隧道'), findsOneWidget);
      expect(find.text('UDP'), findsOneWidget);
      expect(find.text('TCP'), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.scrollUntilVisible(
        find.text('UDP'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text('UDP'));
      await tester.pumpAndSettle();
      expect(find.byType(ShadowUdpView), findsOneWidget);
      expect(tester.takeException(), isNull);
      await teardown(tester);
    }
  });

  testWidgets('on-demand, delay and TCP pages render in light and dark', (
    tester,
  ) async {
    for (final mode in [ThemeMode.light, ThemeMode.dark]) {
      await pumpPage(tester, const ShadowOnDemandPage(), themeMode: mode);
      expect(find.text('系統 VPN 設定'), findsOneWidget);
      expect(find.text('Wi-Fi 暫停清單'), findsOneWidget);
      expect(find.textContaining('NEOnDemandRule'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await teardown(tester);

      await pumpPage(tester, const ShadowDelayTestPage(), themeMode: mode);
      expect(find.text('測試方法'), findsOneWidget);
      expect(find.text('HTTP'), findsOneWidget);
      expect(find.text('統一延遲'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await teardown(tester);

      await pumpPage(tester, const ShadowTcpPage(), themeMode: mode);
      expect(find.text('TCP 並發撥號'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await teardown(tester);
    }
  });

  testWidgets('rule test page judges an ip input', (tester) async {
    await pumpPage(tester, const ShadowRuleTestPage());

    expect(find.text('測試規則'), findsWidgets);
    await tester.enterText(find.byType(TextField).first, '203.0.113.7');
    // The geo load runs in an isolate; let real async finish it.
    await tester.runAsync(() async {
      await tester.tap(find.text('測試'));
      await Future<void>.delayed(const Duration(milliseconds: 800));
    });
    await tester.pumpAndSettle();

    // No geo files in the test sandbox: GEOIP stays undecided and
    // the verdict falls to MATCH, reported as provisional.
    expect(find.textContaining('MATCH,總開關'), findsOneWidget);
    expect(find.textContaining('未能判定'), findsWidgets);
    expect(tester.takeException(), isNull);
    await teardown(tester);
  });

  testWidgets('rule test page renders in dark at phone size', (tester) async {
    await pumpPage(
      tester,
      const ShadowRuleTestPage(),
      themeMode: ThemeMode.dark,
    );
    expect(find.text('測試'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await teardown(tester);
  });
}
