import 'app_localizations.dart';
import 'dart:convert';

import 'shadow_chain.dart';
import 'shadow_data.dart';

/// One subscription feeding the fold: its parsed config plus the
/// options from its edit page. Only `proxies` and `proxy-providers`
/// are read; bundled groups and rules are discarded by design.
class ShadowSubscriptionInput {
  const ShadowSubscriptionInput({
    required this.id,
    required this.label,
    required this.config,
    this.settings = const SubscriptionSettings(),
  });

  final int id;
  final String label;
  final Map<String, dynamic> config;
  final SubscriptionSettings settings;
}

class ShadowOwnProxyInput {
  const ShadowOwnProxyInput({required this.id, required this.definition});

  final int id;
  final Map<String, dynamic> definition;
}

/// A provider node as the Core last reported it: generated name + type.
typedef ShadowProviderNode = ({String name, String type});

class ShadowFoldInput {
  const ShadowFoldInput({
    this.subscriptions = const [],
    this.ownProxies = const [],
    this.data = const ShadowData(),
    this.providerNodes = const {},
    this.droppedRefs = const {},
    this.baseConfig = const {},
  });

  final List<ShadowSubscriptionInput> subscriptions;
  final List<ShadowOwnProxyInput> ownProxies;
  final ShadowData data;

  /// Generated provider key → nodes the Core reported for it.
  final Map<String, List<ShadowProviderNode>> providerNodes;

  /// Node references dropped before the fold (failed validation).
  final Set<String> droppedRefs;

  /// Config sections carried over untouched (dns, hosts, sniffer).
  final Map<String, dynamic> baseConfig;
}

/// A node as the UI knows it: original name for display, generated
/// name for the Core.
class ShadowNodeInfo {
  const ShadowNodeInfo({
    required this.ref,
    required this.generatedName,
    required this.originalName,
    required this.type,
    this.subscriptionId,
    this.ownId,
    this.providerKey,
    this.definition,
    this.dialerRef,
    this.dialerName,
  });

  final String ref;
  final String generatedName;
  final String originalName;
  final String type;
  final int? subscriptionId;
  final int? ownId;
  final String? providerKey;

  /// Inline definition when the fold has one; null for provider nodes.
  final Map<String, dynamic>? definition;

  /// The stored front reference, when one is set (even if dropped).
  final String? dialerRef;

  /// The resolved front generated name actually folded in.
  final String? dialerName;

  bool get isOwn => ownId != null;

  bool get isLanding => isOwn || dialerName != null;
}

class ShadowCatalog {
  const ShadowCatalog({
    this.own = const [],
    this.bySubscription = const {},
    this.byGeneratedName = const {},
    this.masterName,
    this.ispName,
    this.frontName,
    this.subGroupNames = const {},
    this.groupNames = const {},
  });

  final List<ShadowNodeInfo> own;
  final Map<int, List<ShadowNodeInfo>> bySubscription;
  final Map<String, ShadowNodeInfo> byGeneratedName;
  final String? masterName;
  final String? ispName;
  final String? frontName;

  /// Subscription profile id → generated group name.
  final Map<int, String> subGroupNames;

  /// User group id → generated group name (only generated groups).
  final Map<int, String> groupNames;

  ShadowNodeInfo? nodeByRef(String ref) {
    for (final node in byGeneratedName.values) {
      if (node.ref == ref) {
        return node;
      }
    }
    return null;
  }

  List<ShadowNodeInfo> get allNodes => [
    ...own,
    for (final nodes in bySubscription.values) ...nodes,
  ];
}

/// Whether a persisted selection key belongs to the structural layer
/// (derived from the current node) rather than a user group.
bool shadowIsStructuralSelectionKey(String key, ShadowCatalog? catalog) {
  if (key == 'GLOBAL' || isShadowInternalGroupName(key)) {
    return true;
  }
  if (catalog != null &&
      (key == catalog.masterName ||
          key == catalog.ispName ||
          key == catalog.frontName ||
          catalog.subGroupNames.values.contains(key))) {
    return true;
  }
  return key == shadowIspGroupName ||
      key == shadowFrontGroupName ||
      key == shadowMasterGroupName ||
      key.startsWith('$shadowIspGroupName (SR') ||
      key.startsWith('$shadowFrontGroupName (SR') ||
      key.startsWith('$shadowMasterGroupName (SR');
}

/// The home list's single selected node: the stored reference when
/// present, otherwise the leaf the pre-single-select selections
/// pointed at (the upgrade path).
ShadowNodeInfo? shadowResolveCurrentNode(
  ShadowCatalog catalog,
  ShadowData data,
) {
  final ref = data.currentNodeRef;
  if (ref != null) {
    return catalog.nodeByRef(ref);
  }
  return _legacySelectedNode(catalog, data.selections);
}

/// The full selection map the Core should run: user-group selections
/// as stored, structural selections derived from the single current
/// node, and GLOBAL pinned to the master group. The master group is
/// internal plumbing for MATCH and GLOBAL; it never selects DIRECT.
Map<String, String> shadowDerivedSelections(
  ShadowCatalog catalog,
  ShadowData data,
) {
  final userGroupNames = catalog.groupNames.values.toSet();
  final derived = <String, String>{
    for (final entry in data.selections.entries)
      if (userGroupNames.contains(entry.key)) entry.key: entry.value,
  };
  final master = catalog.masterName;
  if (master == null) {
    return derived;
  }
  derived['GLOBAL'] = master;
  final node = shadowResolveCurrentNode(catalog, data);
  if (node == null) {
    final fallback = catalog.ispName ?? catalog.frontName;
    if (fallback != null) {
      derived[master] = fallback;
    }
    return derived;
  }
  if (node.isLanding) {
    final isp = catalog.ispName;
    if (isp != null) {
      derived[isp] = node.generatedName;
      derived[master] = isp;
    }
    return derived;
  }
  final front = catalog.frontName;
  final subGroup = catalog.subGroupNames[node.subscriptionId];
  if (front != null && subGroup != null) {
    derived[subGroup] = node.generatedName;
    derived[front] = subGroup;
    derived[master] = front;
  }
  return derived;
}

ShadowNodeInfo? _legacySelectedNode(
  ShadowCatalog catalog,
  Map<String, String> selections,
) {
  final master = catalog.masterName;
  if (master == null) {
    return null;
  }
  String? walk(String groupName) {
    var current = groupName;
    for (var depth = 0; depth < 8; depth++) {
      final next = selections[current];
      if (next == null) {
        return null;
      }
      if (catalog.byGeneratedName.containsKey(next)) {
        return next;
      }
      current = next;
    }
    return null;
  }

  final direct = walk(master);
  if (direct != null) {
    return catalog.byGeneratedName[direct];
  }
  // Master sat at DIRECT: recover the node either side last held so
  // switching back restores it.
  for (final side in [catalog.ispName, catalog.frontName]) {
    if (side == null) {
      continue;
    }
    final leaf = walk(side);
    if (leaf != null) {
      return catalog.byGeneratedName[leaf];
    }
  }
  return null;
}

class ShadowFoldResult {
  const ShadowFoldResult({
    required this.config,
    required this.catalog,
    this.warnings = const [],
  });

  final Map<String, dynamic> config;
  final ShadowCatalog catalog;
  final List<String> warnings;
}

const _reservedNames = {
  'DIRECT',
  'REJECT',
  'REJECT-DROP',
  'COMPATIBLE',
  'PASS',
  'PASS-RULE',
  'GLOBAL',
};

const _knownRuleTypes = {
  'DOMAIN',
  'DOMAIN-SUFFIX',
  'DOMAIN-KEYWORD',
  'DOMAIN-REGEX',
  'GEOSITE',
  'GEOIP',
  'IP-CIDR',
  'IP-CIDR6',
  'IP-SUFFIX',
  'SRC-IP-CIDR',
  'SRC-IP-SUFFIX',
  'SRC-PORT',
  'DST-PORT',
  'PROCESS-NAME',
  'PROCESS-PATH',
  'NETWORK',
  'RULE-SET',
  'MATCH',
};

/// The fold maps structure only: the container subscription config
/// passes through verbatim and the stock patch path owns every
/// underlying section (dns, sniffer, tun, hosts, profile). The one
/// repair is reference mapping — a nameserver detour naming a
/// template group the fold discarded is remapped to the generated
/// master group, its structural equivalent, exactly as rule targets
/// are remapped. Entries, transports, ordering and lists are never
/// rewritten; a detour naming a generated group, DIRECT, GLOBAL or
/// RULES stays as written.
void _remapDnsDetours(
  Map<String, dynamic> config, {
  required Set<String> detourTargets,
  String? remapTarget,
}) {
  final dns = config['dns'];
  if (dns is! Map) {
    return;
  }
  String remapEntry(String entry) {
    final hash = entry.indexOf('#');
    if (hash < 0) {
      return entry;
    }
    final detour = entry.substring(hash + 1).trim();
    if (detour.isEmpty || detour == 'RULES' || detourTargets.contains(detour)) {
      return entry;
    }
    final base = entry.substring(0, hash);
    return remapTarget == null ? base : '$base#$remapTarget';
  }

  Object? remapValue(Object? value) => switch (value) {
    final List list => [for (final e in list) remapEntry(e.toString())],
    final String text => remapEntry(text),
    _ => value,
  };

  final next = Map<String, dynamic>.from(dns);
  for (final key in const [
    'nameserver',
    'fallback',
    'default-nameserver',
    'direct-nameserver',
    'proxy-server-nameserver',
  ]) {
    if (next[key] != null) {
      next[key] = remapValue(next[key]);
    }
  }
  for (final key in const [
    'nameserver-policy',
    'proxy-server-nameserver-policy',
  ]) {
    final policy = next[key];
    if (policy is Map) {
      next[key] = {
        for (final entry in policy.entries) entry.key: remapValue(entry.value),
      };
    }
  }
  config['dns'] = next;
}

String shadowSubscriptionPrefix(String label) => '$label·';

String shadowSubGroupName(int profileId) => '__sr_sub_$profileId';

bool isShadowInternalGroupName(String name) => name.startsWith('__sr_sub_');

/// Whether [filter] (keywords or a regex) keeps a node named [name].
bool shadowFilterMatches(String filter, String name) {
  final regex = _filterRegex(filter);
  if (regex != null) {
    return regex.hasMatch(name);
  }
  final keywords = _filterKeywords(filter);
  if (keywords.isEmpty) {
    return true;
  }
  final lowered = name.toLowerCase();
  return keywords.any((keyword) => lowered.contains(keyword.toLowerCase()));
}

/// The mihomo `filter` expression equivalent of [filter], or null
/// when the filter keeps everything.
String? shadowFilterPattern(String filter) {
  if (filter.trim().isEmpty) {
    return null;
  }
  if (_filterRegex(filter) != null) {
    return filter.trim();
  }
  final keywords = _filterKeywords(filter);
  if (keywords.isEmpty) {
    return null;
  }
  return keywords.map(RegExp.escape).join('|');
}

RegExp? _filterRegex(String filter) {
  final trimmed = filter.trim();
  if (trimmed.isEmpty || !RegExp(r'[\^$.*+?()\[\]{}|\\]').hasMatch(trimmed)) {
    return null;
  }
  try {
    return RegExp(trimmed);
  } on FormatException {
    return null;
  }
}

List<String> _filterKeywords(String filter) => [
  for (final part in filter.split(RegExp(r'[\s,，;；]+')))
    if (part.trim().isNotEmpty) part.trim(),
];

/// Group filters match original names; generated names carry the
/// subscription prefix, so a leading anchor has to step over it.
String shadowGroupFilterPattern(String filter) {
  final trimmed = filter.trim();
  if (trimmed.startsWith('^')) {
    return '^(?:[^·]*·)?${trimmed.substring(1)}';
  }
  return trimmed;
}

bool shadowGroupFilterMatches(String filter, String originalName) {
  if (filter.trim().isEmpty) {
    return false;
  }
  try {
    return RegExp(filter.trim()).hasMatch(originalName);
  } on FormatException {
    return false;
  }
}

ShadowFoldResult buildShadowConfig(ShadowFoldInput input) {
  final warnings = <String>[];
  final data = input.data;

  // Subscription inline nodes, renamed under their subscription.
  final subInline = <int, List<_FoldNode>>{};
  final generatedNames = <String>{..._reservedNames};
  for (final subscription in input.subscriptions) {
    final prefix = shadowSubscriptionPrefix(subscription.label);
    final settings = subscription.settings;
    final nodes = <_FoldNode>[];
    final seenOriginals = <String>{};
    final rawProxies = subscription.config['proxies'];
    if (rawProxies is List) {
      for (final raw in rawProxies) {
        if (raw is! Map) {
          continue;
        }
        final definition = raw.cast<String, dynamic>();
        final originalName = definition['name']?.toString() ?? '';
        if (originalName.isEmpty || !seenOriginals.add(originalName)) {
          continue;
        }
        final ref = shadowNodeRef(subscription.id, originalName);
        if (input.droppedRefs.contains(ref)) {
          continue;
        }
        if (!shadowFilterMatches(settings.filter, originalName)) {
          continue;
        }
        var generatedName = '$prefix$originalName';
        var suffix = 2;
        while (generatedNames.contains(generatedName)) {
          generatedName = '$prefix$originalName #${suffix++}';
        }
        generatedNames.add(generatedName);
        nodes.add(
          _FoldNode(
            ref: ref,
            generatedName: generatedName,
            originalName: originalName,
            type: definition['type']?.toString() ?? '',
            subscriptionId: subscription.id,
            definition: _applyTriState(definition, settings),
          ),
        );
        if (settings.maxNodes != null && nodes.length >= settings.maxNodes!) {
          break;
        }
      }
    }
    subInline[subscription.id] = nodes;
  }

  // Own nodes keep their names unless one is already taken.
  final ownNodes = <_FoldNode>[];
  for (final own in input.ownProxies) {
    final ref = shadowOwnRef(own.id);
    if (input.droppedRefs.contains(ref)) {
      continue;
    }
    final originalName = own.definition['name']?.toString() ?? '';
    if (originalName.isEmpty) {
      continue;
    }
    var generatedName = originalName;
    var suffix = 2;
    while (generatedNames.contains(generatedName)) {
      generatedName = suffix == 2
          ? '$originalName (本地)'
          : '$originalName (本地 $suffix)';
      suffix++;
    }
    generatedNames.add(generatedName);
    ownNodes.add(
      _FoldNode(
        ref: ref,
        generatedName: generatedName,
        originalName: originalName,
        type: own.definition['type']?.toString() ?? '',
        ownId: own.id,
        definition: {...own.definition},
      ),
    );
  }

  // Providers carried over under scoped keys, with the subscription
  // options folded into their overrides and filters.
  final providers = <String, Map<String, dynamic>>{};
  final subProviderKeys = <int, List<String>>{};
  final providerSubscription = <String, int>{};
  for (final subscription in input.subscriptions) {
    final prefix = shadowSubscriptionPrefix(subscription.label);
    final settings = subscription.settings;
    final rawProviders = subscription.config['proxy-providers'];
    final keys = <String>[];
    if (rawProviders is Map) {
      for (final entry in rawProviders.entries) {
        if (entry.value is! Map) {
          continue;
        }
        final key = 'sub${subscription.id}-${entry.key}';
        final definition = (entry.value as Map).cast<String, dynamic>();
        providers[key] = _foldProvider(definition, prefix, settings, warnings);
        keys.add(key);
        providerSubscription[key] = subscription.id;
      }
    }
    subProviderKeys[subscription.id] = keys;
  }

  // Provider nodes the Core already knows join the catalog.
  final providerNodes = <_FoldNode>[];
  for (final entry in input.providerNodes.entries) {
    final subscriptionId = providerSubscription[entry.key];
    if (subscriptionId == null) {
      continue;
    }
    final subscription = input.subscriptions.firstWhere(
      (item) => item.id == subscriptionId,
    );
    final prefix = shadowSubscriptionPrefix(subscription.label);
    for (final node in entry.value) {
      final originalName = node.name.startsWith(prefix)
          ? node.name.substring(prefix.length)
          : node.name;
      providerNodes.add(
        _FoldNode(
          ref: shadowNodeRef(subscriptionId, originalName),
          generatedName: node.name,
          originalName: originalName,
          type: node.type,
          subscriptionId: subscriptionId,
          providerKey: entry.key,
        ),
      );
    }
  }

  final allNodes = [
    ...ownNodes,
    for (final nodes in subInline.values) ...nodes,
    ...providerNodes,
  ];
  final byRef = {for (final node in allNodes) node.ref: node};
  final byOriginalName = <String, _FoldNode>{};
  for (final node in allNodes) {
    byOriginalName.putIfAbsent(node.originalName, () => node);
  }

  // Structural group names, dodging user groups that took them first.
  final userGroupNames = {for (final group in data.groups) group.name};
  String structuralName(String base) {
    var name = base;
    var suffix = 2;
    while (userGroupNames.contains(name) || _reservedNames.contains(name)) {
      name = '$base (SR${suffix == 2 ? '' : ' $suffix'})';
      suffix++;
    }
    return name;
  }

  final ispName = structuralName(shadowIspGroupName);
  final frontName = structuralName(shadowFrontGroupName);
  final masterName = structuralName(shadowMasterGroupName);

  final subGroupNames = <int, String>{
    for (final subscription in input.subscriptions)
      if ((subInline[subscription.id]?.isNotEmpty ?? false) ||
          (subProviderKeys[subscription.id]?.isNotEmpty ?? false))
        subscription.id: shadowSubGroupName(subscription.id),
  };

  // User groups: checked members plus filter hits.
  final groupDefs = <int, _FoldGroup>{};
  for (final group in data.groups) {
    final members = <String>[];
    final groupMembers = <int>[];
    for (final ref in group.memberRefs) {
      final resolved = _resolveRef(
        ref,
        byRef: byRef,
        byOriginalName: byOriginalName,
        subGroupNames: subGroupNames,
      );
      if (resolved == null) {
        if (ref.startsWith('g:')) {
          final memberId = int.tryParse(ref.substring(2));
          if (memberId != null && memberId != group.id) {
            groupMembers.add(memberId);
          }
        }
        continue;
      }
      if (!members.contains(resolved)) {
        members.add(resolved);
      }
    }
    final filterHits = <String>[];
    if (group.filter.trim().isNotEmpty) {
      if (_tryRegExp(group.filter) == null) {
        warnings.add(
          currentAppLocalizations.shadowWarnGroupFilterInvalid(group.name),
        );
      } else {
        for (final node in [
          ...ownNodes,
          ...subInline.values.expand((n) => n),
        ]) {
          if (shadowGroupFilterMatches(group.filter, node.originalName) &&
              !members.contains(node.generatedName)) {
            filterHits.add(node.generatedName);
          }
        }
      }
    }
    groupDefs[group.id] = _FoldGroup(
      group: group,
      members: [...members, ...filterHits],
      groupMembers: groupMembers,
    );
  }
  _dropGroupCycles(groupDefs, warnings);

  final generatedGroupNames = <int, String>{};
  final groupConfigs = <Map<String, dynamic>>[];
  final allProviderKeys = [for (final keys in subProviderKeys.values) ...keys];
  for (final group in data.groups) {
    final def = groupDefs[group.id]!;
    final members = [
      ...def.members,
      for (final memberId in def.groupMembers)
        if (data.groupById(memberId) case final member?) member.name,
    ];
    final hasFilter =
        group.filter.trim().isNotEmpty && _tryRegExp(group.filter) != null;
    if (members.isEmpty && !hasFilter) {
      warnings.add(
        currentAppLocalizations.shadowWarnGroupNoMembers(group.name),
      );
      continue;
    }
    if (_reservedNames.contains(group.name)) {
      warnings.add(
        currentAppLocalizations.shadowWarnGroupBuiltinName(group.name),
      );
      continue;
    }
    generatedGroupNames[group.id] = group.name;
    groupConfigs.add({
      'name': group.name,
      'type': group.type.mihomoType,
      if (members.isNotEmpty) 'proxies': members,
      if (hasFilter && allProviderKeys.isNotEmpty) 'use': allProviderKeys,
      if (hasFilter) 'filter': shadowGroupFilterPattern(group.filter),
      if (group.type != ShadowGroupType.select) ...{
        'url': group.testUrl.isEmpty
            ? 'http://www.gstatic.com/generate_204'
            : group.testUrl,
        'interval': group.interval <= 0 ? 300 : group.interval,
      },
      if (group.type == ShadowGroupType.select) 'empty-fallback': 'DIRECT',
    });
  }

  // Subscriptions groups list every node of their subscription.
  for (final subscription in input.subscriptions) {
    final name = subGroupNames[subscription.id];
    if (name == null) {
      continue;
    }
    groupConfigs.add({
      'name': name,
      'type': 'select',
      'proxies': [
        for (final node in subInline[subscription.id]!) node.generatedName,
      ],
      if (subProviderKeys[subscription.id]!.isNotEmpty)
        'use': subProviderKeys[subscription.id],
      'empty-fallback': 'DIRECT',
    });
  }

  // Chain dialers, with loop-forming ones dropped.
  final membership = _membership(
    ownNodes: ownNodes,
    subInline: subInline,
    providerNodes: providerNodes,
    groupDefs: groupDefs,
    generatedGroupNames: generatedGroupNames,
    subGroupNames: subGroupNames,
    ispName: ispName,
    frontName: frontName,
    masterName: masterName,
    data: data,
  );
  final dialers = <String, String>{};
  final dialerByName = <String, String>{};
  final dialerRefs = <String, String>{};
  void considerDialer(_FoldNode node, String? frontRef) {
    if (frontRef == null || frontRef.isEmpty) {
      return;
    }
    dialerRefs[node.ref] = frontRef;
    final front = _resolveFront(
      frontRef,
      byRef: byRef,
      byOriginalName: byOriginalName,
      subGroupNames: subGroupNames,
      generatedGroupNames: generatedGroupNames,
    );
    if (front == null) {
      warnings.add(
        currentAppLocalizations.shadowWarnDialerTargetMissing(
          node.originalName,
        ),
      );
      return;
    }
    if (_reaches(front, node.generatedName, membership, dialerByName)) {
      warnings.add(
        currentAppLocalizations.shadowWarnDialerLoop(node.originalName),
      );
      return;
    }
    dialers[node.ref] = front;
    dialerByName[node.generatedName] = front;
    membership[ispName]?.add(node.generatedName);
  }

  for (final node in ownNodes) {
    considerDialer(node, data.ownDialers[node.ownId]);
  }
  for (final node in [...subInline.values.expand((n) => n), ...providerNodes]) {
    considerDialer(
      node,
      data.nodeDialerOf(node.subscriptionId!, node.originalName),
    );
  }
  // Dialers for provider nodes the Core has not reported yet wait for
  // the next fold; name them so the wait is visible in the log.
  for (final entry in data.nodeDialers.entries) {
    for (final dialer in entry.value.entries) {
      final ref = shadowNodeRef(entry.key, dialer.key);
      if (!byRef.containsKey(ref) &&
          (subProviderKeys[entry.key]?.isNotEmpty ?? false)) {
        warnings.add(
          currentAppLocalizations.shadowWarnDialerPendingSync(dialer.key),
        );
      }
    }
  }

  // Apply dialers: inline definitions take dialer-proxy directly,
  // provider nodes get a filtered clone.
  final ownRefs = {for (final node in ownNodes) node.ref};
  final proxies = <Map<String, dynamic>>[];
  for (final node in [...ownNodes, ...subInline.values.expand((n) => n)]) {
    final definition = {...node.definition!};
    definition['name'] = node.generatedName;
    if (ownRefs.contains(node.ref)) {
      // Shadowrocket defaults UDP relay on for own servers; mihomo
      // outbounds default it off, which silently kills QUIC.
      definition.putIfAbsent('udp', () => true);
    }
    final dialer = dialers[node.ref];
    if (dialer != null) {
      definition['dialer-proxy'] = dialer;
    } else {
      definition.remove('dialer-proxy');
    }
    proxies.add(definition);
  }
  var cloneIndex = 0;
  for (final node in providerNodes) {
    final dialer = dialers[node.ref];
    if (dialer == null) {
      continue;
    }
    final original = providers[node.providerKey]!;
    final clone = _cloneForDialer(original, node.originalName, dialer);
    final cloneKey = '${node.providerKey}-sr-${cloneIndex++}';
    providers[cloneKey] = clone;
    final subGroup = groupConfigs.firstWhere(
      (group) => group['name'] == subGroupNames[node.subscriptionId],
    );
    final use = (subGroup['use'] as List?)?.cast<String>() ?? <String>[];
    if (!use.contains(cloneKey)) {
      subGroup['use'] = [...use, cloneKey];
    }
    _excludeFromProvider(original, node.originalName);
    for (final group in groupConfigs) {
      final groupUse = (group['use'] as List?)?.cast<String>();
      if (groupUse != null &&
          groupUse.contains(node.providerKey) &&
          !groupUse.contains(cloneKey)) {
        group['use'] = [...groupUse, cloneKey];
      }
    }
  }

  // ISP / 前置 / 總開關.
  final landing = [
    for (final node in ownNodes) node.generatedName,
    for (final node in [...subInline.values.expand((n) => n), ...providerNodes])
      if (dialers.containsKey(node.ref)) node.generatedName,
  ];
  final frontMembers = [
    for (final group in data.groups)
      if (generatedGroupNames.containsKey(group.id)) group.name,
    ...subGroupNames.values,
  ];
  String? generatedIsp;
  String? generatedFront;
  String? generatedMaster;
  if (landing.isNotEmpty) {
    generatedIsp = ispName;
    groupConfigs.add({
      'name': ispName,
      'type': 'select',
      'proxies': landing,
      'empty-fallback': 'DIRECT',
    });
  }
  if (frontMembers.isNotEmpty) {
    generatedFront = frontName;
    groupConfigs.add({
      'name': frontName,
      'type': 'select',
      'proxies': frontMembers,
      'empty-fallback': 'DIRECT',
    });
  }
  if (generatedIsp != null || generatedFront != null) {
    generatedMaster = masterName;
    groupConfigs.add({
      'name': masterName,
      'type': 'select',
      'proxies': [?generatedIsp, ?generatedFront, 'DIRECT'],
    });
  }

  final foldedRules = _foldRules(
    data.rules,
    generatedGroupNames,
    generatedMaster,
    data.udp,
    warnings,
  );

  final detourTargets = <String>{
    'DIRECT',
    'GLOBAL',
    ?generatedMaster,
    ?generatedIsp,
    ?generatedFront,
    ...generatedGroupNames.values,
    ...subGroupNames.values,
  };
  // Structural mapping only: the container config passes through
  // verbatim; the fold owns proxies, providers, groups and rules.
  final config = <String, dynamic>{
    ...input.baseConfig,
    'proxies': proxies,
    'proxy-groups': groupConfigs,
    'rules': foldedRules.rules,
  };
  if (foldedRules.subRules.isNotEmpty) {
    config['sub-rules'] = foldedRules.subRules;
  } else {
    config.remove('sub-rules');
  }
  if (providers.isNotEmpty) {
    config['proxy-providers'] = providers;
  } else {
    config.remove('proxy-providers');
  }
  _remapDnsDetours(
    config,
    detourTargets: detourTargets,
    remapTarget: generatedMaster,
  );

  ShadowNodeInfo infoOf(_FoldNode node) => ShadowNodeInfo(
    ref: node.ref,
    generatedName: node.generatedName,
    originalName: node.originalName,
    type: node.type,
    subscriptionId: node.subscriptionId,
    ownId: node.ownId,
    providerKey: node.providerKey,
    definition: node.definition,
    dialerRef: dialerRefs[node.ref],
    dialerName: dialers[node.ref],
  );

  final catalog = ShadowCatalog(
    own: [for (final node in ownNodes) infoOf(node)],
    bySubscription: {
      for (final subscription in input.subscriptions)
        subscription.id: [
          for (final node in subInline[subscription.id]!) infoOf(node),
          for (final node in providerNodes)
            if (node.subscriptionId == subscription.id) infoOf(node),
        ],
    },
    byGeneratedName: {
      for (final node in allNodes) node.generatedName: infoOf(node),
    },
    masterName: generatedMaster,
    ispName: generatedIsp,
    frontName: generatedFront,
    subGroupNames: subGroupNames,
    groupNames: generatedGroupNames,
  );

  return ShadowFoldResult(config: config, catalog: catalog, warnings: warnings);
}

class _FoldNode {
  const _FoldNode({
    required this.ref,
    required this.generatedName,
    required this.originalName,
    required this.type,
    this.subscriptionId,
    this.ownId,
    this.providerKey,
    this.definition,
  });

  final String ref;
  final String generatedName;
  final String originalName;
  final String type;
  final int? subscriptionId;
  final int? ownId;
  final String? providerKey;
  final Map<String, dynamic>? definition;
}

class _FoldGroup {
  _FoldGroup({
    required this.group,
    required this.members,
    required this.groupMembers,
  });

  final ShadowGroup group;
  final List<String> members;
  final List<int> groupMembers;
}

Map<String, dynamic> _applyTriState(
  Map<String, dynamic> definition,
  SubscriptionSettings settings,
) {
  final next = {...definition};
  void apply(String key, ShadowTriState state) {
    final value = state.value;
    if (value != null) {
      next[key] = value;
    }
  }

  apply('udp', settings.udp);
  apply('skip-cert-verify', settings.skipCertVerify);
  apply('tfo', settings.tfo);
  return next;
}

Map<String, dynamic> _foldProvider(
  Map<String, dynamic> definition,
  String prefix,
  SubscriptionSettings settings,
  List<String> warnings,
) {
  final next = {...definition};
  final override = <String, dynamic>{
    ...?(definition['override'] as Map?)?.cast<String, dynamic>(),
  };
  final existingPrefix = override['additional-prefix']?.toString() ?? '';
  override['additional-prefix'] = '$prefix$existingPrefix';
  void applyOverride(String key, ShadowTriState state) {
    final value = state.value;
    if (value != null) {
      override[key] = value;
    }
  }

  applyOverride('udp', settings.udp);
  applyOverride('skip-cert-verify', settings.skipCertVerify);
  applyOverride('tfo', settings.tfo);
  next['override'] = override;

  final pattern = shadowFilterPattern(settings.filter);
  if (pattern != null) {
    final existing = next['filter']?.toString() ?? '';
    if (existing.isEmpty) {
      next['filter'] = pattern;
    } else if (existing.contains('`')) {
      warnings.add(
        currentAppLocalizations.shadowWarnSubscriptionFilterConflict,
      );
    } else {
      next['filter'] = '^(?=.*(?:$existing))(?=.*(?:$pattern))';
    }
  }

  if (next['type']?.toString() == 'http') {
    final header = <String, dynamic>{
      ...?(next['header'] as Map?)?.cast<String, dynamic>(),
    };
    if (settings.userAgent.isNotEmpty) {
      header['User-Agent'] = [settings.userAgent];
    }
    if (settings.password.isNotEmpty) {
      header['Authorization'] = [
        'Basic ${base64.encode(utf8.encode(':${settings.password}'))}',
      ];
    }
    if (header.isNotEmpty) {
      next['header'] = header;
    }
  }
  return next;
}

Map<String, dynamic> _cloneForDialer(
  Map<String, dynamic> original,
  String originalName,
  String dialer,
) {
  final clone = {...original};
  final exact = '^${RegExp.escape(originalName)}\$';
  final existing = clone['filter']?.toString() ?? '';
  clone['filter'] = existing.isEmpty || existing.contains('`')
      ? exact
      : '^(?=.*(?:$existing))(?=.*(?:$exact))';
  clone['dialer-proxy'] = dialer;
  return clone;
}

void _excludeFromProvider(Map<String, dynamic> provider, String originalName) {
  final exact = '^${RegExp.escape(originalName)}\$';
  final existing = provider['exclude-filter']?.toString() ?? '';
  provider['exclude-filter'] = existing.isEmpty ? exact : '$existing`$exact';
}

RegExp? _tryRegExp(String pattern) {
  try {
    return RegExp(pattern.trim());
  } on FormatException {
    return null;
  }
}

String? _resolveRef(
  String ref, {
  required Map<String, _FoldNode> byRef,
  required Map<String, _FoldNode> byOriginalName,
  required Map<int, String> subGroupNames,
}) {
  if (ref.startsWith('o:') || ref.startsWith('n:')) {
    return byRef[ref]?.generatedName;
  }
  if (ref.startsWith('x:')) {
    final name = Uri.decodeComponent(ref.substring(2));
    return byOriginalName[name]?.generatedName;
  }
  if (ref.startsWith('s:')) {
    return subGroupNames[int.tryParse(ref.substring(2))];
  }
  return null;
}

String? _resolveFront(
  String ref, {
  required Map<String, _FoldNode> byRef,
  required Map<String, _FoldNode> byOriginalName,
  required Map<int, String> subGroupNames,
  required Map<int, String> generatedGroupNames,
}) {
  if (ref.startsWith('g:')) {
    return generatedGroupNames[int.tryParse(ref.substring(2))];
  }
  return _resolveRef(
    ref,
    byRef: byRef,
    byOriginalName: byOriginalName,
    subGroupNames: subGroupNames,
  );
}

void _dropGroupCycles(Map<int, _FoldGroup> groupDefs, List<String> warnings) {
  final visiting = <int>{};
  final done = <int>{};
  void visit(int id) {
    if (done.contains(id)) {
      return;
    }
    if (!visiting.add(id)) {
      return;
    }
    final def = groupDefs[id];
    if (def != null) {
      def.groupMembers.removeWhere((memberId) {
        if (visiting.contains(memberId)) {
          warnings.add(
            currentAppLocalizations.shadowWarnGroupCycle(
              def.group.name,
              '${groupDefs[memberId]?.group.name}',
            ),
          );
          return true;
        }
        return false;
      });
      for (final memberId in [...def.groupMembers]) {
        visit(memberId);
      }
    }
    visiting.remove(id);
    done.add(id);
  }

  for (final id in groupDefs.keys) {
    visit(id);
  }
}

/// Generated name → generated names it can route to (group members).
Map<String, Set<String>> _membership({
  required List<_FoldNode> ownNodes,
  required Map<int, List<_FoldNode>> subInline,
  required List<_FoldNode> providerNodes,
  required Map<int, _FoldGroup> groupDefs,
  required Map<int, String> generatedGroupNames,
  required Map<int, String> subGroupNames,
  required String ispName,
  required String frontName,
  required String masterName,
  required ShadowData data,
}) {
  final membership = <String, Set<String>>{};
  for (final entry in subGroupNames.entries) {
    membership[entry.value] = {
      for (final node in subInline[entry.key]!) node.generatedName,
      for (final node in providerNodes)
        if (node.subscriptionId == entry.key) node.generatedName,
    };
  }
  for (final entry in groupDefs.entries) {
    final name = generatedGroupNames[entry.key];
    if (name == null) {
      continue;
    }
    membership[name] = {
      ...entry.value.members,
      for (final memberId in entry.value.groupMembers)
        ?generatedGroupNames[memberId],
      if (entry.value.group.filter.trim().isNotEmpty)
        for (final node in providerNodes)
          if (shadowGroupFilterMatches(
            entry.value.group.filter,
            node.originalName,
          ))
            node.generatedName,
    };
  }
  membership[ispName] = {for (final node in ownNodes) node.generatedName};
  membership[frontName] = {
    ...generatedGroupNames.values,
    ...subGroupNames.values,
  };
  membership[masterName] = {ispName, frontName, 'DIRECT'};
  return membership;
}

bool _reaches(
  String from,
  String target,
  Map<String, Set<String>> membership,
  Map<String, String> dialerByName,
) {
  final seen = <String>{};
  final queue = [from];
  while (queue.isNotEmpty) {
    final current = queue.removeLast();
    if (current == target) {
      return true;
    }
    if (!seen.add(current)) {
      continue;
    }
    queue.addAll(membership[current] ?? const {});
    final dialer = dialerByName[current];
    if (dialer != null) {
      queue.add(dialer);
    }
  }
  return false;
}

const _udpSubRuleName = '__sr_udp';

({List<String> rules, Map<String, List<String>> subRules}) _foldRules(
  List<ShadowRule> rules,
  Map<int, String> generatedGroupNames,
  String? masterName,
  ShadowUdpSettings udp,
  List<String> warnings,
) {
  final userRules = <String>[];
  for (final rule in rules) {
    final type = rule.type.trim().toUpperCase();
    if (!_knownRuleTypes.contains(type)) {
      warnings.add(
        currentAppLocalizations.shadowWarnRuleTypeUnsupported(rule.type),
      );
      continue;
    }
    final String? target;
    if (rule.target == shadowMasterTarget) {
      target = masterName ?? 'DIRECT';
    } else if (rule.target.startsWith('g:')) {
      target = generatedGroupNames[int.tryParse(rule.target.substring(2))];
    } else if (shadowBuiltinTargets.contains(rule.target)) {
      target = rule.target;
    } else {
      target = null;
    }
    if (target == null) {
      warnings.add(
        currentAppLocalizations.shadowWarnRuleTargetMissing(type, rule.value),
      );
      continue;
    }
    if (type == 'MATCH') {
      userRules.add('MATCH,$target');
      continue;
    }
    if (rule.value.trim().isEmpty) {
      warnings.add(currentAppLocalizations.shadowWarnRuleValueMissing(type));
      continue;
    }
    userRules.add(
      '$type,${rule.value.trim()},$target${rule.noResolve ? ',no-resolve' : ''}',
    );
  }
  final master = masterName ?? 'DIRECT';
  // Domain-category shortcuts mirror the template rule structure:
  // GEOIP matching forces a real resolution (5s timeout budget)
  // before dialing, so categorized domains match by name first.
  final tail = [
    'GEOSITE,cn,DIRECT',
    'GEOSITE,geolocation-!cn,$master',
    'GEOIP,CN,DIRECT',
    'MATCH,$master',
  ];
  final folded = <String>[];
  final subRules = <String, List<String>>{};
  // STUN rejection leads: a STUN request that went direct would
  // still reveal the real address, so it outranks every UDP gate.
  if (udp.blockStun) {
    folded.addAll(const [
      'DST-PORT,3478,REJECT',
      'DST-PORT,5349,REJECT',
      'DOMAIN-KEYWORD,stun,REJECT',
    ]);
  }
  if (!udp.forward) {
    folded.add('NETWORK,UDP,DIRECT');
  } else if (udp.allowedPorts.trim().isNotEmpty) {
    final ranges = shadowUdpPortRanges(udp.allowedPorts);
    if (ranges == null) {
      warnings.add(
        currentAppLocalizations.shadowWarnUdpPortsInvalid(
          udp.allowedPorts.trim(),
        ),
      );
    } else if (ranges.isEmpty) {
      folded.add('NETWORK,UDP,DIRECT');
    } else {
      // Allowed ports run the full chain (user rules included) in a
      // sub-rule; every other UDP packet goes direct.
      folded.add(
        'SUB-RULE,(AND,((NETWORK,UDP),(DST-PORT,${ranges.join('/')}))),'
        '$_udpSubRuleName',
      );
      folded.add('NETWORK,UDP,DIRECT');
      subRules[_udpSubRuleName] = [...userRules, ...tail];
    }
  }
  folded.addAll(userRules);
  folded.addAll(tail);
  return (rules: folded, subRules: subRules);
}
