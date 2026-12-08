import 'dart:io';

import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/core/controller.dart';
import 'package:fl_clash/core/interface.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/features/form/form.dart';
import 'package:fl_clash/models/models.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:fl_clash/state.dart';
import 'package:fl_clash/views/dashboard/node_edit.dart';
import 'package:flutter/widgets.dart';
import 'package:prism_ui/common_button.dart' show FilledButton;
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

/// Own nodes held in memory so add/edit flows can be observed.
class _TestCustomProxies extends CustomProxies {
  final List<CustomProxy> store = [
    CustomProxy.fromDefinition(const {
      'name': 'landing',
      'type': 'socks5',
      'server': 'isp.example.com',
      'port': 1080,
    }, id: 7),
  ];

  @override
  Stream<List<CustomProxy>> build() => Stream.value(store);

  @override
  void put(CustomProxy proxy) {
    final index = store.indexWhere((item) => item.id == proxy.id);
    if (index == -1) {
      store.add(proxy);
    } else {
      store[index] = proxy;
    }
    state = AsyncValue.data(List.of(store));
  }
}

class _ThrowingShadowAction extends ShadowAction {
  @override
  Future<void> setOwnDialer(int proxyId, String? frontRef) async {
    throw StateError('simulated dialer failure');
  }
}

Map<String, dynamic> configA() => {
  'proxies': [
    {'name': 'HK-1', 'type': 'ss', 'server': 'hk.example.com', 'port': 8388},
  ],
  'proxy-providers': {
    'prov': {
      'type': 'http',
      'url': 'https://a.example.com/provider',
      'interval': 3600,
    },
  },
  'rules': ['MATCH,DIRECT'],
};

void main() {
  late _MockCore core;
  late Profile profileA;
  late ProviderContainer container;
  late _TestCustomProxies proxies;

  setUpAll(() async {
    await useAppPaths(
      Directory.systemTemp.createTempSync('node_edit_bugs_test'),
    );
    registerFallbackValue(
      const ChangeProxyParams(groupName: '', proxyName: ''),
    );
    registerFallbackValue(
      const TestDelayParams(proxyName: '', testUrl: '', timeout: 0),
    );
  });

  Future<void> setUpContainer({
    bool throwing = false,
    ShadowData Function(Profile a)? dataBuilder,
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
    proxies = _TestCustomProxies();
    container = ProviderContainer(
      overrides: [
        currentProfileIdProvider.overrideWithBuild((_, _) => profileA.id),
        profilesProvider.overrideWith(() => TestProfiles([profileA])),
        customProxiesProvider.overrideWith(() => proxies),
        shadowDataProvider.overrideWith(
          () => _TestShadowData(
            dataBuilder?.call(profileA) ?? const ShadowData(),
          ),
        ),
        setupActionProvider.overrideWith(_RecordingSetupAction.new),
        if (throwing)
          shadowActionProvider.overrideWith(_ThrowingShadowAction.new),
        coreHandlerProvider.overrideWithValue(CoreController.scoped(core)),
        subscriptionConfigsProvider.overrideWith(
          (ref) async => {profileA.id: configA()},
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
    container.read(groupsProvider.notifier).value = [
      Group(
        type: GroupType.Selector,
        name: '__sr_sub_${profileA.id}',
        hidden: false,
        all: [
          const Proxy(name: '機場甲·HK-1', type: 'ss'),
          Proxy(
            name: '機場甲·PV-1',
            type: 'ss',
            providerName: 'sub${profileA.id}-prov',
          ),
        ],
      ),
    ];
  }

  tearDown(() => container.dispose());

  Future<void> pumpEditor(WidgetTester tester, {bool edit = false}) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    tester.view.padding = const FakeViewPadding(top: 24, bottom: 16);
    tester.view.viewPadding = const FakeViewPadding(top: 24, bottom: 16);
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
          child: Builder(
            builder: (context) => GestureDetector(
              onTap: () => Navigator.of(context).push(
                HostPageRoute<void>(
                  builder: (_) => edit
                      ? NodeEditPage(ownProxy: proxies.store.first)
                      : const NodeEditPage(),
                ),
              ),
              child: const Text('open-editor'),
            ),
          ),
        ),
      ),
    );
    await tester.runAsync(() async {
      await container.read(customProxiesProvider.future);
      await container.read(shadowCatalogProvider.future);
      await Future<void>.delayed(Duration.zero);
      await container.read(shadowCatalogProvider.future);
    });
    await tester.tap(find.text('open-editor'));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump();
    expect(find.text(edit ? '編輯伺服器' : '新增節點'), findsOneWidget);
  }

  Future<void> teardown(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 5));
  }

  Finder fieldOf(String title) => find.descendant(
    of: find.byWidgetPredicate(
      (widget) => widget is FormRow && widget.title == title,
    ),
    matching: find.byType(EditableText, skipOffstage: false),
  );

  Future<void> fillSocks5(WidgetTester tester, {required String name}) async {
    await tester.enterText(fieldOf('伺服器'), 'isp2.example.com');
    await tester.enterText(fieldOf('埠'), '1080');
    await tester.enterText(fieldOf('用戶名稱'), 'user1');
    await tester.enterText(fieldOf('密碼'), 'pass1');
    await tester.enterText(fieldOf('備註'), name);
    await tester.pump();
  }

  group('bug 3: add-node save', () {
    testWidgets('socks5 add saves and pops', (tester) async {
      await tester.runAsync(setUpContainer);
      await pumpEditor(tester);

      await fillSocks5(tester, name: 'landing2');

      await tester.ensureVisible(find.text('儲存').last);
      await tester.pump();
      await tester.tap(find.text('儲存').last);
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump();

      expect(find.text('新增節點'), findsNothing);
      expect(proxies.store.where((p) => p.name == 'landing2'), hasLength(1));
      expect(
        proxies.store
            .singleWhere((p) => p.name == 'landing2')
            .definition['udp'],
        isTrue,
      );
      expect(tester.takeException(), isNull);
      await teardown(tester);
    });

    testWidgets('editing with a provider-node front saves and pops', (
      tester,
    ) async {
      await tester.runAsync(
        () => setUpContainer(
          dataBuilder: (a) =>
              ShadowData(ownDialers: {7: shadowNodeRef(a.id, 'PV-1')}),
        ),
      );
      await pumpEditor(tester, edit: true);

      await tester.enterText(fieldOf('備註'), 'landing9');
      await tester.ensureVisible(find.text('儲存').last);
      await tester.pump();
      await tester.tap(find.text('儲存').last);
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump();

      expect(find.text('編輯伺服器'), findsNothing);
      expect(proxies.store.single.name, 'landing9');
      final dialers = container.read(shadowDataProvider).ownDialers;
      expect(dialers[7], shadowNodeRef(profileA.id, 'PV-1'));
      expect(tester.takeException(), isNull);
      await teardown(tester);
    });

    testWidgets('a duplicate name shows a visible error and keeps '
        'the form editable', (tester) async {
      await tester.runAsync(setUpContainer);
      await pumpEditor(tester);

      await fillSocks5(tester, name: 'landing');
      await tester.ensureVisible(find.text('儲存').last);
      await tester.pump();
      await tester.tap(find.text('儲存').last);
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump();

      expect(find.text('新增節點'), findsOneWidget);
      // Inline error plus banner both carry the message.
      final errorTexts = find.textContaining('已有同名節點');
      expect(errorTexts, findsWidgets);
      final hasVisibleError = errorTexts.evaluate().any((element) {
        final rect = tester.getRect(find.byWidget(element.widget));
        return rect.top >= 0 && rect.bottom <= 844;
      });
      expect(hasVisibleError, isTrue);
      final inline = find.byWidgetPredicate(
        (widget) => widget is FormRow && widget.title.contains('已有同名節點'),
      );
      expect(inline, findsOneWidget);
      await tester.ensureVisible(inline);
      await tester.pump();
      expect(inline.hitTestable(), findsOneWidget);
      final rect = tester.getRect(inline);
      expect(rect.top, greaterThanOrEqualTo(0));
      expect(rect.bottom, lessThanOrEqualTo(844));

      await tester.ensureVisible(fieldOf('備註'));
      await tester.pump();
      await tester.enterText(fieldOf('備註'), 'landing3');
      final nameField = tester.widget<EditableText>(fieldOf('備註'));
      expect(nameField.controller.text, 'landing3');
      final saveButtonFinder = find.widgetWithText(FilledButton, '儲存');
      await tester.ensureVisible(saveButtonFinder);
      await tester.pump(const Duration(milliseconds: 100));
      expect(
        tester.widget<FilledButton>(saveButtonFinder).onPressed,
        isNotNull,
      );
      expect(saveButtonFinder.hitTestable(), findsOneWidget);
      await tester.tap(saveButtonFinder);
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump();
      await tester.pump(const Duration(seconds: 2));
      await tester.pump();
      expect(find.text('新增節點'), findsNothing);
      expect(proxies.store.where((p) => p.name == 'landing3'), hasLength(1));
      expect(tester.takeException(), isNull);
      await teardown(tester);
    });

    testWidgets('a save failure re-enables the buttons and shows '
        'the error instead of freezing', (tester) async {
      await tester.runAsync(() => setUpContainer(throwing: true));
      await pumpEditor(tester);

      await fillSocks5(tester, name: 'landing4');
      await tester.ensureVisible(find.text('儲存').last);
      await tester.pump();
      await tester.tap(find.text('儲存').last);
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump();

      expect(find.text('新增節點'), findsOneWidget);
      expect(find.textContaining('儲存失敗'), findsWidgets);
      final saveButton = tester.widget<FilledButton>(
        find.widgetWithText(FilledButton, '儲存'),
      );
      expect(saveButton.onPressed, isNotNull);
      expect(tester.takeException(), isNull);
      await teardown(tester);
    });
  });
}
