import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/models/models.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:riverpod/riverpod.dart';

class _CountingSetupAction extends SetupAction {
  int refolds = 0;

  @override
  void applyProfileDebounce({bool silence = false, bool force = false}) {
    refolds++;
  }
}

class _TestShadowData extends ShadowDataNotifier {
  _TestShadowData(this.initial);

  final ShadowData initial;

  @override
  ShadowData build() => initial;
}

Group _groupWith(List<Proxy> proxies) {
  return Group(
    type: GroupType.Selector,
    name: '機場甲',
    hidden: false,
    all: proxies,
  );
}

const _hk = Proxy(name: 'HK-1', type: 'ss', providerName: 'sub1-main');
const _jp = Proxy(name: 'JP-1', type: 'ss', providerName: 'sub1-main');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  ProviderContainer containerWith({
    required ShadowData data,
    bool shadow = true,
  }) {
    final container = ProviderContainer(
      overrides: [
        setupActionProvider.overrideWith(_CountingSetupAction.new),
        shadowModeProvider.overrideWithValue(shadow),
        shadowDataProvider.overrideWith(() => _TestShadowData(data)),
      ],
    );
    addTearDown(container.dispose);
    container.read(setupActionProvider.notifier);
    return container;
  }

  _CountingSetupAction actionOf(ProviderContainer container) =>
      container.read(setupActionProvider.notifier) as _CountingSetupAction;

  Future<void> settle() => Future<void>.delayed(Duration.zero);

  test('provider nodes arriving after setup refold exactly once', () async {
    final container = containerWith(
      data: const ShadowData(
        nodeDialers: {
          1: {'HK-1': 'o:7'},
        },
      ),
    );
    container.read(coreStatusProvider.notifier).value = CoreStatus.connected;
    await settle();
    expect(actionOf(container).refolds, 0);

    container.read(groupsProvider.notifier).value = [
      _groupWith(const [_hk]),
    ];
    await settle();
    expect(actionOf(container).refolds, 1);

    // The same report again (the refold's own group refresh) must
    // not loop.
    container.read(groupsProvider.notifier).value = [
      _groupWith(const [_hk]),
    ];
    await settle();
    expect(actionOf(container).refolds, 1);

    container.read(groupsProvider.notifier).value = [
      _groupWith(const [_hk, _jp]),
    ];
    await settle();
    expect(actionOf(container).refolds, 2);
  });

  test('no refold while disconnected or without provider dependence', () async {
    final container = containerWith(
      data: const ShadowData(
        nodeDialers: {
          1: {'HK-1': 'o:7'},
        },
      ),
    );
    container.read(coreStatusProvider.notifier).value = CoreStatus.disconnected;
    container.read(groupsProvider.notifier).value = [
      _groupWith(const [_hk]),
    ];
    await settle();
    expect(actionOf(container).refolds, 0);

    container.read(coreStatusProvider.notifier).value = CoreStatus.connected;
    container.read(groupsProvider.notifier).value = [
      _groupWith(const [_hk, _jp]),
    ];
    await settle();
    expect(actionOf(container).refolds, 1);

    final independent = containerWith(data: const ShadowData());
    independent.read(coreStatusProvider.notifier).value = CoreStatus.connected;
    independent.read(groupsProvider.notifier).value = [
      _groupWith(const [_hk]),
    ];
    await settle();
    expect(actionOf(independent).refolds, 0);
  });

  test('stock mode never refolds from provider reports', () async {
    final container = containerWith(
      data: const ShadowData(
        nodeDialers: {
          1: {'HK-1': 'o:7'},
        },
      ),
      shadow: false,
    );
    container.read(coreStatusProvider.notifier).value = CoreStatus.connected;
    container.read(groupsProvider.notifier).value = [
      _groupWith(const [_hk]),
    ];
    await settle();
    expect(actionOf(container).refolds, 0);
  });
}
