part of '../state.dart';

/// Shadowrocket-layer groups persist selections in ShadowData.
bool isShadowGroupName(Ref ref, String groupName) {
  if (groupName == GroupName.GLOBAL.name ||
      isShadowInternalGroupName(groupName)) {
    return true;
  }
  final data = ref.read(shadowDataProvider);
  if (data.groups.any((group) => group.name == groupName)) {
    return true;
  }
  return groupName == shadowIspGroupName ||
      groupName == shadowFrontGroupName ||
      groupName == shadowMasterGroupName ||
      groupName.startsWith('$shadowIspGroupName (SR') ||
      groupName.startsWith('$shadowFrontGroupName (SR') ||
      groupName.startsWith('$shadowMasterGroupName (SR');
}

/// Subscription fetch headers; password is HTTP Basic with empty user name.
Map<String, String>? subscriptionFetchHeaders(SubscriptionSettings? settings) {
  if (settings == null) {
    return null;
  }
  final headers = <String, String>{
    if (settings.userAgent.isNotEmpty) 'User-Agent': settings.userAgent,
    if (settings.password.isNotEmpty)
      'Authorization':
          'Basic ${base64.encode(utf8.encode(':${settings.password}'))}',
  };
  return headers.isEmpty ? null : headers;
}

@Riverpod(keepAlive: true)
class ShadowDataNotifier extends _$ShadowDataNotifier {
  @override
  ShadowData build() {
    _load();
    return const ShadowData();
  }

  Future<void> _load() async {
    final data = await preferences.getShadowData();
    if (!ref.mounted) {
      return;
    }
    if (data.directOverride) {
      await save(data.copyWith(directOverride: false));
    } else {
      state = data;
    }
  }

  Future<void> save(ShadowData data) async {
    state = data;
    await preferences.saveShadowData(data);
  }
}

@riverpod
List<Profile> shadowSubscriptions(Ref ref) {
  final profiles = ref.watch(profilesProvider);
  return [
    for (final profile in profiles)
      if (profile.type != ProfileType.custom) profile,
  ];
}

/// Custom profiles keep stock FlClash setup.
@riverpod
bool shadowMode(Ref ref) {
  final profile = ref.watch(currentProfileProvider);
  return profile == null || profile.type != ProfileType.custom;
}

/// Refetched only when subscription identity or update stamp changes.
@riverpod
Future<Map<int, Map<String, dynamic>>> subscriptionConfigs(Ref ref) async {
  ref.watch(
    profilesProvider.select(
      (profiles) => [
        for (final profile in profiles)
          if (profile.type != ProfileType.custom)
            '${profile.id}:${profile.lastUpdateDate?.millisecondsSinceEpoch}',
      ].join('|'),
    ),
  );
  final subscriptions = ref.read(shadowSubscriptionsProvider);
  final core = ref.read(coreHandlerProvider);
  final configs = <int, Map<String, dynamic>>{};
  for (final profile in subscriptions) {
    try {
      configs[profile.id] = await core.readConfig(profile.id);
    } catch (_) {
      configs[profile.id] = const {};
    }
  }
  return configs;
}

@riverpod
Map<String, List<ShadowProviderNode>> shadowProviderNodes(Ref ref) {
  final groups = ref.watch(groupsProvider);
  final nodes = <String, List<ShadowProviderNode>>{};
  for (final group in groups) {
    for (final proxy in group.all) {
      final provider = proxy.providerName;
      if (provider == null || !provider.startsWith('sub')) {
        continue;
      }
      final list = nodes.putIfAbsent(provider, () => []);
      if (!list.any((node) => node.name == proxy.name)) {
        list.add((name: proxy.name, type: proxy.type));
      }
    }
  }
  return nodes;
}

/// Read-only fold for UI; setup runs the same fold.
@riverpod
Future<ShadowFoldResult> shadowFold(Ref ref) async {
  final subscriptions = ref.watch(shadowSubscriptionsProvider);
  final configs = await ref.watch(subscriptionConfigsProvider.future);
  final data = ref.watch(shadowDataProvider);
  final own = ref.watch(customProxiesProvider).value ?? const [];
  final providerNodes = ref.watch(shadowProviderNodesProvider);
  return buildShadowConfig(
    ShadowFoldInput(
      subscriptions: [
        for (final profile in subscriptions)
          ShadowSubscriptionInput(
            id: profile.id,
            label: profile.realLabel,
            config: configs[profile.id] ?? const {},
            settings: data.settings[profile.id] ?? const SubscriptionSettings(),
          ),
      ],
      ownProxies: [
        for (final proxy in own)
          ShadowOwnProxyInput(id: proxy.id, definition: proxy.definition),
      ],
      data: data,
      providerNodes: providerNodes,
    ),
  );
}

/// Last computed catalog, for synchronous selection derivation without
/// triggering a config refetch during setup.
@Riverpod(keepAlive: true)
class ShadowCatalogCache extends _$ShadowCatalogCache {
  @override
  ShadowCatalog? build() => null;

  void set(ShadowCatalog? catalog) {
    if (!identical(state, catalog)) {
      state = catalog;
    }
  }
}

@riverpod
Future<ShadowCatalog> shadowCatalog(Ref ref) async {
  final fold = await ref.watch(shadowFoldProvider.future);
  ref.read(shadowCatalogCacheProvider.notifier).set(fold.catalog);
  return fold.catalog;
}

/// Single home selection, with legacy-selection fallback before migration.
@riverpod
ShadowNodeInfo? shadowCurrentNode(Ref ref) {
  final catalog = ref.watch(shadowCatalogProvider).value;
  if (catalog == null) {
    return null;
  }
  return shadowResolveCurrentNode(catalog, ref.watch(shadowDataProvider));
}

/// The single selected node's generated name, in every routing mode.
@riverpod
String? shadowTopNodeName(Ref ref) {
  final catalog = ref.watch(shadowCatalogProvider).value;
  if (catalog == null) {
    return null;
  }
  return shadowResolveCurrentNode(
    catalog,
    ref.watch(shadowDataProvider),
  )?.generatedName;
}

@Riverpod(keepAlive: true)
class ShadowExpandedSections extends _$ShadowExpandedSections {
  @override
  Set<String> build() => {'local'};

  void toggle(String key) {
    final next = {...state};
    if (!next.remove(key)) {
      next.add(key);
    }
    state = next;
  }
}
