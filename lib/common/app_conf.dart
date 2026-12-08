import 'app_localizations.dart';
import 'shadow_data.dart';

class AppConfImport {
  const AppConfImport({
    this.groups = const [],
    this.rules = const [],
    this.warnings = const [],
  });

  final List<ShadowGroup> groups;
  final List<ShadowRule> rules;
  final List<String> warnings;
}

const _typeMap = {
  'DOMAIN': 'DOMAIN',
  'DOMAIN-SUFFIX': 'DOMAIN-SUFFIX',
  'DOMAIN-KEYWORD': 'DOMAIN-KEYWORD',
  'DOMAIN-REGEX': 'DOMAIN-REGEX',
  'GEOSITE': 'GEOSITE',
  'GEOIP': 'GEOIP',
  'IP-CIDR': 'IP-CIDR',
  'IP-CIDR6': 'IP-CIDR6',
  'SRC-IP-CIDR': 'SRC-IP-CIDR',
  'DEST-PORT': 'DST-PORT',
  'DST-PORT': 'DST-PORT',
  'SRC-PORT': 'SRC-PORT',
  'PROCESS-NAME': 'PROCESS-NAME',
  'PROCESS-PATH': 'PROCESS-PATH',
  'NETWORK': 'NETWORK',
  'FINAL': 'MATCH',
  'MATCH': 'MATCH',
};

/// Parses the [Proxy Group] and [Rule] sections of a Shadowrocket
/// app.conf. Server sections are ignored: nodes come from the
/// subscriptions already in the app, and imported members resolve by
/// node name at fold time. Malformed lines become warnings, never
/// exceptions.
AppConfImport parseAppConf(String text, {required int Function() nextId}) {
  final warnings = <String>[];
  final groupLines = <String>[];
  final ruleLines = <String>[];
  var section = '';
  for (final rawLine in text.split('\n')) {
    final line = rawLine.trim();
    if (line.isEmpty || line.startsWith('#') || line.startsWith('//')) {
      continue;
    }
    if (line.startsWith('[') && line.contains(']')) {
      section = line.substring(1, line.indexOf(']')).trim().toLowerCase();
      continue;
    }
    switch (section) {
      case 'proxy group':
        groupLines.add(line);
      case 'rule':
        ruleLines.add(line);
    }
  }

  final groupIds = <String, int>{};
  final pendingGroups = <({String name, String type, List<String> tokens})>[];
  for (final line in groupLines) {
    final equals = line.indexOf('=');
    if (equals <= 0) {
      warnings.add(currentAppLocalizations.shadowWarnGroupLineUnparsable(line));
      continue;
    }
    final name = line.substring(0, equals).trim();
    final tokens = _splitTopLevel(line.substring(equals + 1));
    if (name.isEmpty || tokens.isEmpty) {
      warnings.add(currentAppLocalizations.shadowWarnGroupLineUnparsable(line));
      continue;
    }
    if (groupIds.containsKey(name)) {
      warnings.add(currentAppLocalizations.shadowWarnGroupDuplicate(name));
      continue;
    }
    groupIds[name] = nextId();
    pendingGroups.add((
      name: name,
      type: tokens.first.trim(),
      tokens: tokens.skip(1).toList(),
    ));
  }

  final groups = <ShadowGroup>[];
  for (final pending in pendingGroups) {
    final type = switch (pending.type.toLowerCase()) {
      'select' => ShadowGroupType.select,
      'url-test' => ShadowGroupType.urlTest,
      'fallback' => ShadowGroupType.fallback,
      'load-balance' => ShadowGroupType.fallback,
      _ => null,
    };
    if (type == null) {
      warnings.add(
        currentAppLocalizations.shadowWarnGroupTypeUnsupported(
          pending.name,
          pending.type,
        ),
      );
      groupIds.remove(pending.name);
      continue;
    }
    if (pending.type.toLowerCase() == 'load-balance') {
      warnings.add(
        currentAppLocalizations.shadowWarnLoadBalanceConverted(pending.name),
      );
    }
    final memberRefs = <String>[];
    var filter = '';
    var testUrl = '';
    var interval = 300;
    for (final token in pending.tokens) {
      final trimmed = token.trim();
      if (trimmed.isEmpty) {
        continue;
      }
      if (trimmed.startsWith('policy-regex-filter=')) {
        filter = trimmed.substring('policy-regex-filter='.length).trim();
      } else if (trimmed.startsWith('url=')) {
        testUrl = trimmed.substring(4).trim();
      } else if (trimmed.startsWith('interval=')) {
        interval = int.tryParse(trimmed.substring(9).trim()) ?? interval;
      } else if (trimmed.contains('=') &&
          RegExp(r'^[a-z-]+=').hasMatch(trimmed)) {
        continue;
      } else if (groupIds.containsKey(trimmed)) {
        memberRefs.add(shadowGroupRef(groupIds[trimmed]!));
      } else {
        memberRefs.add(shadowNameRef(trimmed));
      }
    }
    groups.add(
      ShadowGroup(
        id: groupIds[pending.name]!,
        name: pending.name,
        type: type,
        memberRefs: memberRefs,
        filter: filter,
        testUrl: testUrl,
        interval: interval,
      ),
    );
  }

  final rules = <ShadowRule>[];
  for (final line in ruleLines) {
    final tokens = [for (final token in line.split(',')) token.trim()];
    if (tokens.length < 2 || tokens.first.isEmpty) {
      warnings.add(currentAppLocalizations.shadowWarnRuleLineUnparsable(line));
      continue;
    }
    final type = _typeMap[tokens.first.toUpperCase()];
    if (type == null) {
      warnings.add(
        currentAppLocalizations.shadowWarnRuleTypeUnsupported(tokens.first),
      );
      continue;
    }
    var rest = tokens.skip(1).toList();
    var noResolve = false;
    if (rest.isNotEmpty && rest.last.toLowerCase() == 'no-resolve') {
      noResolve = true;
      rest = rest.sublist(0, rest.length - 1);
    }
    if (rest.isEmpty) {
      warnings.add(currentAppLocalizations.shadowWarnRuleLineUnparsable(line));
      continue;
    }
    final targetName = rest.last;
    final value = rest.sublist(0, rest.length - 1).join(',');
    if (type != 'MATCH' && value.isEmpty) {
      warnings.add(currentAppLocalizations.shadowWarnRuleLineUnparsable(line));
      continue;
    }
    final String target;
    if (targetName == 'PROXY') {
      target = shadowMasterTarget;
    } else if (groupIds.containsKey(targetName)) {
      target = shadowGroupRef(groupIds[targetName]!);
    } else if (shadowBuiltinTargets.contains(targetName)) {
      target = targetName;
    } else {
      warnings.add(
        currentAppLocalizations.shadowWarnRuleTargetRemapped(targetName),
      );
      target = shadowMasterTarget;
    }
    rules.add(
      ShadowRule(
        id: nextId(),
        type: type,
        value: type == 'MATCH' ? '' : value,
        target: target,
        noResolve: noResolve,
      ),
    );
  }

  return AppConfImport(groups: groups, rules: rules, warnings: warnings);
}

/// Splits on commas that sit outside parentheses and brackets, so a
/// `policy-regex-filter` value keeps its inner commas.
List<String> _splitTopLevel(String text) {
  final tokens = <String>[];
  final buffer = StringBuffer();
  var parens = 0;
  var brackets = 0;
  var escaped = false;
  for (var i = 0; i < text.length; i++) {
    final char = text[i];
    if (escaped) {
      buffer.write(char);
      escaped = false;
      continue;
    }
    switch (char) {
      case r'\':
        buffer.write(char);
        escaped = true;
      case '(':
        parens++;
        buffer.write(char);
      case ')':
        if (parens > 0) {
          parens--;
        }
        buffer.write(char);
      case '[':
        brackets++;
        buffer.write(char);
      case ']':
        if (brackets > 0) {
          brackets--;
        }
        buffer.write(char);
      case ',':
        if (parens == 0 && brackets == 0) {
          tokens.add(buffer.toString());
          buffer.clear();
        } else {
          buffer.write(char);
        }
      default:
        buffer.write(char);
    }
  }
  tokens.add(buffer.toString());
  return tokens;
}
