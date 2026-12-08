import 'dart:io';

import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:fl_clash/views/dashboard/style.dart';
import 'package:fl_clash/widgets/widgets.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'widgets/card.dart';

/// 配置頁「測試規則」: judges a domain or IP against the generated
/// rules with the Core's first-match semantics. Rules this tester
/// cannot settle locally are named, never guessed.
class ShadowRuleTestPage extends ConsumerStatefulWidget {
  const ShadowRuleTestPage({super.key});

  @override
  ConsumerState<ShadowRuleTestPage> createState() => _ShadowRuleTestPageState();
}

class _ShadowRuleTestPageState extends ConsumerState<ShadowRuleTestPage> {
  final _hostController = TextEditingController();
  final _portController = TextEditingController();
  var _network = 'tcp';
  var _testing = false;
  String? _error;
  _TestOutcome? _outcome;

  @override
  void dispose() {
    _hostController.dispose();
    _portController.dispose();
    super.dispose();
  }

  Future<void> _test() async {
    final host = _hostController.text.trim();
    if (host.isEmpty || _testing) {
      return;
    }
    final portText = _portController.text.trim();
    final port = portText.isEmpty ? null : int.tryParse(portText);
    if (portText.isNotEmpty && (port == null || port < 1 || port > 65535)) {
      setState(() => _error = context.appLocalizations.shadowPortNumberRange);
      return;
    }
    setState(() {
      _testing = true;
      _error = null;
    });
    try {
      final fold = await ref.read(shadowFoldProvider.future);
      final rules = [
        for (final rule in (fold.config['rules'] as List? ?? const [])) '$rule',
      ];
      final subRules = <String, List<String>>{};
      final rawSubRules = fold.config['sub-rules'];
      if (rawSubRules is Map) {
        for (final entry in rawSubRules.entries) {
          subRules['${entry.key}'] = [
            for (final rule in (entry.value as List? ?? const [])) '$rule',
          ];
        }
      }
      final needs = shadowGeoNeeds(rules, subRules);
      GeoData? geo;
      var geoMissing = false;
      if (needs.categories.isNotEmpty || needs.countries.isNotEmpty) {
        final homeDir = await appPath.homeDirPath;
        geo = await compute(_loadGeo, (homeDir: homeDir, needs: needs));
        geoMissing = geo!.isEmpty;
      }
      final resolved = <Uint8List>[];
      if (parseIpLiteral(host) == null) {
        try {
          final addresses = await InternetAddress.lookup(
            host,
          ).timeout(const Duration(seconds: 3));
          for (final address in addresses) {
            resolved.add(address.rawAddress);
          }
        } catch (_) {
          // Unresolvable here: IP rules stay undecided, as reported.
        }
      }
      final verdict = shadowMatchRule(
        query: ShadowRuleQuery(
          host: host,
          dstPort: port,
          network: _network,
          resolvedIps: resolved,
        ),
        rules: rules,
        subRules: subRules,
        geo: geo,
      );
      if (!mounted) {
        return;
      }
      setState(() {
        _outcome = _TestOutcome(
          verdict: verdict,
          exit: _exitLabel(verdict.matched?.target),
          geoMissing: geoMissing,
        );
      });
    } catch (e) {
      if (mounted) {
        setState(
          () => _error = context.appLocalizations.shadowTestFailed('$e'),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _testing = false);
      }
    }
  }

  String? _exitLabel(String? target) {
    if (target == null || target.isEmpty) {
      return null;
    }
    const builtins = {
      'DIRECT',
      'REJECT',
      'REJECT-DROP',
      'COMPATIBLE',
      'PASS',
      'PASS-RULE',
    };
    if (builtins.contains(target)) {
      return target;
    }
    if (target == shadowMasterGroupName || target == 'GLOBAL') {
      return ref.read(shadowTopNodeNameProvider) ?? target;
    }
    return ref.read(selectedProxyNameProvider(target)) ?? target;
  }

  @override
  Widget build(BuildContext context) {
    final outcome = _outcome;
    final appLocalizations = context.appLocalizations;
    return Scaffold(
      title: appLocalizations.shadowTestRule,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: SizedBox(height: context.contentTopPadding),
          ),
          SliverPadding(
            padding: context.listInsets.page(bottom: 24 + context.bottomInset),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 16,
                children: [
                  Text(
                    appLocalizations.shadowRuleTestDesc,
                    style: DashboardText.label(context),
                  ),
                  TextField(
                    controller: _hostController,
                    autocorrect: false,
                    decoration: InputDecoration(
                      hintText: appLocalizations.shadowDomainOrIpHint,
                    ),
                  ),
                  TextField(
                    controller: _portController,
                    keyboardType: TextInputType.number,
                    autocorrect: false,
                    decoration: InputDecoration(
                      hintText: appLocalizations.shadowTargetPortOptional,
                    ),
                  ),
                  SegmentedControl<String>(
                    segments: const [('tcp', 'TCP'), ('udp', 'UDP')],
                    value: _network,
                    onChanged: (value) => setState(() => _network = value),
                  ),
                  FilledButton(
                    onPressed: _testing ? null : _test,
                    child: Text(
                      _testing
                          ? appLocalizations.shadowTesting
                          : appLocalizations.shadowTest,
                    ),
                  ),
                  if (_error case final error?)
                    Text(
                      error,
                      style: DashboardText.label(
                        context,
                      ).copyWith(color: context.colorScheme.error),
                    ),
                  if (outcome != null) _OutcomeCard(outcome: outcome),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TestOutcome {
  const _TestOutcome({
    required this.verdict,
    required this.exit,
    required this.geoMissing,
  });

  final ShadowRuleVerdict verdict;
  final String? exit;
  final bool geoMissing;
}

class _OutcomeCard extends StatelessWidget {
  const _OutcomeCard({required this.outcome});

  final _TestOutcome outcome;

  @override
  Widget build(BuildContext context) {
    final verdict = outcome.verdict;
    final matched = verdict.matched;
    final appLocalizations = context.appLocalizations;
    return DashboardCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          if (matched == null)
            Text(
              appLocalizations.shadowNoRuleMatched,
              style: DashboardText.rowTitle(context),
            )
          else ...[
            Text(
              appLocalizations.shadowMatchedRule,
              style: DashboardText.rowTitle(context),
            ),
            SelectableText(
              matched.rule,
              style: AppTextStyle.footnote
                  .of(context)
                  .copyWith(fontFamily: 'monospace'),
            ),
            if (matched.subRule != null)
              Text(
                appLocalizations.shadowViaUdpSubRule('${matched.subRule}'),
                style: DashboardText.label(context),
              ),
            Text(
              appLocalizations.shadowTargetValue(matched.target),
              style: DashboardText.label(context),
            ),
            if (outcome.exit != null)
              Text(
                appLocalizations.shadowExitValue('${outcome.exit}'),
                style: DashboardText.label(context),
              ),
          ],
          if (verdict.resolvedIps.isNotEmpty)
            Text(
              appLocalizations.shadowResolvedResult(
                verdict.resolvedIps.join(', '),
              ),
              style: DashboardText.label(context),
            ),
          if (outcome.geoMissing)
            Text(
              appLocalizations.shadowGeoNotReady,
              style: DashboardText.label(
                context,
              ).copyWith(color: context.colorScheme.error),
            ),
          if (verdict.provisional) ...[
            Text(
              appLocalizations.shadowUnjudgedRules,
              style: DashboardText.label(
                context,
              ).copyWith(color: context.colorScheme.error),
            ),
            for (final rule in verdict.undecided)
              SelectableText(
                rule,
                style: AppTextStyle.footnote
                    .of(context)
                    .copyWith(fontFamily: 'monospace'),
              ),
          ],
        ],
      ),
    );
  }
}

Future<GeoData> _loadGeo(
  ({String homeDir, ({Set<String> categories, Set<String> countries}) needs})
  args,
) {
  return loadGeoData(
    homeDir: args.homeDir,
    categories: args.needs.categories,
    countries: args.needs.countries,
  );
}
