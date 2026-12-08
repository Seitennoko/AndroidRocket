import 'dart:typed_data';

import 'geo_data.dart';

/// A rule-test verdict. [matched] is the rule that decided, or null
/// when nothing matched. [undecided] lists rules ahead of the match
/// (or all rules, when nothing matched) whose outcome this tester
/// cannot settle locally — the Core could still take one of them,
/// so a match behind them is provisional.
class ShadowRuleVerdict {
  const ShadowRuleVerdict({
    required this.matched,
    required this.undecided,
    required this.resolvedIps,
  });

  final ShadowRuleHit? matched;
  final List<String> undecided;
  final List<String> resolvedIps;

  bool get provisional => undecided.isNotEmpty;
}

class ShadowRuleHit {
  const ShadowRuleHit({
    required this.rule,
    required this.target,
    required this.subRule,
  });

  final String rule;
  final String target;

  /// The sub-rule set the match came from, when it did.
  final String? subRule;
}

class ShadowRuleQuery {
  const ShadowRuleQuery({
    required this.host,
    this.dstPort,
    this.network = 'tcp',
    this.resolvedIps = const [],
  });

  /// A domain or an IP literal, as typed.
  final String host;
  final int? dstPort;

  /// `tcp` or `udp`.
  final String network;

  /// Addresses [host] resolved to, when it is a domain. IP rules
  /// without `no-resolve` are judged against these, as the Core
  /// resolves before matching them.
  final List<Uint8List> resolvedIps;

  Uint8List? get literalIp => parseIpLiteral(host);

  bool get isIp => literalIp != null;
}

Uint8List? parseIpLiteral(String text) {
  final value = text.trim();
  if (!value.contains(':')) {
    final v4 = value.split('.');
    if (v4.length != 4) {
      return null;
    }
    final bytes = <int>[];
    for (final part in v4) {
      final parsed = int.tryParse(part);
      if (parsed == null || parsed < 0 || parsed > 255) {
        return null;
      }
      bytes.add(parsed);
    }
    return Uint8List.fromList(bytes);
  }
  final halves = value.split('::');
  if (halves.length > 2) {
    return null;
  }
  List<int>? groupsOf(String side) {
    if (side.isEmpty) {
      return const [];
    }
    final groups = <int>[];
    for (final part in side.split(':')) {
      if (part.contains('.')) {
        final tail = parseIpLiteral(part);
        if (tail == null || tail.length != 4) {
          return null;
        }
        groups
          ..add((tail[0] << 8) | tail[1])
          ..add((tail[2] << 8) | tail[3]);
        continue;
      }
      final parsed = int.tryParse(part, radix: 16);
      if (parsed == null || parsed < 0 || parsed > 0xFFFF) {
        return null;
      }
      groups.add(parsed);
    }
    return groups;
  }

  final head = groupsOf(halves.first);
  final tail = halves.length == 2 ? groupsOf(halves.last) : const <int>[];
  if (head == null || tail == null) {
    return null;
  }
  final missing = 8 - head.length - tail.length;
  if (halves.length == 1 ? missing != 0 : missing < 1) {
    return null;
  }
  final groups = [...head, ...List.filled(missing, 0), ...tail];
  final bytes = Uint8List(16);
  for (var i = 0; i < 8; i++) {
    bytes[i * 2] = groups[i] >> 8;
    bytes[i * 2 + 1] = groups[i] & 0xFF;
  }
  return bytes;
}

String formatIp(Uint8List ip) {
  if (ip.length == 4) {
    return ip.join('.');
  }
  final groups = [
    for (var i = 0; i < 8; i++) ((ip[i * 2] << 8) | ip[i * 2 + 1]),
  ];
  return groups.map((group) => group.toRadixString(16)).join(':');
}

/// Splits a rule on top-level commas; commas inside parentheses
/// belong to logic payloads.
List<String> splitRule(String rule) {
  final parts = <String>[];
  var depth = 0;
  var start = 0;
  for (var i = 0; i < rule.length; i++) {
    switch (rule[i]) {
      case '(':
        depth++;
      case ')':
        depth--;
      case ',':
        if (depth == 0) {
          parts.add(rule.substring(start, i).trim());
          start = i + 1;
        }
    }
  }
  parts.add(rule.substring(start).trim());
  return parts;
}

/// Strips parentheses that wrap the whole string, repeatedly.
String _unwrapParens(String text) {
  var value = text.trim();
  while (value.startsWith('(') && value.endsWith(')')) {
    var depth = 0;
    var wraps = true;
    for (var i = 0; i < value.length; i++) {
      if (value[i] == '(') {
        depth++;
      } else if (value[i] == ')') {
        depth--;
        if (depth == 0 && i != value.length - 1) {
          wraps = false;
          break;
        }
      }
    }
    if (!wraps) {
      break;
    }
    value = value.substring(1, value.length - 1).trim();
  }
  return value;
}

enum _Outcome { match, miss, undecided }

class _Matcher {
  _Matcher(this.query, this.geo, this.subRules);

  final ShadowRuleQuery query;
  final GeoData? geo;
  final Map<String, List<String>> subRules;

  String get _host => query.host.trim().toLowerCase();

  List<Uint8List> get _dstIps {
    final literal = query.literalIp;
    return literal != null ? [literal] : query.resolvedIps;
  }

  bool _cidrMatches(String payload, Uint8List ip) {
    final slash = payload.lastIndexOf('/');
    if (slash < 0) {
      return false;
    }
    final network = parseIpLiteral(payload.substring(0, slash));
    final prefix = int.tryParse(payload.substring(slash + 1));
    if (network == null || prefix == null) {
      return false;
    }
    return GeoCidr(network, prefix).contains(ip);
  }

  bool _ipSuffixMatches(String payload, Uint8List ip) {
    final suffix = parseIpLiteral(payload);
    if (suffix == null) {
      return false;
    }
    final normalized = ip.length == 16 && suffix.length == 4
        ? Uint8List.fromList(ip.sublist(12))
        : ip;
    if (normalized.length != suffix.length) {
      return false;
    }
    for (var i = 0; i < suffix.length; i++) {
      if (normalized[i] != suffix[i]) {
        return false;
      }
    }
    return true;
  }

  bool _portMatches(String payload, int? port) {
    if (port == null) {
      return false;
    }
    for (final token in payload.split('/')) {
      final range = token.split('-');
      final start = int.tryParse(range.first.trim());
      final end = range.length > 1 ? int.tryParse(range[1].trim()) : start;
      if (start != null && end != null && port >= start && port <= end) {
        return true;
      }
    }
    return false;
  }

  _Outcome _ipRule(
    String payload,
    bool noResolve,
    bool Function(Uint8List) test,
  ) {
    if (query.isIp) {
      return test(query.literalIp!) ? _Outcome.match : _Outcome.miss;
    }
    if (noResolve) {
      // Without resolution the Core holds no destination IP for a
      // domain connection (fake-ip aside), so the rule cannot hit.
      return _Outcome.miss;
    }
    if (_dstIps.isEmpty) {
      return _Outcome.undecided;
    }
    return _dstIps.any(test) ? _Outcome.match : _Outcome.miss;
  }

  _Outcome _logic(String type, String payload) {
    final outcomes = <_Outcome>[];
    for (final part in splitRule(_unwrapParens(payload))) {
      outcomes.add(
        _evaluate(splitRule(_unwrapParens(part)), nested: true).outcome,
      );
    }
    return switch (type) {
      'AND' =>
        outcomes.contains(_Outcome.miss)
            ? _Outcome.miss
            : outcomes.contains(_Outcome.undecided)
            ? _Outcome.undecided
            : _Outcome.match,
      'OR' =>
        outcomes.contains(_Outcome.match)
            ? _Outcome.match
            : outcomes.contains(_Outcome.undecided)
            ? _Outcome.undecided
            : _Outcome.miss,
      'NOT' => switch (outcomes.firstOrNull) {
        _Outcome.match => _Outcome.miss,
        _Outcome.miss => _Outcome.match,
        _ => _Outcome.undecided,
      },
      _ => _Outcome.undecided,
    };
  }

  ({_Outcome outcome, String? subRule}) _evaluate(
    List<String> parts, {
    bool nested = false,
  }) {
    if (parts.isEmpty) {
      return (outcome: _Outcome.undecided, subRule: null);
    }
    final type = parts.first.toUpperCase();
    final payload = parts.length > 1 ? parts[1] : '';
    final noResolve = parts.any((part) => part.toLowerCase() == 'no-resolve');
    final outcome = switch (type) {
      'MATCH' => _Outcome.match,
      'DOMAIN' =>
        _host == payload.toLowerCase() ? _Outcome.match : _Outcome.miss,
      'DOMAIN-SUFFIX' =>
        _host == payload.toLowerCase() ||
                _host.endsWith('.${payload.toLowerCase()}')
            ? _Outcome.match
            : _Outcome.miss,
      'DOMAIN-KEYWORD' =>
        _host.contains(payload.toLowerCase()) ? _Outcome.match : _Outcome.miss,
      'DOMAIN-REGEX' => _regex(payload, _host),
      'DOMAIN-WILDCARD' => _wildcard(payload, _host),
      'GEOSITE' => switch (geo?.geositeMatch(payload, _host)) {
        true => _Outcome.match,
        false => _Outcome.miss,
        null => _Outcome.undecided,
      },
      'GEOIP' => _ipRule(
        payload,
        noResolve,
        (ip) => geo?.geoipMatch(payload, ip) ?? false,
      ),
      'IP-CIDR' || 'IP-CIDR6' => _ipRule(
        payload,
        noResolve,
        (ip) => _cidrMatches(payload, ip),
      ),
      'IP-SUFFIX' => _ipRule(
        payload,
        noResolve,
        (ip) => _ipSuffixMatches(payload, ip),
      ),
      'DST-PORT' =>
        query.dstPort == null
            ? _Outcome.undecided
            : _portMatches(payload, query.dstPort)
            ? _Outcome.match
            : _Outcome.miss,
      'NETWORK' =>
        query.network == payload.toLowerCase() ? _Outcome.match : _Outcome.miss,
      'AND' || 'OR' || 'NOT' => _logic(type, payload),
      _ => _Outcome.undecided,
    };
    if (type == 'GEOIP' && geo == null) {
      return (outcome: _Outcome.undecided, subRule: null);
    }
    if (type == 'SUB-RULE' && !nested) {
      return (outcome: outcome, subRule: null);
    }
    return (outcome: outcome, subRule: null);
  }

  _Outcome _regex(String pattern, String host) {
    try {
      return RegExp(pattern).hasMatch(host) ? _Outcome.match : _Outcome.miss;
    } on FormatException {
      return _Outcome.undecided;
    }
  }

  _Outcome _wildcard(String pattern, String host) {
    final escaped = RegExp.escape(
      pattern.toLowerCase(),
    ).replaceAll(r'\*', '.*');
    return RegExp('^$escaped\$').hasMatch(host)
        ? _Outcome.match
        : _Outcome.miss;
  }

  ShadowRuleVerdict run(List<String> rules) {
    final undecided = <String>[];
    for (final rule in rules) {
      final parts = splitRule(rule);
      if (parts.isEmpty) {
        continue;
      }
      final type = parts.first.toUpperCase();
      if (type == 'SUB-RULE' && parts.length >= 3) {
        final gate = _evaluate(splitRule(_unwrapParens(parts[1]))).outcome;
        if (gate == _Outcome.miss) {
          continue;
        }
        if (gate == _Outcome.undecided) {
          undecided.add(rule);
          continue;
        }
        final name = parts[2];
        final inner = subRules[name];
        if (inner == null) {
          undecided.add(rule);
          continue;
        }
        final verdict = _Matcher(query, geo, subRules).run(inner);
        if (verdict.matched != null) {
          return ShadowRuleVerdict(
            matched: ShadowRuleHit(
              rule: verdict.matched!.rule,
              target: verdict.matched!.target,
              subRule: name,
            ),
            undecided: [...undecided, ...verdict.undecided],
            resolvedIps: verdict.resolvedIps,
          );
        }
        undecided.addAll(verdict.undecided);
        continue;
      }
      final evaluated = _evaluate(parts);
      switch (evaluated.outcome) {
        case _Outcome.match:
          final target = type == 'MATCH'
              ? (parts.length > 1 ? parts[1] : '')
              : (parts.length > 2 ? parts[2] : '');
          return ShadowRuleVerdict(
            matched: ShadowRuleHit(rule: rule, target: target, subRule: null),
            undecided: undecided,
            resolvedIps: [for (final ip in _dstIps) formatIp(ip)],
          );
        case _Outcome.undecided:
          undecided.add(rule);
        case _Outcome.miss:
          break;
      }
    }
    return ShadowRuleVerdict(
      matched: null,
      undecided: undecided,
      resolvedIps: [for (final ip in _dstIps) formatIp(ip)],
    );
  }
}

/// Judges [query] against generated [rules] (and [subRules]) with
/// the Core's first-match semantics. Rules the tester cannot settle
/// (process rules, rule sets, geo rules without loaded data, IP
/// rules behind an unresolvable domain) are reported, never
/// guessed.
ShadowRuleVerdict shadowMatchRule({
  required ShadowRuleQuery query,
  required List<String> rules,
  Map<String, List<String>> subRules = const {},
  GeoData? geo,
}) {
  return _Matcher(query, geo, subRules).run(rules);
}

/// Geo categories and countries a rule list can ask about, for
/// loading just those slices of the geo files.
({Set<String> categories, Set<String> countries}) shadowGeoNeeds(
  List<String> rules,
  Map<String, List<String>> subRules,
) {
  final categories = <String>{};
  final countries = <String>{};
  void scan(String rule) {
    final parts = splitRule(_unwrapParens(rule));
    if (parts.length < 2) {
      return;
    }
    switch (parts.first.toUpperCase()) {
      case 'GEOSITE':
        var payload = parts[1].trim().toLowerCase();
        if (payload.startsWith('!')) {
          payload = payload.substring(1);
        }
        categories.add(payload.split('@').first.trim());
      case 'GEOIP':
        countries.add(parts[1].trim().toLowerCase());
      case 'AND' || 'OR' || 'NOT' || 'SUB-RULE':
        for (final part in splitRule(_unwrapParens(parts[1]))) {
          scan(part);
        }
    }
  }

  for (final rule in rules) {
    scan(rule);
  }
  for (final inner in subRules.values) {
    for (final rule in inner) {
      scan(rule);
    }
  }
  return (categories: categories, countries: countries);
}
