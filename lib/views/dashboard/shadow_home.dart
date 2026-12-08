import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/models/models.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:fl_clash/features/form/form.dart';
import 'package:fl_clash/l10n/l10n.dart';
import 'package:fl_clash/ui/icons/icons.dart';
import 'package:fl_clash/views/dashboard/layout.dart';
import 'package:fl_clash/views/dashboard/node_edit.dart';
import 'package:fl_clash/views/dashboard/style.dart';
import 'package:fl_clash/views/dashboard/subscription_edit.dart';
import 'package:fl_clash/widgets/widgets.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'widgets/card.dart';

const _nodeRowHeight = 56.0;
const _selectedDotColor = Color(0xFFFF9500);

/// The Shadowrocket-style home: a control card over node sections —
/// 本地伺服器 for own nodes, one collapsible section per subscription
/// listing all of its nodes. Subscription-bundled groups never render.
class ShadowHomeView extends ConsumerStatefulWidget {
  const ShadowHomeView({
    super.key,
    required this.controller,
    required this.gap,
  });

  final ScrollController controller;
  final double gap;

  @override
  ConsumerState<ShadowHomeView> createState() => _ShadowHomeViewState();
}

class _ShadowHomeViewState extends ConsumerState<ShadowHomeView> {
  ShadowNodeInfo? _hintNode;

  Future<void> _onNodeTap(ShadowNodeInfo node, ShadowCatalog catalog) async {
    ref.read(shadowActionProvider.notifier).selectNode(node, catalog);
    if (!node.isOwn || node.dialerRef != null) {
      if (_hintNode != null) {
        setState(() => _hintNode = null);
      }
      return;
    }
    final proxy = Proxy(name: node.generatedName, type: node.type);
    await ref.read(proxiesActionProvider.notifier).proxyDelayTest(proxy);
    if (!mounted) {
      return;
    }
    final delay = ref.read(delayProvider(proxyName: proxy.name, testUrl: null));
    setState(() => _hintNode = delay != null && delay <= 0 ? node : null);
  }

  @override
  Widget build(BuildContext context) {
    final catalogAsync = ref.watch(shadowCatalogProvider);
    final subscriptions = ref.watch(shadowSubscriptionsProvider);
    final top = context.contentTopPadding;
    final bottom = 16 + context.bottomInset;
    return CustomScrollView(
      controller: widget.controller,
      slivers: [
        SliverLayoutBuilder(
          builder: (context, constraints) {
            final side = dashboardMobileSideOf(constraints.crossAxisExtent);
            return SliverPadding(
              padding: EdgeInsets.fromLTRB(side, top, side, bottom),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: widget.gap,
                  children: [
                    const _OnScreen(
                      child: RepaintBoundary(child: _ControlCard()),
                    ),
                    if (_hintNode case final hint?)
                      _DialerHint(
                        node: hint,
                        onDismiss: () => setState(() => _hintNode = null),
                      ),
                    const _HomeActions(),
                    ...switch (catalogAsync.value) {
                      final value? => _sections(value, subscriptions),
                      null when catalogAsync.hasError => [
                        const _CatalogErrorCard(),
                      ],
                      _ => [
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 32),
                          child: Center(child: ActivityIndicator(size: 24)),
                        ),
                      ],
                    },
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  List<ShadowNodeInfo> _ordered(List<ShadowNodeInfo> nodes) {
    if (!ref.watch(shadowDataProvider.select((data) => data.sortByDelay))) {
      return nodes;
    }
    int keyOf(ShadowNodeInfo node) {
      final delay = ref.watch(
        delayProvider(proxyName: node.generatedName, testUrl: null),
      );
      return switch (delay) {
        null => 1 << 30,
        <= 0 => 1 << 29,
        final value => value,
      };
    }

    final indexed = nodes.indexed.toList();
    indexed.sort((a, b) {
      final byDelay = keyOf(a.$2).compareTo(keyOf(b.$2));
      return byDelay != 0 ? byDelay : a.$1.compareTo(b.$1);
    });
    return [for (final entry in indexed) entry.$2];
  }

  List<Widget> _sections(ShadowCatalog catalog, List<Profile> subscriptions) {
    final appLocalizations = context.appLocalizations;
    if (catalog.own.isEmpty && subscriptions.isEmpty) {
      return const [_EmptyHomeCard()];
    }
    return [
      _OnScreen(
        child: RepaintBoundary(
          key: const ValueKey('shadow-local'),
          child: _SectionCard(
            sectionKey: 'local',
            title: appLocalizations.shadowLocalServers,
            subtitle: catalog.own.isEmpty
                ? appLocalizations.shadowNoLocalNodes
                : appLocalizations.shadowNodeCount(catalog.own.length),
            nodes: _ordered(catalog.own),
            catalog: catalog,
            onNodeTap: _onNodeTap,
            emptyText: appLocalizations.shadowTapPlusToAddNode,
          ),
        ),
      ),
      for (final profile in subscriptions)
        _OnScreen(
          child: RepaintBoundary(
            key: ValueKey('shadow-sub-${profile.id}'),
            child: _SectionCard(
              sectionKey: 'sub:${profile.id}',
              title: profile.realLabel,
              subtitle: _subscriptionSubtitle(
                profile,
                catalog.bySubscription[profile.id]?.length ?? 0,
              ),
              nodes: _ordered(catalog.bySubscription[profile.id] ?? const []),
              catalog: catalog,
              onNodeTap: _onNodeTap,
              emptyText: appLocalizations.shadowNoNodesTapInfo,
              onRefresh: () => ref
                  .read(profilesActionProvider.notifier)
                  .updateProfile(profile, showLoading: true),
              onInfo: () => BaseNavigator.push(
                context,
                SubscriptionEditPage(profile: profile),
              ),
            ),
          ),
        ),
    ];
  }
}

String _subscriptionSubtitle(Profile profile, int nodeCount) {
  final appLocalizations = currentAppLocalizations;
  final info = profile.subscriptionInfo;
  final parts = <String>[];
  if (info != null && info.total > 0) {
    parts.add(
      appLocalizations.shadowTrafficUsed(
        _formatBytes(info.upload + info.download),
        _formatBytes(info.total),
      ),
    );
  }
  if (info?.expireDate case final expire?) {
    parts.add(
      appLocalizations.shadowExpiresOn(
        '${expire.year}-${expire.month.toString().padLeft(2, '0')}-${expire.day.toString().padLeft(2, '0')}',
      ),
    );
  }
  final updated = profile.lastUpdateDate;
  if (parts.isEmpty && updated != null) {
    parts.add(
      appLocalizations.shadowUpdatedAt(
        '${updated.hour.toString().padLeft(2, '0')}:${updated.minute.toString().padLeft(2, '0')}',
      ),
    );
  }
  parts.add(appLocalizations.shadowNodeCount(nodeCount));
  return parts.join(' · ');
}

String _formatBytes(int bytes) {
  if (bytes < 1024) {
    return '$bytes B';
  }
  final units = ['KB', 'MB', 'GB', 'TB'];
  var value = bytes / 1024;
  var unit = 0;
  while (value >= 1024 && unit < units.length - 1) {
    value /= 1024;
    unit++;
  }
  return '${value.toStringAsFixed(value >= 100 ? 0 : 1)} ${units[unit]}';
}

class _DialerHint extends ConsumerWidget {
  const _DialerHint({required this.node, required this.onDismiss});

  final ShadowNodeInfo node;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final own = (ref.watch(customProxiesProvider).value ?? const [])
        .where((proxy) => proxy.id == node.ownId)
        .firstOrNull;
    return DashboardCard(
      child: Row(
        spacing: 12,
        children: [
          GlyphIcon(AppGlyphs.info, size: 24, color: context.colorScheme.error),
          Expanded(
            child: Text(
              context.appLocalizations.shadowDirectFailedTip(node.originalName),
              style: DashboardText.label(context),
            ),
          ),
          if (own != null)
            TextButton(
              onPressed: () =>
                  BaseNavigator.push(context, NodeEditPage(ownProxy: own)),
              child: Text(context.appLocalizations.shadowGoSettings),
            ),
          DashboardIconButton(
            glyph: AppGlyphs.close,
            tooltip: context.appLocalizations.close,
            onPressed: onDismiss,
          ),
        ],
      ),
    );
  }
}

class _CatalogErrorCard extends StatelessWidget {
  const _CatalogErrorCard();

  @override
  Widget build(BuildContext context) {
    return DashboardCard(
      child: Text(
        context.appLocalizations.shadowNodeListLoadFailed,
        style: DashboardText.label(context),
      ),
    );
  }
}

class _EmptyHomeCard extends StatelessWidget {
  const _EmptyHomeCard();

  @override
  Widget build(BuildContext context) {
    return DashboardCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          Text(
            context.appLocalizations.shadowNoNodesYet,
            style: DashboardText.rowTitle(context),
          ),
          Text(
            context.appLocalizations.shadowNoNodesDesc,
            style: DashboardText.label(context),
          ),
          Row(
            spacing: 12,
            children: [
              Expanded(
                child: FilledButton(
                  onPressed: () =>
                      BaseNavigator.push(context, const NodeEditPage()),
                  child: Text(context.appLocalizations.shadowAddNode),
                ),
              ),
              Expanded(
                child: FilledButton(
                  onPressed: () =>
                      BaseNavigator.push(context, const SubscriptionEditPage()),
                  child: Text(context.appLocalizations.shadowAddSubscription),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ControlCard extends ConsumerWidget {
  const _ControlCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appLocalizations = context.appLocalizations;
    final isStart = ref.watch(isStartProvider);
    final catalog = ref.watch(shadowCatalogProvider).value;
    final hasNodes = catalog != null && catalog.allNodes.isNotEmpty;
    final directMode =
        ref.watch(patchClashConfigProvider.select((state) => state.mode)) ==
        Mode.direct;
    return DashboardCard(
      semanticLabel: appLocalizations.status,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            spacing: 12,
            children: [
              GlyphIcon(
                AppGlyphs.nodeGroup,
                size: 24,
                color: directMode
                    ? context.colorScheme.onSurfaceVariant
                    : context.colorScheme.primary,
              ),
              Expanded(
                child: _CurrentNodeName(catalog: catalog, muted: directMode),
              ),
              Transform.scale(
                scale: 1.25,
                child: Switch(
                  value: isStart,
                  semanticLabel: isStart
                      ? appLocalizations.stop
                      : appLocalizations.start,
                  onChanged: hasNodes
                      ? (_) => ref
                            .read(commonActionProvider.notifier)
                            .toggleRunning()
                      : null,
                ),
              ),
            ],
          ),
          const _Hairline(),
          const _GlobalRoutingRow(),
          const _Hairline(),
          _ConnectivityRow(catalog: catalog),
        ],
      ),
    );
  }
}

class _Hairline extends StatelessWidget {
  const _Hairline();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: SizedBox(
        height: 0.5,
        child: ColoredBox(color: context.colorScheme.outlineVariant),
      ),
    );
  }
}

/// The top node is the single selected node, in every routing mode.
/// Direct mode mutes it: egress is direct and the node only stands by.
class _CurrentNodeName extends ConsumerWidget {
  const _CurrentNodeName({required this.catalog, required this.muted});

  final ShadowCatalog? catalog;
  final bool muted;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appLocalizations = context.appLocalizations;
    final leaf = ref.watch(shadowTopNodeNameProvider);
    final display = switch (leaf) {
      null || '' => appLocalizations.nullTip(appLocalizations.server),
      final name => catalog?.byGeneratedName[name]?.originalName ?? name,
    };
    final style = AppTextStyle.title3.of(context, emphasized: true);
    return EmojiText(
      display,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: muted
          ? style.copyWith(color: context.colorScheme.onSurfaceVariant)
          : style,
    );
  }
}

/// 全域路由：配置 (rule), 直連 (direct), 全局 (global). Switching
/// changes only the mihomo mode, never the displayed top node.
class _GlobalRoutingRow extends ConsumerWidget {
  const _GlobalRoutingRow();

  static List<(Mode, String)> _options(AppLocalizations appLocalizations) => [
    (Mode.rule, appLocalizations.shadowModeConfig),
    (Mode.direct, appLocalizations.shadowModeDirect),
    (Mode.global, appLocalizations.shadowModeGlobal),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(
      patchClashConfigProvider.select((state) => state.mode),
    );
    final appLocalizations = context.appLocalizations;
    final options = _options(appLocalizations);
    final current = options
        .where((option) => option.$1 == mode)
        .map((option) => option.$2)
        .firstOrNull;
    return PressRegion(
      onTap: () async {
        final res = await showNestedSheet<Mode>(
          context,
          builder: (_) => SelectionSheet<Mode>(
            title: appLocalizations.shadowGlobalRouting,
            sections: [
              SelectionSection(items: [for (final o in options) o.$1]),
            ],
            labelBuilder: (item) => options.firstWhere((o) => o.$1 == item).$2,
            selectedOf: (_) => mode,
            onSelected: (item) => Navigator.of(context).pop(item),
          ),
        );
        if (res != null && res != mode) {
          ref.read(setupActionProvider.notifier).changeMode(res);
        }
      },
      child: Row(
        spacing: 12,
        children: [
          GlyphIcon(
            AppGlyphs.exchanges,
            size: 24,
            color: context.colorScheme.primary,
          ),
          Expanded(
            child: Text(
              appLocalizations.shadowGlobalRouting,
              style: DashboardText.rowTitle(context),
            ),
          ),
          Text(current ?? '', style: DashboardText.label(context)),
          GlyphIcon(
            AppGlyphs.chevronForward,
            size: 18,
            color: context.colorScheme.onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}

/// Connectivity test: one tap measures the nodes of the sections
/// currently expanded on the home list, and the results land on each
/// row. While a run is in flight the row shows progress; idle, it
/// shows the current node's latest delay.
class _ConnectivityRow extends ConsumerWidget {
  const _ConnectivityRow({required this.catalog});

  final ShadowCatalog? catalog;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expanded = ref.watch(shadowExpandedSectionsProvider);
    final nodes = <ShadowNodeInfo>[
      if (catalog != null && expanded.contains('local')) ...catalog!.own,
      if (catalog != null)
        for (final entry in catalog!.bySubscription.entries)
          if (expanded.contains('sub:${entry.key}')) ...entry.value,
    ];
    final phases = ref.watch(pendingDelayTestsProvider);
    final pendingNames = {
      for (final key in phases.keys) key.split('\u0000').last,
    };
    final pending = nodes
        .where((node) => pendingNames.contains(node.generatedName))
        .length;
    final node = ref.watch(shadowCurrentNodeProvider);
    final delay = node == null
        ? null
        : ref.watch(
            delayProvider(proxyName: node.generatedName, testUrl: null),
          );
    void testAll() {
      if (nodes.isEmpty) {
        dialogs.showBanner(
          context.appLocalizations.shadowExpandSectionFirst,
          level: BannerLevel.error,
        );
        return;
      }
      ref.read(proxiesActionProvider.notifier).delayTest([
        for (final target in nodes)
          Proxy(name: target.generatedName, type: target.type),
      ]);
    }

    return PressRegion(
      onTap: testAll,
      child: Row(
        spacing: 12,
        children: [
          GlyphIcon(
            AppGlyphs.speed,
            size: 24,
            color: context.colorScheme.primary,
          ),
          Expanded(
            child: Text(
              context.appLocalizations.shadowConnectivityTest,
              style: DashboardText.rowTitle(context),
            ),
          ),
          if (pending > 0)
            Row(
              key: const ValueKey('shadow-connectivity-testing'),
              spacing: 8,
              mainAxisSize: MainAxisSize.min,
              children: [
                const ActivityIndicator(size: 20),
                Text(
                  '${nodes.length - pending}/${nodes.length}',
                  style: DashboardText.label(context),
                ),
              ],
            )
          else if (delay != null)
            Text(
              delay > 0 ? '${delay}ms' : context.appLocalizations.shadowTimeout,
              maxLines: 1,
              style: AppTextStyle.subheadline
                  .of(context, emphasized: true)
                  .copyWith(color: context.colorScheme.delayColor(delay)),
            )
          else
            DashboardIconButton(
              glyph: AppGlyphs.bolt,
              tooltip: context.appLocalizations.delayTest,
              onPressed: testAll,
            ),
        ],
      ),
    );
  }
}

/// A node's delay in Shadowrocket's form: green ms, red 超時， tap to
/// test. The Core dials through the node's chain, so a chained node
/// measures the whole path.
class _DelayValue extends ConsumerWidget {
  const _DelayValue({required this.proxy});

  final Proxy proxy;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appLocalizations = context.appLocalizations;
    final delay = ref.watch(
      delayProvider(proxyName: proxy.name, testUrl: null),
    );
    final phase = ref.watch(
      delayTestPhaseProvider(proxyName: proxy.name, testUrl: null),
    );
    void test() =>
        ref.read(proxiesActionProvider.notifier).proxyDelayTest(proxy);
    return switch (phase) {
      DelayTestPhase.running => const ActivityIndicator(size: 20),
      DelayTestPhase.queued => GlyphIcon(
        AppGlyphs.clock,
        size: 20,
        color: context.colorScheme.onSurfaceVariant.opacity38,
      ),
      null =>
        delay == null
            ? DashboardIconButton(
                glyph: AppGlyphs.bolt,
                tooltip: appLocalizations.delayTest,
                onPressed: test,
              )
            : PressRegion(
                onTap: test,
                child: Text(
                  delay > 0 ? '${delay}ms' : appLocalizations.shadowTimeout,
                  maxLines: 1,
                  style: AppTextStyle.subheadline
                      .of(context, emphasized: true)
                      .copyWith(color: context.colorScheme.delayColor(delay)),
                ),
              ),
    };
  }
}

class _HomeActions extends ConsumerWidget {
  const _HomeActions();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appLocalizations = context.appLocalizations;
    final sortByDelay = ref.watch(
      shadowDataProvider.select((data) => data.sortByDelay),
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      spacing: 4,
      children: [
        IconButton(
          tooltip: sortByDelay
              ? appLocalizations.shadowCancelSortByDelay
              : appLocalizations.shadowSortByDelay,
          onPressed: () => ref
              .read(shadowActionProvider.notifier)
              .setSortByDelay(!sortByDelay),
          icon: GlyphIcon(
            AppGlyphs.sort,
            size: 18,
            color: sortByDelay
                ? context.colorScheme.primary
                : context.colorScheme.onSurfaceVariant,
          ),
        ),
        DashboardIconButton(
          glyph: AppGlyphs.refresh,
          tooltip: appLocalizations.update,
          onPressed: () =>
              ref.read(profilesActionProvider.notifier).updateProfiles(),
        ),
      ],
    );
  }
}

class _SectionCard extends ConsumerWidget {
  const _SectionCard({
    required this.sectionKey,
    required this.title,
    required this.subtitle,
    required this.nodes,
    required this.catalog,
    required this.onNodeTap,
    required this.emptyText,
    this.onRefresh,
    this.onInfo,
  });

  final String sectionKey;
  final String title;
  final String subtitle;
  final List<ShadowNodeInfo> nodes;
  final ShadowCatalog catalog;
  final void Function(ShadowNodeInfo, ShadowCatalog) onNodeTap;
  final String emptyText;
  final VoidCallback? onRefresh;
  final VoidCallback? onInfo;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expanded = ref.watch(
      shadowExpandedSectionsProvider.select(
        (state) => state.contains(sectionKey),
      ),
    );
    final appLocalizations = context.appLocalizations;
    return DashboardCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PressRegion(
            onTap: () => ref
                .read(shadowExpandedSectionsProvider.notifier)
                .toggle(sectionKey),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
              child: Row(
                spacing: 8,
                children: [
                  AnimatedRotation(
                    turns: expanded ? 0.25 : 0,
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeInOut,
                    child: GlyphIcon(
                      AppGlyphs.chevronForward,
                      size: 18,
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        EmojiText(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: DashboardText.rowTitle(context),
                        ),
                        Text(
                          subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: DashboardText.label(context),
                        ),
                      ],
                    ),
                  ),
                  if (onRefresh != null)
                    DashboardIconButton(
                      glyph: AppGlyphs.refresh,
                      tooltip: appLocalizations.update,
                      onPressed: onRefresh,
                    ),
                  if (onInfo != null)
                    DashboardIconButton(
                      glyph: AppGlyphs.info,
                      tooltip: appLocalizations.edit,
                      onPressed: onInfo,
                    ),
                ],
              ),
            ),
          ),
          _AnimatedSectionBody(
            expanded: expanded,
            itemCount: nodes.isEmpty ? 1 : nodes.length,
            itemBuilder: (context, index) {
              if (nodes.isEmpty) {
                return SizedBox(
                  height: _nodeRowHeight,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        emptyText,
                        style: DashboardText.label(context),
                      ),
                    ),
                  ),
                );
              }
              final node = nodes[index];
              return _NodeRow(
                node: node,
                catalog: catalog,
                onTap: () => onNodeTap(node, catalog),
              );
            },
          ),
        ],
      ),
    );
  }
}

/// Height-animated section body. Rows build lazily inside the growing
/// viewport, so a section of hundreds of nodes animates without
/// building them all up front.
class _AnimatedSectionBody extends StatelessWidget {
  const _AnimatedSectionBody({
    required this.expanded,
    required this.itemCount,
    required this.itemBuilder,
  });

  final bool expanded;
  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(end: expanded ? 1 : 0),
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      builder: (context, t, _) {
        final height = itemCount * _nodeRowHeight * t;
        if (height <= 0) {
          return const SizedBox.shrink();
        }
        return SizedBox(
          height: height,
          child: ClipRect(
            child: PrismListView(
              itemCount: itemCount,
              itemExtent: _nodeRowHeight,
              // Zero padding: BoxScrollView otherwise insets by the
              // MediaQuery top padding, pushing rows out of the clip.
              padding: EdgeInsets.zero,
              primary: false,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: itemBuilder,
            ),
          ),
        );
      },
    );
  }
}

class _NodeRow extends ConsumerWidget {
  const _NodeRow({
    required this.node,
    required this.catalog,
    required this.onTap,
  });

  final ShadowNodeInfo node;
  final ShadowCatalog catalog;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(shadowCurrentNodeProvider);
    final selected = current?.ref == node.ref;
    return PressRegion(
      onTap: onTap,
      child: SizedBox(
        height: _nodeRowHeight,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            spacing: 10,
            children: [
              SizedBox(
                width: 10,
                child: selected
                    ? const DecoratedBox(
                        decoration: ShapeDecoration(
                          color: _selectedDotColor,
                          shape: AppShape.full,
                        ),
                        child: SizedBox.square(dimension: 10),
                      )
                    : null,
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    EmojiText(
                      node.originalName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: DashboardText.rowTitle(context),
                    ),
                    _ChainSubtitle(node: node, catalog: catalog),
                  ],
                ),
              ),
              _DelayValue(
                proxy: Proxy(name: node.generatedName, type: node.type),
              ),
              DashboardIconButton(
                glyph: AppGlyphs.info,
                tooltip: context.appLocalizations.edit,
                onPressed: () => _openEditor(context, ref),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openEditor(BuildContext context, WidgetRef ref) {
    if (node.isOwn) {
      final own = (ref.read(customProxiesProvider).value ?? const [])
          .where((proxy) => proxy.id == node.ownId)
          .firstOrNull;
      if (own != null) {
        BaseNavigator.push(context, NodeEditPage(ownProxy: own));
      }
      return;
    }
    BaseNavigator.push(context, NodeEditPage(subscriptionNode: node));
  }
}

/// The chain form Shadowrocket shows under a node: the node's own
/// protocol, then the front's, as in `SOCKS5 / UDP > VLESS`.
class _ChainSubtitle extends ConsumerWidget {
  const _ChainSubtitle({required this.node, required this.catalog});

  final ShadowNodeInfo node;
  final ShadowCatalog catalog;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final own = _protocolLabel(node);
    final dialer = node.dialerName;
    if (dialer == null) {
      return Text(
        node.dialerRef != null
            ? context.appLocalizations.shadowNodeDialerInactive(own)
            : own,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: DashboardText.label(context),
      );
    }
    final frontNode = catalog.byGeneratedName[dialer];
    final frontLeaf = frontNode == null
        ? ref.watch(
            realSelectedProxyStateProvider(dialer).select((s) => s.proxyName),
          )
        : null;
    final frontType =
        frontNode?.type ?? catalog.byGeneratedName[frontLeaf]?.type ?? '';
    final front = frontType.isEmpty ? dialer : frontType.toUpperCase();
    return Text(
      '$own > $front',
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: DashboardText.label(context),
    );
  }

  String _protocolLabel(ShadowNodeInfo node) {
    final type = node.type.toUpperCase();
    final udp = node.definition?['udp'] == true;
    return udp ? '$type / UDP' : type;
  }
}

/// Stops a card's tickers, polls and provider updates out of view, where
/// an update still costs Impeller a frame of the whole screen.
class _OnScreen extends StatefulWidget {
  const _OnScreen({required this.child});

  final Widget child;

  @override
  State<_OnScreen> createState() => _OnScreenState();
}

class _OnScreenState extends State<_OnScreen> {
  bool _onScreen = true;
  bool _checkScheduled = false;
  ScrollPosition? _position;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final position = Scrollable.maybeOf(context)?.position;
    if (position != _position) {
      _position?.removeListener(_scheduleCheck);
      _position = position;
      _position?.addListener(_scheduleCheck);
    }
    _scheduleCheck();
  }

  @override
  void dispose() {
    _position?.removeListener(_scheduleCheck);
    super.dispose();
  }

  void _scheduleCheck() {
    if (_checkScheduled) {
      return;
    }
    _checkScheduled = true;
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _checkScheduled = false;
      if (!mounted) {
        return;
      }
      final renderObject = context.findRenderObject();
      if (renderObject is! RenderBox || !renderObject.hasSize) {
        return;
      }
      final viewport = RenderAbstractViewport.maybeOf(renderObject);
      final reveal = viewport?.getOffsetToReveal(renderObject, 0.0);
      final scrollable = Scrollable.maybeOf(context);
      if (reveal == null || scrollable == null) {
        return;
      }
      final position = scrollable.position;
      // Intersection of the card's scroll span with the viewport's:
      // a center-based reveal misjudges tall cards (and cards at the
      // viewport top) as off-screen and mutes their animations.
      final top = reveal.offset;
      final onScreen =
          top < position.pixels + position.viewportDimension &&
          top + renderObject.size.height > position.pixels;
      if (onScreen != _onScreen) {
        setState(() => _onScreen = onScreen);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Height changes (expand/collapse) move the intersection without
    // a scroll event; recheck after the frame settles.
    _scheduleCheck();
    return TickerMode(enabled: _onScreen, child: widget.child);
  }
}
