import 'dart:convert';

import 'app_localizations.dart';

/// A tri-state subscription option: unset keeps the subscription's own
/// value, on/off force it.
enum ShadowTriState {
  unset,
  on,
  off;

  bool? get value => switch (this) {
    ShadowTriState.unset => null,
    ShadowTriState.on => true,
    ShadowTriState.off => false,
  };

  static ShadowTriState fromName(String? name) => switch (name) {
    'on' => ShadowTriState.on,
    'off' => ShadowTriState.off,
    _ => ShadowTriState.unset,
  };
}

/// Per-subscription options from the Shadowrocket-style edit page.
class SubscriptionSettings {
  const SubscriptionSettings({
    this.udp = ShadowTriState.unset,
    this.skipCertVerify = ShadowTriState.unset,
    this.tfo = ShadowTriState.unset,
    this.maxNodes,
    this.userAgent = '',
    this.password = '',
    this.filter = '',
  });

  final ShadowTriState udp;
  final ShadowTriState skipCertVerify;
  final ShadowTriState tfo;

  /// Cap on kept nodes; null keeps every node.
  final int? maxNodes;
  final String userAgent;
  final String password;

  /// Node-name filter: keywords or a regular expression.
  final String filter;

  bool get isEmpty =>
      udp == ShadowTriState.unset &&
      skipCertVerify == ShadowTriState.unset &&
      tfo == ShadowTriState.unset &&
      maxNodes == null &&
      userAgent.isEmpty &&
      password.isEmpty &&
      filter.isEmpty;

  SubscriptionSettings copyWith({
    ShadowTriState? udp,
    ShadowTriState? skipCertVerify,
    ShadowTriState? tfo,
    int? maxNodes,
    bool clearMaxNodes = false,
    String? userAgent,
    String? password,
    String? filter,
  }) {
    return SubscriptionSettings(
      udp: udp ?? this.udp,
      skipCertVerify: skipCertVerify ?? this.skipCertVerify,
      tfo: tfo ?? this.tfo,
      maxNodes: clearMaxNodes ? null : maxNodes ?? this.maxNodes,
      userAgent: userAgent ?? this.userAgent,
      password: password ?? this.password,
      filter: filter ?? this.filter,
    );
  }

  Map<String, dynamic> toJson() => {
    'udp': udp.name,
    'skipCertVerify': skipCertVerify.name,
    'tfo': tfo.name,
    if (maxNodes != null) 'maxNodes': maxNodes,
    if (userAgent.isNotEmpty) 'userAgent': userAgent,
    if (password.isNotEmpty) 'password': password,
    if (filter.isNotEmpty) 'filter': filter,
  };

  factory SubscriptionSettings.fromJson(Map<String, dynamic> json) {
    return SubscriptionSettings(
      udp: ShadowTriState.fromName(json['udp'] as String?),
      skipCertVerify: ShadowTriState.fromName(
        json['skipCertVerify'] as String?,
      ),
      tfo: ShadowTriState.fromName(json['tfo'] as String?),
      maxNodes: (json['maxNodes'] as num?)?.toInt(),
      userAgent: json['userAgent'] as String? ?? '',
      password: json['password'] as String? ?? '',
      filter: json['filter'] as String? ?? '',
    );
  }

  @override
  bool operator ==(Object other) =>
      other is SubscriptionSettings &&
      other.udp == udp &&
      other.skipCertVerify == skipCertVerify &&
      other.tfo == tfo &&
      other.maxNodes == maxNodes &&
      other.userAgent == userAgent &&
      other.password == password &&
      other.filter == filter;

  @override
  int get hashCode => Object.hash(
    udp,
    skipCertVerify,
    tfo,
    maxNodes,
    userAgent,
    password,
    filter,
  );
}

enum ShadowGroupType {
  select,
  urlTest,
  fallback;

  String get mihomoType => switch (this) {
    ShadowGroupType.select => 'select',
    ShadowGroupType.urlTest => 'url-test',
    ShadowGroupType.fallback => 'fallback',
  };

  String get label => switch (this) {
    ShadowGroupType.select => currentAppLocalizations.shadowGroupSelect,
    ShadowGroupType.urlTest => currentAppLocalizations.shadowGroupUrlTest,
    ShadowGroupType.fallback => currentAppLocalizations.shadowGroupFallback,
  };

  static ShadowGroupType fromName(String? name) => switch (name) {
    'urlTest' => ShadowGroupType.urlTest,
    'fallback' => ShadowGroupType.fallback,
    _ => ShadowGroupType.select,
  };
}

/// A user-defined proxy group. Members are node references (see the
/// `shadow*Ref` helpers) resolved by the fold, so a subscription update
/// or rename cannot strand them.
class ShadowGroup {
  const ShadowGroup({
    required this.id,
    required this.name,
    this.type = ShadowGroupType.select,
    this.memberRefs = const [],
    this.filter = '',
    this.testUrl = '',
    this.interval = 300,
  });

  final int id;
  final String name;
  final ShadowGroupType type;
  final List<String> memberRefs;

  /// Regular expression over original node names; matching nodes join
  /// the group alongside the checked members.
  final String filter;
  final String testUrl;
  final int interval;

  ShadowGroup copyWith({
    String? name,
    ShadowGroupType? type,
    List<String>? memberRefs,
    String? filter,
    String? testUrl,
    int? interval,
  }) {
    return ShadowGroup(
      id: id,
      name: name ?? this.name,
      type: type ?? this.type,
      memberRefs: memberRefs ?? this.memberRefs,
      filter: filter ?? this.filter,
      testUrl: testUrl ?? this.testUrl,
      interval: interval ?? this.interval,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'type': type.name,
    'memberRefs': memberRefs,
    if (filter.isNotEmpty) 'filter': filter,
    if (testUrl.isNotEmpty) 'testUrl': testUrl,
    'interval': interval,
  };

  factory ShadowGroup.fromJson(Map<String, dynamic> json) {
    return ShadowGroup(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String? ?? '',
      type: ShadowGroupType.fromName(json['type'] as String?),
      memberRefs: [
        for (final ref in json['memberRefs'] as List? ?? const [])
          ref.toString(),
      ],
      filter: json['filter'] as String? ?? '',
      testUrl: json['testUrl'] as String? ?? '',
      interval: (json['interval'] as num?)?.toInt() ?? 300,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is ShadowGroup &&
      other.id == id &&
      other.name == name &&
      other.type == type &&
      other.filter == filter &&
      other.testUrl == testUrl &&
      other.interval == interval &&
      _listEquals(other.memberRefs, memberRefs);

  @override
  int get hashCode =>
      Object.hash(id, name, type, filter, testUrl, interval, memberRefs.length);
}

/// Rule targets that need no group to exist.
const shadowBuiltinTargets = {
  'DIRECT',
  'REJECT',
  'REJECT-DROP',
  'COMPATIBLE',
  'PASS',
  'PASS-RULE',
};

/// The rule target standing for the 總開關 master group.
const shadowMasterTarget = 'master';

class ShadowRule {
  const ShadowRule({
    required this.id,
    required this.type,
    this.value = '',
    this.target = shadowMasterTarget,
    this.noResolve = false,
  });

  final int id;
  final String type;
  final String value;

  /// A `g:<id>` group reference, [shadowMasterTarget], or a builtin.
  final String target;
  final bool noResolve;

  ShadowRule copyWith({
    String? type,
    String? value,
    String? target,
    bool? noResolve,
  }) {
    return ShadowRule(
      id: id,
      type: type ?? this.type,
      value: value ?? this.value,
      target: target ?? this.target,
      noResolve: noResolve ?? this.noResolve,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'type': type,
    'value': value,
    'target': target,
    if (noResolve) 'noResolve': true,
  };

  factory ShadowRule.fromJson(Map<String, dynamic> json) {
    return ShadowRule(
      id: (json['id'] as num).toInt(),
      type: json['type'] as String? ?? '',
      value: json['value'] as String? ?? '',
      target: json['target'] as String? ?? shadowMasterTarget,
      noResolve: json['noResolve'] == true,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is ShadowRule &&
      other.id == id &&
      other.type == type &&
      other.value == value &&
      other.target == target &&
      other.noResolve == noResolve;

  @override
  int get hashCode => Object.hash(id, type, value, target, noResolve);
}

String shadowOwnRef(int proxyId) => 'o:$proxyId';

String shadowNodeRef(int profileId, String originalName) =>
    'n:$profileId:${Uri.encodeComponent(originalName)}';

String shadowSubscriptionRef(int profileId) => 's:$profileId';

String shadowGroupRef(int groupId) => 'g:$groupId';

String shadowNameRef(String originalName) =>
    'x:${Uri.encodeComponent(originalName)}';

/// Everything the Shadowrocket layer persists: user groups and rules,
/// subscription options, chain (dialer) choices and group selections.
/// Parses the UDP page's allowed-ports text into DST-PORT ranges,
/// or null when invalid. `0` alone parses to the empty list.
List<String>? shadowUdpPortRanges(String raw) {
  final text = raw.trim();
  if (text.isEmpty) {
    return null;
  }
  if (text == '0') {
    return const [];
  }
  final tokens = text
      .split(RegExp(r'[\s,/]+'))
      .where((token) => token.isNotEmpty)
      .toList();
  if (tokens.isEmpty || tokens.length > 28) {
    return null;
  }
  final ranges = <String>[];
  for (final token in tokens) {
    final match = RegExp(r'^(\d{1,5})(?:-(\d{1,5}))?$').firstMatch(token);
    if (match == null) {
      return null;
    }
    final start = int.parse(match.group(1)!);
    final end = match.group(2) == null ? start : int.parse(match.group(2)!);
    if (start < 1 || end > 65535 || end < start) {
      return null;
    }
    ranges.add(start == end ? '$start' : '$start-$end');
  }
  return ranges;
}

bool shadowUdpPortsValid(String raw) =>
    raw.trim().isEmpty || shadowUdpPortRanges(raw) != null;

/// UDP page options, mapped to generated rules by the fold.
class ShadowUdpSettings {
  const ShadowUdpSettings({
    this.forward = true,
    this.blockStun = false,
    this.allowedPorts = '',
  });

  /// On: UDP follows the config rules. Off: all UDP goes direct.
  final bool forward;

  final bool blockStun;

  /// Ports allowed to follow the rules; empty allows all, `0` none.
  final String allowedPorts;

  bool get isDefault => forward && !blockStun && allowedPorts.trim().isEmpty;

  ShadowUdpSettings copyWith({
    bool? forward,
    bool? blockStun,
    String? allowedPorts,
  }) {
    return ShadowUdpSettings(
      forward: forward ?? this.forward,
      blockStun: blockStun ?? this.blockStun,
      allowedPorts: allowedPorts ?? this.allowedPorts,
    );
  }

  Map<String, dynamic> toJson() => {
    if (!forward) 'forward': false,
    if (blockStun) 'blockStun': true,
    if (allowedPorts.trim().isNotEmpty) 'allowedPorts': allowedPorts.trim(),
  };

  factory ShadowUdpSettings.fromJson(Map<String, dynamic> json) {
    return ShadowUdpSettings(
      forward: json['forward'] != false,
      blockStun: json['blockStun'] == true,
      allowedPorts: json['allowedPorts'] as String? ?? '',
    );
  }

  @override
  bool operator ==(Object other) =>
      other is ShadowUdpSettings &&
      other.forward == forward &&
      other.blockStun == blockStun &&
      other.allowedPorts == allowedPorts;

  @override
  int get hashCode => Object.hash(forward, blockStun, allowedPorts);
}

class ShadowData {
  const ShadowData({
    this.groups = const [],
    this.rules = const [],
    this.settings = const {},
    this.ownDialers = const {},
    this.nodeDialers = const {},
    this.selections = const {},
    this.currentNodeRef,
    this.directOverride = false,
    this.sortByDelay = false,
    this.udp = const ShadowUdpSettings(),
    this.nextId = 1,
  });

  final List<ShadowGroup> groups;
  final List<ShadowRule> rules;
  final Map<int, SubscriptionSettings> settings;

  /// Own proxy id → front reference.
  final Map<int, String> ownDialers;

  /// Subscription profile id → original node name → front reference.
  final Map<int, Map<String, String>> nodeDialers;

  /// Generated group name → selected generated name. User groups only:
  /// the structural groups (ISP / 前置 / 總開關 / subscription groups)
  /// derive their selections from [currentNodeRef] instead.
  final Map<String, String> selections;

  /// The home list's single selected node, as a stable reference
  /// (`o:<id>` or `n:<profileId>:<name>`). Null before the first pick
  /// or after the node was deleted.
  final String? currentNodeRef;

  /// Retired master-switch DIRECT override, kept only so old stored
  /// data still decodes. Loading clears it; nothing sets it again.
  final bool directOverride;

  /// Home sections order nodes by measured delay when on.
  final bool sortByDelay;
  final ShadowUdpSettings udp;
  final int nextId;

  ShadowGroup? groupById(int id) {
    for (final group in groups) {
      if (group.id == id) {
        return group;
      }
    }
    return null;
  }

  String? nodeDialerOf(int profileId, String originalName) =>
      nodeDialers[profileId]?[originalName];

  ShadowData copyWith({
    List<ShadowGroup>? groups,
    List<ShadowRule>? rules,
    Map<int, SubscriptionSettings>? settings,
    Map<int, String>? ownDialers,
    Map<int, Map<String, String>>? nodeDialers,
    Map<String, String>? selections,
    String? currentNodeRef,
    bool clearCurrentNodeRef = false,
    bool? directOverride,
    bool? sortByDelay,
    ShadowUdpSettings? udp,
    int? nextId,
  }) {
    return ShadowData(
      groups: groups ?? this.groups,
      rules: rules ?? this.rules,
      settings: settings ?? this.settings,
      ownDialers: ownDialers ?? this.ownDialers,
      nodeDialers: nodeDialers ?? this.nodeDialers,
      selections: selections ?? this.selections,
      currentNodeRef: clearCurrentNodeRef
          ? null
          : currentNodeRef ?? this.currentNodeRef,
      directOverride: directOverride ?? this.directOverride,
      sortByDelay: sortByDelay ?? this.sortByDelay,
      udp: udp ?? this.udp,
      nextId: nextId ?? this.nextId,
    );
  }

  String encode() => json.encode({
    'groups': [for (final group in groups) group.toJson()],
    'rules': [for (final rule in rules) rule.toJson()],
    'settings': {
      for (final entry in settings.entries)
        '${entry.key}': entry.value.toJson(),
    },
    'ownDialers': {
      for (final entry in ownDialers.entries) '${entry.key}': entry.value,
    },
    'nodeDialers': {
      for (final entry in nodeDialers.entries) '${entry.key}': entry.value,
    },
    'selections': selections,
    if (currentNodeRef != null) 'currentNodeRef': currentNodeRef,
    if (directOverride) 'directOverride': true,
    if (sortByDelay) 'sortByDelay': true,
    if (!udp.isDefault) 'udp': udp.toJson(),
    'nextId': nextId,
  });

  static ShadowData decode(String? raw) {
    if (raw == null || raw.isEmpty) {
      return const ShadowData();
    }
    try {
      final json = jsonDecode(raw) as Map<String, dynamic>;
      return ShadowData(
        groups: [
          for (final group in json['groups'] as List? ?? const [])
            ShadowGroup.fromJson((group as Map).cast<String, dynamic>()),
        ],
        rules: [
          for (final rule in json['rules'] as List? ?? const [])
            ShadowRule.fromJson((rule as Map).cast<String, dynamic>()),
        ],
        settings: {
          for (final entry in (json['settings'] as Map? ?? const {}).entries)
            int.parse(entry.key.toString()): SubscriptionSettings.fromJson(
              (entry.value as Map).cast<String, dynamic>(),
            ),
        },
        ownDialers: {
          for (final entry in (json['ownDialers'] as Map? ?? const {}).entries)
            int.parse(entry.key.toString()): entry.value.toString(),
        },
        nodeDialers: {
          for (final entry in (json['nodeDialers'] as Map? ?? const {}).entries)
            int.parse(entry.key.toString()): {
              for (final dialer in (entry.value as Map).entries)
                dialer.key.toString(): dialer.value.toString(),
            },
        },
        selections: {
          for (final entry in (json['selections'] as Map? ?? const {}).entries)
            entry.key.toString(): entry.value.toString(),
        },
        currentNodeRef: json['currentNodeRef'] as String?,
        directOverride: json['directOverride'] == true,
        sortByDelay: json['sortByDelay'] == true,
        udp: json['udp'] is Map
            ? ShadowUdpSettings.fromJson(
                (json['udp'] as Map).cast<String, dynamic>(),
              )
            : const ShadowUdpSettings(),
        nextId: (json['nextId'] as num?)?.toInt() ?? 1,
      );
    } catch (_) {
      return const ShadowData();
    }
  }

  @override
  bool operator ==(Object other) =>
      other is ShadowData &&
      other.nextId == nextId &&
      other.currentNodeRef == currentNodeRef &&
      other.directOverride == directOverride &&
      other.sortByDelay == sortByDelay &&
      other.udp == udp &&
      _listEquals(other.groups, groups) &&
      _listEquals(other.rules, rules) &&
      _mapEquals(other.settings, settings) &&
      _mapEquals(other.ownDialers, ownDialers) &&
      _mapEquals(other.selections, selections) &&
      other.nodeDialers.length == nodeDialers.length &&
      nodeDialers.entries.every(
        (entry) =>
            _mapEquals(other.nodeDialers[entry.key] ?? const {}, entry.value),
      );

  @override
  int get hashCode => Object.hash(
    nextId,
    currentNodeRef,
    directOverride,
    sortByDelay,
    udp,
    groups.length,
    rules.length,
    settings.length,
    ownDialers.length,
    nodeDialers.length,
    selections.length,
  );
}

bool _listEquals<T>(List<T> a, List<T> b) {
  if (a.length != b.length) {
    return false;
  }
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) {
      return false;
    }
  }
  return true;
}

bool _mapEquals<K, V>(Map<K, V> a, Map<K, V> b) {
  if (a.length != b.length) {
    return false;
  }
  for (final entry in a.entries) {
    if (b[entry.key] != entry.value) {
      return false;
    }
  }
  return true;
}
