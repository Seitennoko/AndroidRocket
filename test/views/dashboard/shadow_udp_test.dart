import 'dart:io';

import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/models/models.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:fl_clash/state.dart';
import 'package:fl_clash/views/dashboard/shadow_udp.dart';
import 'package:fl_clash/widgets/widgets.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/app_paths.dart';
import '../../helpers/preferences.dart';
import '../../helpers/test_app.dart';
import '../../helpers/test_profiles.dart';

class _TestShadowData extends ShadowDataNotifier {
  @override
  ShadowData build() => const ShadowData();

  @override
  Future<void> save(ShadowData data) async {
    state = data;
  }
}

class _RecordingSetupAction extends SetupAction {
  int applies = 0;

  @override
  void applyProfileDebounce({bool silence = false, bool force = false}) {
    applies++;
  }
}

void main() {
  late ProviderContainer container;

  setUpAll(() async {
    await useAppPaths(Directory.systemTemp.createTempSync('shadow_udp_test'));
  });

  setUp(() async {
    await mockPreferences({});
    container = ProviderContainer(
      overrides: [
        profilesProvider.overrideWith(TestProfiles.new),
        shadowDataProvider.overrideWith(_TestShadowData.new),
        setupActionProvider.overrideWith(_RecordingSetupAction.new),
        patchClashConfigProvider.overrideWithBuild(
          (_, _) => const PatchClashConfig(),
        ),
      ],
    );
    globalState.container = container;
  });

  tearDown(() => container.dispose());

  Future<void> pumpUdp(
    WidgetTester tester, {
    ThemeMode themeMode = ThemeMode.light,
  }) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: TestApp(
          locale: const Locale('zh', 'HK'),
          themeMode: themeMode,
          child: const ShadowUdpView(),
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

  testWidgets('renders every row in light and dark at phone size', (
    tester,
  ) async {
    for (final mode in [ThemeMode.light, ThemeMode.dark]) {
      await pumpUdp(tester, themeMode: mode);
      expect(find.text('開啟轉發'), findsOneWidget);
      expect(find.text('禁用 STUN'), findsOneWidget);
      expect(find.text('允許埠'), findsOneWidget);
      expect(find.text('超時'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await teardown(tester);
    }
  });

  testWidgets('toggles write through to shadow data', (tester) async {
    await pumpUdp(tester);

    await tester.tap(find.text('開啟轉發'));
    await tester.pump();
    expect(container.read(shadowDataProvider).udp.forward, isFalse);

    await tester.tap(find.text('禁用 STUN'));
    await tester.pump();
    expect(container.read(shadowDataProvider).udp.blockStun, isTrue);
    await teardown(tester);
  });

  testWidgets('ports form rejects junk and saves a valid list', (tester) async {
    await pumpUdp(tester);

    await tester.tap(find.text('允許埠'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'abc');
    await tester.tap(find.byTooltip('儲存'));
    await tester.pumpAndSettle();
    expect(find.textContaining('格式'), findsWidgets);
    expect(container.read(shadowDataProvider).udp.allowedPorts, isEmpty);

    await tester.enterText(find.byType(TextFormField), '53, 443');
    await tester.tap(find.byTooltip('儲存'));
    await tester.pumpAndSettle();
    expect(container.read(shadowDataProvider).udp.allowedPorts, '53, 443');
    await teardown(tester);
  });

  testWidgets('timeout writes the tun override', (tester) async {
    await pumpUdp(tester);

    await tester.tap(find.text('超時'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), '30');
    await tester.tap(find.byTooltip('儲存'));
    await tester.pumpAndSettle();

    final config = container.read(patchClashConfigProvider);
    expect(config.tunOverride.udpTimeout, 30);
    expect(config.tunOverrideKeys, contains(TunOverrideKey.udpTimeout));
    await teardown(tester);
  });
}
