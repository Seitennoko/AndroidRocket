import 'dart:convert';
import 'dart:typed_data';

import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/features/form/form.dart';
import 'package:fl_clash/models/models.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:fl_clash/ui/icons/icons.dart';
import 'package:fl_clash/views/dashboard/layout.dart';
import 'package:fl_clash/views/dashboard/style.dart';
import 'package:fl_clash/widgets/widgets.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'shadow_rule_test.dart';
import 'widgets/card.dart';

/// The 配置 tab: user groups and rules over the merged node pool.
/// Starts empty; Shadowrocket's app.conf groups and rules import
/// from the tools section.
class ShadowConfigView extends ConsumerWidget {
  const ShadowConfigView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(shadowDataProvider);
    final catalog = ref.watch(shadowCatalogProvider).value;
    return Scaffold(
      barBackgroundColor: shadowBarBlue,
      title: PageLabel.profiles.label,
      body: CustomScrollView(
        slivers: [
          SliverLayoutBuilder(
            builder: (context, constraints) {
              final side = dashboardMobileSideOf(constraints.crossAxisExtent);
              return SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  side,
                  context.contentTopPadding,
                  side,
                  24 + context.bottomInset,
                ),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: 16,
                    children: [
                      _GroupsCard(data: data, catalog: catalog),
                      _RulesCard(data: data),
                      _ToolsCard(),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _CardHeader extends StatelessWidget {
  const _CardHeader({required this.title, this.onAdd});

  final String title;
  final VoidCallback? onAdd;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(title, style: DashboardText.rowTitle(context))),
        if (onAdd != null)
          DashboardIconButton(
            glyph: AppGlyphs.add,
            tooltip: context.appLocalizations.add,
            onPressed: onAdd,
          ),
      ],
    );
  }
}

class _GroupsCard extends StatelessWidget {
  const _GroupsCard({required this.data, required this.catalog});

  final ShadowData data;
  final ShadowCatalog? catalog;

  @override
  Widget build(BuildContext context) {
    final appLocalizations = context.appLocalizations;
    return DashboardCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          _CardHeader(
            title: appLocalizations.shadowGroups,
            onAdd: () => BaseNavigator.push(context, const GroupEditPage()),
          ),
          if (data.groups.isEmpty)
            Text(
              appLocalizations.shadowNoGroupsYet,
              style: DashboardText.label(context),
            )
          else
            for (final group in data.groups)
              _GroupRow(group: group, catalog: catalog),
        ],
      ),
    );
  }
}

class _GroupRow extends ConsumerWidget {
  const _GroupRow({required this.group, required this.catalog});

  final ShadowGroup group;
  final ShadowCatalog? catalog;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final generated = catalog?.groupNames.containsKey(group.id) ?? false;
    final selected = group.type == ShadowGroupType.select && generated
        ? ref.watch(selectedProxyNameProvider(group.name))
        : null;
    final hits = catalog == null || group.filter.trim().isEmpty
        ? 0
        : catalog!.allNodes
              .where(
                (node) =>
                    shadowGroupFilterMatches(group.filter, node.originalName),
              )
              .length;
    final appLocalizations = context.appLocalizations;
    final summary = [
      group.type.label,
      appLocalizations.shadowMemberCount(group.memberRefs.length),
      if (group.filter.trim().isNotEmpty)
        appLocalizations.shadowFilterHits(hits),
      if (!generated) appLocalizations.shadowNotActive,
    ].join(' · ');
    return PressRegion(
      onTap: () => BaseNavigator.push(context, GroupEditPage(group: group)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          spacing: 10,
          children: [
            GlyphIcon(
              AppGlyphs.nodeGroup,
              size: 22,
              color: context.colorScheme.primary,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  EmojiText(
                    group.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: DashboardText.rowTitle(context),
                  ),
                  Text(
                    summary,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: DashboardText.label(context),
                  ),
                ],
              ),
            ),
            if (selected != null)
              Flexible(
                child: EmojiText(
                  catalog?.byGeneratedName[selected]?.originalName ?? selected,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: DashboardText.label(context),
                ),
              ),
            GlyphIcon(
              AppGlyphs.chevronForward,
              size: 18,
              color: context.colorScheme.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}

class _RulesCard extends ConsumerWidget {
  const _RulesCard({required this.data});

  final ShadowData data;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appLocalizations = context.appLocalizations;
    return DashboardCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          _CardHeader(
            title: appLocalizations.shadowRules,
            onAdd: () => BaseNavigator.push(context, const RuleEditPage()),
          ),
          if (data.rules.isEmpty)
            Text(
              appLocalizations.shadowNoRulesYet,
              style: DashboardText.label(context),
            )
          else
            for (final rule in data.rules) _RuleRow(rule: rule, data: data),
        ],
      ),
    );
  }
}

class _RuleRow extends ConsumerWidget {
  const _RuleRow({required this.rule, required this.data});

  final ShadowRule rule;
  final ShadowData data;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final targetLabel = switch (rule.target) {
      shadowMasterTarget => context.appLocalizations.shadowMasterSwitch,
      final target when target.startsWith('g:') =>
        data.groupById(int.tryParse(target.substring(2)) ?? -1)?.name ?? target,
      final target => target,
    };
    final text = rule.type == 'MATCH'
        ? 'MATCH → $targetLabel'
        : '${rule.type},${rule.value} → $targetLabel${rule.noResolve ? ' · no-resolve' : ''}';
    return Row(
      children: [
        Expanded(
          child: PressRegion(
            onTap: () => BaseNavigator.push(context, RuleEditPage(rule: rule)),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                text,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: DashboardText.label(context),
              ),
            ),
          ),
        ),
        DashboardIconButton(
          glyph: AppGlyphs.arrowUp,
          tooltip: context.appLocalizations.shadowMoveUp,
          onPressed: () =>
              ref.read(shadowActionProvider.notifier).moveRule(rule.id, -1),
        ),
        DashboardIconButton(
          glyph: AppGlyphs.arrowDown,
          tooltip: context.appLocalizations.shadowMoveDown,
          onPressed: () =>
              ref.read(shadowActionProvider.notifier).moveRule(rule.id, 1),
        ),
      ],
    );
  }
}

class _ToolsCard extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appLocalizations = context.appLocalizations;
    return DashboardCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          _CardHeader(title: appLocalizations.shadowTools),
          _ToolRow(
            title: appLocalizations.shadowTestRule,
            onTap: () =>
                BaseNavigator.push(context, const ShadowRuleTestPage()),
          ),
          _ToolRow(
            title: appLocalizations.shadowImportAppConf,
            onTap: () => BaseNavigator.push(context, const AppConfImportPage()),
          ),
          _ToolRow(
            title: appLocalizations.shadowViewGeneratedConfig,
            onTap: () =>
                BaseNavigator.push(context, const GeneratedConfigPage()),
          ),
          _ToolRow(
            title: appLocalizations.shadowCopyGeneratedConfig,
            onTap: () async {
              final yaml = await ref
                  .read(setupActionProvider.notifier)
                  .getShadowConfigYaml();
              await dialogs.copy(yaml);
            },
          ),
          _ToolRow(
            title: appLocalizations.shadowExportGeneratedConfig,
            onTap: () async {
              final yaml = await ref
                  .read(setupActionProvider.notifier)
                  .getShadowConfigYaml();
              await picker.saveFile(
                'shadowrocket.yaml',
                Uint8List.fromList(utf8.encode(yaml)),
              );
            },
          ),
          _ToolRow(
            title: appLocalizations.shadowRestoreDefaultConfig,
            onTap: () async {
              final confirmed = await dialogs.showMessage(
                message: TextSpan(
                  text: appLocalizations.shadowRestoreConfirmClear,
                ),
              );
              if (confirmed != true) {
                return;
              }
              final reconfirmed = await dialogs.showMessage(
                message: TextSpan(
                  text: appLocalizations.shadowRestoreConfirmUndo,
                ),
                destructive: true,
              );
              if (reconfirmed != true) {
                return;
              }
              await ref
                  .read(shadowActionProvider.notifier)
                  .resetGroupsAndRules();
              dialogs.showBanner(appLocalizations.shadowRestoredDefault);
            },
          ),
        ],
      ),
    );
  }
}

class _ToolRow extends StatelessWidget {
  const _ToolRow({required this.title, required this.onTap});

  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressRegion(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Expanded(
              child: Text(title, style: DashboardText.rowTitle(context)),
            ),
            GlyphIcon(
              AppGlyphs.chevronForward,
              size: 18,
              color: context.colorScheme.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}

const _reservedGroupNames = {
  'DIRECT',
  'REJECT',
  'REJECT-DROP',
  'COMPATIBLE',
  'PASS',
  'PASS-RULE',
  'GLOBAL',
  shadowIspGroupName,
  shadowFrontGroupName,
  shadowMasterGroupName,
};

class GroupEditPage extends ConsumerStatefulWidget {
  const GroupEditPage({super.key, this.group});

  final ShadowGroup? group;

  @override
  ConsumerState<GroupEditPage> createState() => _GroupEditPageState();
}

class _GroupEditPageState extends ConsumerState<GroupEditPage> {
  final _nameController = TextEditingController();
  final _filterController = TextEditingController();
  final _testUrlController = TextEditingController();
  final _intervalController = TextEditingController();

  ShadowGroupType _type = ShadowGroupType.select;
  Set<String> _memberRefs = {};
  bool _saving = false;

  bool get _isNew => widget.group == null;

  @override
  void initState() {
    super.initState();
    final group = widget.group;
    if (group != null) {
      _nameController.text = group.name;
      _filterController.text = group.filter;
      _testUrlController.text = group.testUrl;
      _intervalController.text = group.interval.toString();
      _type = group.type;
      _memberRefs = {...group.memberRefs};
    } else {
      _intervalController.text = '300';
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _filterController.dispose();
    _testUrlController.dispose();
    _intervalController.dispose();
    super.dispose();
  }

  String? _validate() {
    final appLocalizations = context.appLocalizations;
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      return appLocalizations.shadowGroupNameRequired;
    }
    if (_reservedGroupNames.contains(name) || isShadowInternalGroupName(name)) {
      return appLocalizations.shadowReservedName(name);
    }
    final taken = ref
        .read(shadowDataProvider)
        .groups
        .where((group) => group.id != widget.group?.id)
        .any((group) => group.name == name);
    if (taken) {
      return appLocalizations.shadowGroupNameExists;
    }
    final filter = _filterController.text.trim();
    if (filter.isNotEmpty) {
      try {
        RegExp(filter);
      } on FormatException {
        return appLocalizations.shadowInvalidFilterRegex;
      }
    }
    return null;
  }

  Future<void> _save() async {
    if (_saving) {
      return;
    }
    final error = _validate();
    if (error != null) {
      dialogs.showBanner(error, level: BannerLevel.error);
      return;
    }
    setState(() => _saving = true);
    await ref
        .read(shadowActionProvider.notifier)
        .putGroup(
          ShadowGroup(
            id: widget.group?.id ?? 0,
            name: _nameController.text.trim(),
            type: _type,
            memberRefs: _memberRefs.toList(),
            filter: _filterController.text.trim(),
            testUrl: _testUrlController.text.trim(),
            interval: int.tryParse(_intervalController.text.trim()) ?? 300,
          ),
        );
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  Future<void> _delete() async {
    final group = widget.group;
    if (group == null) {
      return;
    }
    final confirmed = await dialogs.showMessage(
      message: TextSpan(
        text: context.appLocalizations.shadowDeleteGroupConfirm(group.name),
      ),
    );
    if (confirmed != true || !mounted) {
      return;
    }
    setState(() => _saving = true);
    await ref.read(shadowActionProvider.notifier).deleteGroup(group.id);
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  Widget _section(List<Widget> rows) {
    return Column(
      children: [
        for (final (index, row) in rows.indexed)
          ItemPositionProvider(
            position: ItemPosition.get(index, rows.length),
            child: row,
          ),
      ],
    );
  }

  void _toggleMember(String nodeRef) {
    setState(() {
      if (!_memberRefs.remove(nodeRef)) {
        _memberRefs.add(nodeRef);
      }
    });
  }

  Widget _memberRow(String label, String nodeRef, {String? subtitle}) {
    final checked = _memberRefs.contains(nodeRef);
    return FormRow(
      title: label,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 6,
        children: [
          if (subtitle != null) Text(subtitle),
          if (checked)
            GlyphIcon(
              AppGlyphs.checkCircle,
              size: 20,
              color: context.colorScheme.primary,
            )
          else
            DecoratedBox(
              decoration: ShapeDecoration(
                shape: RoundedSuperellipseBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: BorderSide(color: context.colorScheme.onSurfaceVariant),
                ),
              ),
              child: const SizedBox.square(dimension: 20),
            ),
        ],
      ),
      onPressed: () => _toggleMember(nodeRef),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = context.appLocalizations;
    final catalog = ref.watch(shadowCatalogProvider).value;
    final data = ref.watch(shadowDataProvider);
    final subscriptions = ref.watch(shadowSubscriptionsProvider);
    final filter = _filterController.text.trim();
    final filterValid = filter.isEmpty || _tryRegExp(filter) != null;
    final hits = catalog == null || filter.isEmpty || !filterValid
        ? 0
        : catalog.allNodes
              .where(
                (node) => shadowGroupFilterMatches(filter, node.originalName),
              )
              .length;
    return Scaffold(
      title: _isNew
          ? appLocalizations.shadowAddGroup
          : appLocalizations.shadowEditGroup,
      actions: [
        TextButton(
          onPressed: _saving ? null : _save,
          child: Text(appLocalizations.shadowSave),
        ),
      ],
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
                spacing: 20,
                children: [
                  _section([
                    FormRow(
                      title: appLocalizations.shadowName,
                      trailing: FormRowTextField(
                        controller: _nameController,
                        hintText: appLocalizations.shadowGroupNameHint,
                        autocorrect: false,
                      ),
                    ),
                    FormRow(
                      title: appLocalizations.shadowGroupType,
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 4,
                        children: [
                          Text(_type.label),
                          const GlyphIcon(AppGlyphs.chevronForward, size: 16),
                        ],
                      ),
                      onPressed: () async {
                        final res = await showNestedSheet<ShadowGroupType>(
                          context,
                          builder: (_) => SelectionSheet<ShadowGroupType>(
                            title: appLocalizations.shadowGroupType,
                            sections: [
                              const SelectionSection(
                                items: ShadowGroupType.values,
                              ),
                            ],
                            labelBuilder: (item) => item.label,
                            selectedOf: (_) => _type,
                            onSelected: (item) =>
                                Navigator.of(context).pop(item),
                          ),
                        );
                        if (res != null && mounted) {
                          setState(() => _type = res);
                        }
                      },
                    ),
                    if (_type != ShadowGroupType.select) ...[
                      FormRow(
                        title: appLocalizations.shadowTestUrl,
                        trailing: FormRowTextField(
                          controller: _testUrlController,
                          hintText: 'https://www.gstatic.com/generate_204',
                          autocorrect: false,
                        ),
                      ),
                      FormRow(
                        title: appLocalizations.shadowTestIntervalSeconds,
                        trailing: FormRowTextField(
                          controller: _intervalController,
                          keyboardType: TextInputType.number,
                          autocorrect: false,
                        ),
                      ),
                    ],
                    FormRow(
                      title: appLocalizations.shadowNameFilter,
                      trailing: FormRowTextField(
                        controller: _filterController,
                        hintText: appLocalizations.shadowFilterHint,
                        autocorrect: false,
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                  ]),
                  Text(
                    filter.isEmpty
                        ? appLocalizations.shadowMembersBySelection
                        : filterValid
                        ? appLocalizations.shadowFilterHitsNodes(hits)
                        : appLocalizations.shadowInvalidFilterRegexNote,
                    style: AppTextStyle.footnote
                        .of(context)
                        .copyWith(
                          color: filterValid
                              ? context.colorScheme.onSurfaceVariant
                              : context.colorScheme.error,
                        ),
                  ),
                  if (catalog != null) ...[
                    if (data.groups.length > (_isNew ? 0 : 1))
                      _section([
                        FormRow(
                          title: appLocalizations.shadowGroupMembers,
                          trailing: const Text(''),
                        ),
                        for (final group in data.groups)
                          if (group.id != widget.group?.id)
                            _memberRow(group.name, shadowGroupRef(group.id)),
                      ]),
                    if (catalog.own.isNotEmpty)
                      _section([
                        FormRow(
                          title: appLocalizations.shadowLocalServers,
                          trailing: const Text(''),
                        ),
                        for (final node in catalog.own)
                          _memberRow(node.originalName, node.ref),
                      ]),
                    for (final profile in subscriptions)
                      _section([
                        FormRow(
                          title: profile.realLabel,
                          trailing: const Text(''),
                        ),
                        for (final node
                            in catalog.bySubscription[profile.id] ?? const [])
                          _memberRow(
                            node.originalName,
                            node.ref,
                            subtitle: node.type.toUpperCase(),
                          ),
                      ]),
                  ],
                  if (!_isNew && _type == ShadowGroupType.select)
                    _CurrentSelectionRow(
                      group: widget.group!,
                      catalog: catalog,
                    ),
                  _section([
                    if (!_isNew)
                      FormRow(
                        title: appLocalizations.delete,
                        trailing: const GlyphIcon(AppGlyphs.chevronForward),
                        onPressed: _saving ? null : _delete,
                      ),
                  ]),
                  FilledButton(
                    onPressed: _saving ? null : _save,
                    child: Text(appLocalizations.save),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

RegExp? _tryRegExp(String pattern) {
  try {
    return RegExp(pattern);
  } on FormatException {
    return null;
  }
}

class _CurrentSelectionRow extends ConsumerWidget {
  const _CurrentSelectionRow({required this.group, required this.catalog});

  final ShadowGroup group;
  final ShadowCatalog? catalog;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final generated = catalog?.groupNames.containsKey(group.id) ?? false;
    final selected = generated
        ? ref.watch(selectedProxyNameProvider(group.name))
        : null;
    final members = <ShadowNodeInfo>[
      for (final nodeRef in group.memberRefs) ?catalog?.nodeByRef(nodeRef),
    ];
    return Column(
      children: [
        ItemPositionProvider(
          position: ItemPosition.startAndEnd,
          child: FormRow(
            title: context.appLocalizations.shadowCurrentSelection,
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 4,
              children: [
                EmojiText(
                  selected == null
                      ? '—'
                      : catalog?.byGeneratedName[selected]?.originalName ??
                            selected,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const GlyphIcon(AppGlyphs.chevronForward, size: 16),
              ],
            ),
            onPressed: members.isEmpty
                ? null
                : () async {
                    final res = await showNestedSheet<String>(
                      context,
                      builder: (_) => SelectionSheet<String>(
                        title: context.appLocalizations.shadowCurrentSelection,
                        sections: [
                          SelectionSection(
                            items: [
                              for (final node in members) node.generatedName,
                            ],
                          ),
                        ],
                        labelBuilder: (item) =>
                            catalog?.byGeneratedName[item]?.originalName ??
                            item,
                        selectedOf: (_) => selected ?? '',
                        onSelected: (item) => Navigator.of(context).pop(item),
                      ),
                    );
                    if (res != null) {
                      ref
                          .read(shadowActionProvider.notifier)
                          .setSelection(group.name, res);
                    }
                  },
          ),
        ),
      ],
    );
  }
}

const _ruleTypes = [
  'DOMAIN-SUFFIX',
  'DOMAIN',
  'DOMAIN-KEYWORD',
  'DOMAIN-REGEX',
  'GEOSITE',
  'GEOIP',
  'IP-CIDR',
  'IP-CIDR6',
  'SRC-IP-CIDR',
  'DST-PORT',
  'SRC-PORT',
  'PROCESS-NAME',
  'NETWORK',
  'RULE-SET',
  'MATCH',
];

const _noResolveTypes = {'IP-CIDR', 'IP-CIDR6', 'SRC-IP-CIDR', 'GEOIP'};

class RuleEditPage extends ConsumerStatefulWidget {
  const RuleEditPage({super.key, this.rule});

  final ShadowRule? rule;

  @override
  ConsumerState<RuleEditPage> createState() => _RuleEditPageState();
}

class _RuleEditPageState extends ConsumerState<RuleEditPage> {
  final _valueController = TextEditingController();
  String _type = 'DOMAIN-SUFFIX';
  String _target = shadowMasterTarget;
  bool _noResolve = false;
  bool _saving = false;

  bool get _isNew => widget.rule == null;

  @override
  void initState() {
    super.initState();
    final rule = widget.rule;
    if (rule != null) {
      _type = rule.type;
      _target = rule.target;
      _noResolve = rule.noResolve;
      _valueController.text = rule.value;
    }
  }

  @override
  void dispose() {
    _valueController.dispose();
    super.dispose();
  }

  String? _validate() {
    final appLocalizations = context.appLocalizations;
    if (_type != 'MATCH' && _valueController.text.trim().isEmpty) {
      return appLocalizations.shadowRuleValueRequired;
    }
    if ((_type == 'IP-CIDR' || _type == 'IP-CIDR6') &&
        !_valueController.text.contains('/')) {
      return appLocalizations.shadowIpCidrPrefix;
    }
    return null;
  }

  Future<void> _save() async {
    if (_saving) {
      return;
    }
    final error = _validate();
    if (error != null) {
      dialogs.showBanner(error, level: BannerLevel.error);
      return;
    }
    setState(() => _saving = true);
    await ref
        .read(shadowActionProvider.notifier)
        .putRule(
          ShadowRule(
            id: widget.rule?.id ?? 0,
            type: _type,
            value: _type == 'MATCH' ? '' : _valueController.text.trim(),
            target: _target,
            noResolve: _noResolveTypes.contains(_type) && _noResolve,
          ),
        );
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  Future<void> _delete() async {
    final rule = widget.rule;
    if (rule == null) {
      return;
    }
    final confirmed = await dialogs.showMessage(
      message: TextSpan(text: context.appLocalizations.shadowDeleteRuleConfirm),
    );
    if (confirmed != true || !mounted) {
      return;
    }
    setState(() => _saving = true);
    await ref.read(shadowActionProvider.notifier).deleteRule(rule.id);
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  String _targetLabel(ShadowData data, String target) => switch (target) {
    shadowMasterTarget => context.appLocalizations.shadowMasterSwitch,
    final t when t.startsWith('g:') =>
      data.groupById(int.tryParse(t.substring(2)) ?? -1)?.name ?? t,
    final t => t,
  };

  @override
  Widget build(BuildContext context) {
    final appLocalizations = context.appLocalizations;
    final data = ref.watch(shadowDataProvider);
    final targets = <String>[
      shadowMasterTarget,
      for (final group in data.groups) shadowGroupRef(group.id),
      'DIRECT',
      'REJECT',
    ];
    return Scaffold(
      title: _isNew
          ? appLocalizations.shadowAddRule
          : appLocalizations.shadowEditRule,
      actions: [
        TextButton(
          onPressed: _saving ? null : _save,
          child: Text(appLocalizations.shadowSave),
        ),
      ],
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
                spacing: 20,
                children: [
                  Column(
                    children: [
                      for (final (index, row) in <Widget>[
                        FormRow(
                          title: appLocalizations.shadowGroupType,
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            spacing: 4,
                            children: [
                              Text(_type),
                              const GlyphIcon(
                                AppGlyphs.chevronForward,
                                size: 16,
                              ),
                            ],
                          ),
                          onPressed: () async {
                            final res = await showNestedSheet<String>(
                              context,
                              builder: (_) => SelectionSheet<String>(
                                title: appLocalizations.shadowGroupType,
                                sections: [
                                  const SelectionSection(items: _ruleTypes),
                                ],
                                labelBuilder: (item) => item,
                                selectedOf: (_) => _type,
                                onSelected: (item) =>
                                    Navigator.of(context).pop(item),
                              ),
                            );
                            if (res != null && mounted) {
                              setState(() => _type = res);
                            }
                          },
                        ),
                        if (_type != 'MATCH')
                          FormRow(
                            title: appLocalizations.shadowValue,
                            trailing: FormRowTextField(
                              controller: _valueController,
                              hintText: appLocalizations.shadowValueHint,
                              autocorrect: false,
                            ),
                          ),
                        FormRow(
                          title: appLocalizations.shadowTarget,
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            spacing: 4,
                            children: [
                              EmojiText(
                                _targetLabel(data, _target),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const GlyphIcon(
                                AppGlyphs.chevronForward,
                                size: 16,
                              ),
                            ],
                          ),
                          onPressed: () async {
                            final res = await showNestedSheet<String>(
                              context,
                              builder: (_) => SelectionSheet<String>(
                                title: appLocalizations.shadowTarget,
                                sections: [SelectionSection(items: targets)],
                                labelBuilder: (item) =>
                                    _targetLabel(data, item),
                                selectedOf: (_) => _target,
                                onSelected: (item) =>
                                    Navigator.of(context).pop(item),
                              ),
                            );
                            if (res != null && mounted) {
                              setState(() => _target = res);
                            }
                          },
                        ),
                        if (_noResolveTypes.contains(_type))
                          FormRow(
                            title: 'no-resolve',
                            trailing: Switch(
                              value: _noResolve,
                              semanticLabel: 'no-resolve',
                              onChanged: (value) =>
                                  setState(() => _noResolve = value),
                            ),
                          ),
                      ].indexed)
                        ItemPositionProvider(
                          position: ItemPosition.get(index, 4),
                          child: row,
                        ),
                    ],
                  ),
                  if (!_isNew)
                    Column(
                      children: [
                        ItemPositionProvider(
                          position: ItemPosition.startAndEnd,
                          child: FormRow(
                            title: appLocalizations.delete,
                            trailing: const GlyphIcon(AppGlyphs.chevronForward),
                            onPressed: _saving ? null : _delete,
                          ),
                        ),
                      ],
                    ),
                  FilledButton(
                    onPressed: _saving ? null : _save,
                    child: Text(appLocalizations.save),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AppConfImportPage extends ConsumerStatefulWidget {
  const AppConfImportPage({super.key});

  @override
  ConsumerState<AppConfImportPage> createState() => _AppConfImportPageState();
}

class _AppConfImportPageState extends ConsumerState<AppConfImportPage> {
  final _textController = TextEditingController();
  AppConfImport? _preview;
  bool _importing = false;

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _parse() {
    var next = ref.read(shadowDataProvider).nextId;
    setState(() {
      _preview = parseAppConf(_textController.text, nextId: () => next++);
    });
  }

  Future<void> _pickFile() async {
    final file = await picker.pickerFile();
    if (file == null) {
      return;
    }
    final bytes = await file.readBytes();
    if (!mounted) {
      return;
    }
    setState(() {
      _textController.text = utf8.decode(bytes, allowMalformed: true);
    });
    _parse();
  }

  Future<void> _import({required bool replace}) async {
    final preview = _preview;
    if (preview == null || _importing) {
      return;
    }
    setState(() => _importing = true);
    await ref
        .read(shadowActionProvider.notifier)
        .importAppConf(preview, replace: replace);
    if (mounted) {
      dialogs.showBanner(
        context.appLocalizations.shadowImportedSummary(
          preview.groups.length,
          preview.rules.length,
        ),
      );
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final preview = _preview;
    final appLocalizations = context.appLocalizations;
    return Scaffold(
      title: appLocalizations.shadowImportAppConf,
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
                    appLocalizations.shadowImportAppConfDesc,
                    style: DashboardText.label(context),
                  ),
                  FilledButton(
                    onPressed: _pickFile,
                    child: Text(appLocalizations.shadowChooseFromFile),
                  ),
                  TextField(
                    controller: _textController,
                    maxLines: 12,
                    minLines: 6,
                    autocorrect: false,
                    decoration: const InputDecoration(
                      hintText: '[Proxy Group]\n…\n\n[Rule]\n…',
                    ),
                  ),
                  FilledButton(
                    onPressed: _parse,
                    child: Text(appLocalizations.shadowParse),
                  ),
                  if (preview != null) ...[
                    DashboardCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        spacing: 8,
                        children: [
                          Text(
                            appLocalizations.shadowParseResult(
                              preview.groups.length,
                              preview.rules.length,
                            ),
                            style: DashboardText.rowTitle(context),
                          ),
                          for (final group in preview.groups)
                            Text(
                              appLocalizations.shadowGroupPreviewLine(
                                group.name,
                                group.type.label,
                                group.memberRefs.length,
                                group.filter.isEmpty
                                    ? ''
                                    : appLocalizations.shadowGroupPreviewFilter(
                                        group.filter,
                                      ),
                              ),
                              style: DashboardText.label(context),
                            ),
                          for (final warning in preview.warnings)
                            Text(
                              '⚠ $warning',
                              style: DashboardText.label(
                                context,
                              ).copyWith(color: context.colorScheme.error),
                            ),
                        ],
                      ),
                    ),
                    Row(
                      spacing: 12,
                      children: [
                        Expanded(
                          child: FilledButton(
                            onPressed: _importing
                                ? null
                                : () => _import(replace: true),
                            child: Text(appLocalizations.shadowOverwriteImport),
                          ),
                        ),
                        Expanded(
                          child: FilledButton(
                            onPressed: _importing
                                ? null
                                : () => _import(replace: false),
                            child: Text(appLocalizations.shadowMergeImport),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class GeneratedConfigPage extends ConsumerStatefulWidget {
  const GeneratedConfigPage({super.key});

  @override
  ConsumerState<GeneratedConfigPage> createState() =>
      _GeneratedConfigPageState();
}

class _GeneratedConfigPageState extends ConsumerState<GeneratedConfigPage> {
  String? _yaml;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final yaml = await ref
          .read(setupActionProvider.notifier)
          .getShadowConfigYaml();
      if (mounted) {
        setState(() => _yaml = yaml);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _error = e.toString());
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      title: context.appLocalizations.shadowGeneratedConfig,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: SizedBox(height: context.contentTopPadding),
          ),
          SliverPadding(
            padding: context.listInsets.page(bottom: 24 + context.bottomInset),
            sliver: SliverToBoxAdapter(
              child: switch ((_yaml, _error)) {
                (final yaml?, _) => SelectableText(
                  yaml,
                  style: AppTextStyle.footnote
                      .of(context)
                      .copyWith(fontFamily: 'monospace'),
                ),
                (_, final error?) => Text(
                  context.appLocalizations.shadowReadFailed(error),
                  style: DashboardText.label(context),
                ),
                _ => const Center(child: ActivityIndicator(size: 24)),
              },
            ),
          ),
        ],
      ),
    );
  }
}
