import 'dart:convert';
import 'dart:io';

import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/l10n/l10n.dart';
import 'package:fl_clash/models/models.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:fl_clash/state.dart';
import 'package:fl_clash/views/dashboard/shadow_rule_test.dart';
import 'package:fl_clash/views/dashboard/shadow_settings.dart';
import 'package:fl_clash/views/dashboard/shadow_udp.dart';
import 'package:fl_clash/views/tools.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/app_paths.dart';
import '../helpers/preferences.dart';
import '../helpers/test_app.dart';
import '../helpers/test_profiles.dart';

const _retainedArbs = [
  'intl_en.arb',
  'intl_zh_HK.arb',
  'intl_zh_TW.arb',
  'intl_ja.arb',
  'intl_ko.arb',
];

// Simplified-only characters that must never appear in the two
// Traditional locales. Derived from the retired Simplified ARB:
// every character OpenCC would rewrite, minus glyphs the
// Traditional output legitimately keeps.
const _simplifiedOnly =
    '与业丢两严个为么义书于产仅从仪们优会传体余侧关内册写决准凑凭击则刚创删别务动区协单占压参发变号后吗听启员响围国图场坏块声处备复头实审宽对导将尽属带并广库应开异弃张弹强当录径态总悬惩扩扫报担拟拥拦拨择挂损换据数断无旧时显暂机权条来极标栈栏样检毕没浅测浏润溃滚满滤滥点状独献环现电画监盖盘码础确称稳筛签简类紧纠级纯纷纹线组细织终经绑结绕络绝统继绪续维缀缓编缩网罚联脚节范荐获虚装规览计订认议记许设访证识诊试话询该详语误说请读谢谱负贡财责败账质贴费资赖跃转软载辑输边达过运还这进远违连迟适选逻采释里钟钥钮链销锁错键长闭问闲间阅阶险随隐静韩页顶项须预频题颜风饱馈驻验鲜';

Map<String, Object?> _readArb(String name) {
  final text = File('arb/$name').readAsStringSync();
  return (jsonDecode(text) as Map).cast<String, Object?>();
}

Set<String> _messageKeys(Map<String, Object?> arb) => {
  for (final key in arb.keys)
    if (!key.startsWith('@')) key,
};

class _TestShadowData extends ShadowDataNotifier {
  @override
  ShadowData build() => const ShadowData();

  @override
  Future<void> save(ShadowData data) async {
    state = data;
  }
}

class _RecordingSetupAction extends SetupAction {
  @override
  void applyProfileDebounce({bool silence = false, bool force = false}) {}
}

void main() {
  group('ARB audit', () {
    test('the five retained locales carry identical key sets', () {
      final template = _messageKeys(_readArb('intl_en.arb'));
      for (final name in _retainedArbs) {
        expect(_messageKeys(_readArb(name)), template, reason: name);
      }
      expect(_messageKeys(_readArb('intl_zh.arb')), template);
    });

    test('removed locales have no ARB left', () {
      for (final name in ['intl_es.arb', 'intl_fr.arb', 'intl_ru.arb']) {
        expect(File('arb/$name').existsSync(), isFalse, reason: name);
      }
    });

    test('Traditional locales contain no Simplified-only characters', () {
      final banned = _simplifiedOnly.runes.toSet();
      for (final name in ['intl_zh_HK.arb', 'intl_zh_TW.arb']) {
        final arb = _readArb(name);
        for (final entry in arb.entries) {
          final value = entry.value;
          if (value is! String) {
            continue;
          }
          final found = value.runes.where(banned.contains).toList();
          expect(
            found,
            isEmpty,
            reason:
                '$name ${entry.key}: '
                '${String.fromCharCodes(found)} in "$value"',
          );
        }
      }
    });

    test('Hong Kong and Taiwan wordings differ where usage differs', () {
      final hk = _readArb('intl_zh_HK.arb');
      final tw = _readArb('intl_zh_TW.arb');
      expect(hk['port'], '埠');
      expect(tw['port'], '連接埠');
      expect(hk['shadowAllowedPorts'], '允許埠');
      expect(tw['shadowAllowedPorts'], '允許連接埠');
      expect(hk['username'], '用戶名稱');
      expect(tw['username'], '使用者名稱');
      expect(hk['shadowOnDemandDesc'], contains('網絡'));
      expect(tw['shadowOnDemandDesc'], contains('網路'));
      expect(hk['dashboard'], '首頁');
      expect(hk['settings'], '設定');
      expect(hk['server'], '伺服器');
    });
  });

  group('locale resolution', () {
    test('supported locales are exactly the retained five', () {
      expect(supportedAppLocales, const [
        Locale('zh', 'HK'),
        Locale('zh', 'TW'),
        Locale('ja'),
        Locale('en'),
        Locale('ko'),
      ]);
      expect(defaultAppLocale, const Locale('zh', 'HK'));
    });

    test('missing or removed choices resolve to Traditional Cantonese', () {
      for (final stored in [
        null,
        '',
        'zh',
        'zh_CN',
        'zh-Hans',
        'zh_SG',
        'es',
        'fr',
        'ru',
        'de',
        'pt_BR',
      ]) {
        expect(
          resolveAppLocale(stored),
          const Locale('zh', 'HK'),
          reason: '$stored',
        );
        expect(migrateAppLocale(stored), 'zh_HK', reason: '$stored');
      }
    });

    test('retained choices survive migration', () {
      expect(resolveAppLocale('zh_HK'), const Locale('zh', 'HK'));
      expect(resolveAppLocale('zh-TW'), const Locale('zh', 'TW'));
      expect(resolveAppLocale('ja'), const Locale('ja'));
      expect(resolveAppLocale('en_US'), const Locale('en'));
      expect(resolveAppLocale('ko'), const Locale('ko'));
      expect(migrateAppLocale('zh_TW'), 'zh_TW');
      expect(migrateAppLocale('ja'), 'ja');
    });

    test('language names read in their own language', () {
      final hk = lookupAppLocalizations(const Locale('zh', 'HK'));
      expect(hk.zhHK, '繁體粵語');
      expect(hk.zhTW, '繁體中文');
      expect(hk.ja, '日本語');
      expect(hk.en, 'English');
      expect(hk.ko, '한국어');
      expect(const Locale('zh', 'HK').label, '繁體粵語');
    });

    test('shadow strings are translated in every retained locale', () {
      final hk = lookupAppLocalizations(const Locale('zh', 'HK'));
      final tw = lookupAppLocalizations(const Locale('zh', 'TW'));
      final en = lookupAppLocalizations(const Locale('en'));
      final ja = lookupAppLocalizations(const Locale('ja'));
      final ko = lookupAppLocalizations(const Locale('ko'));
      expect(hk.shadowGlobalRouting, '全域路由');
      expect(hk.shadowDialerProxy, '代理通過');
      expect(tw.shadowDialerProxy, '代理通過');
      expect(en.shadowDialerProxy, 'Dialer Proxy');
      expect(en.shadowGlobalRouting, 'Global Routing');
      expect(ja.shadowGlobalRouting, 'グローバルルーティング');
      expect(ko.shadowGlobalRouting, '글로벌 라우팅');
      expect(en.shadowNodeCount(2), '2 nodes');
      expect(hk.shadowNodeCount(2), '2 個節點');
    });
  });

  group('language menu and pages', () {
    late ProviderContainer container;

    setUpAll(() async {
      await useAppPaths(Directory.systemTemp.createTempSync('app_locale'));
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

    Future<void> pumpPage(
      WidgetTester tester,
      Widget page,
      Locale locale,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      container.read(viewSizeProvider.notifier).value = const Size(390, 844);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: TestApp(locale: locale, child: page),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
    }

    testWidgets('the language menu offers exactly five languages', (
      tester,
    ) async {
      await pumpPage(tester, const ToolsView(), const Locale('zh', 'HK'));

      expect(find.text('語言'), findsOneWidget);
      expect(find.text('繁體粵語'), findsOneWidget);

      await tester.tap(find.text('語言'));
      await tester.pumpAndSettle();

      for (final label in ['繁體粵語', '繁體中文', '日本語', 'English', '한국어']) {
        expect(find.text(label), findsWidgets, reason: label);
      }
      for (final label in ['簡體中文', '中文簡体', 'Spanish', 'Français']) {
        expect(find.text(label), findsNothing, reason: label);
      }
      expect(tester.takeException(), isNull);
    });

    for (final locale in const [Locale('zh', 'HK'), Locale('zh', 'TW')]) {
      testWidgets('shadow pages render without overflow in $locale', (
        tester,
      ) async {
        await pumpPage(tester, const ShadowUdpView(), locale);
        expect(find.text('開啟轉發'), findsOneWidget);
        expect(
          find.text(locale.countryCode == 'HK' ? '允許埠' : '允許連接埠'),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);

        await pumpPage(tester, const ShadowDelayTestPage(), locale);
        expect(find.text('延遲測試'), findsWidgets);
        expect(find.text('測試方法'), findsOneWidget);
        expect(tester.takeException(), isNull);

        await pumpPage(tester, const ShadowRuleTestPage(), locale);
        expect(find.text('測試規則'), findsWidgets);
        expect(find.text('測試'), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('shadow pages carry no Chinese residue in English', (
      tester,
    ) async {
      await pumpPage(tester, const ShadowUdpView(), const Locale('en'));
      expect(find.text('Enable Forwarding'), findsOneWidget);
      expect(find.text('Allowed Ports'), findsOneWidget);
      expect(find.text('開啟轉發'), findsNothing);
      expect(tester.takeException(), isNull);
    });
  });
}
