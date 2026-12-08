import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/plugins/app.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:fl_clash/ui/icons/icons.dart';
import 'package:fl_clash/views/config/on_demand.dart';
import 'package:fl_clash/views/dashboard/style.dart';
import 'package:fl_clash/widgets/widgets.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'widgets/card.dart';

/// Shadowrocket's 按需求連線 page, mapped to what Android can
/// actually do: the system's Always-on VPN plus Wi-Fi SSID
/// suspension. iOS's NEOnDemandRule triggers (per-domain or
/// per-app auto-connect) have no third-party Android equivalent,
/// so nothing here pretends to offer them.
class ShadowOnDemandPage extends ConsumerWidget {
  const ShadowOnDemandPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ssids = ref.watch(excludeSSIDsProvider);
    final suspended = ref.watch(suspendProvider);
    final appLocalizations = context.appLocalizations;
    return Scaffold(
      title: appLocalizations.shadowOnDemand,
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
                  _Group(
                    title: appLocalizations.shadowAlwaysOn,
                    footnote: appLocalizations.shadowAlwaysOnDesc,
                    children: [
                      _NavRow(
                        title: appLocalizations.shadowSystemVpnSettings,
                        onTap: () => app?.openVpnSettings(),
                      ),
                    ],
                  ),
                  _Group(
                    title: appLocalizations.shadowOnDemand,
                    footnote: appLocalizations.shadowOnDemandDesc,
                    children: [
                      _NavRow(
                        title: appLocalizations.shadowWifiPauseList,
                        value: ssids.isEmpty
                            ? appLocalizations.shadowNotSet
                            : suspended
                            ? appLocalizations.shadowNetworkCountSuspended(
                                ssids.length,
                              )
                            : appLocalizations.shadowNetworkCount(ssids.length),
                        onTap: () =>
                            BaseNavigator.push(context, const OnDemandView()),
                      ),
                    ],
                  ),
                  _Group(
                    title: appLocalizations.shadowPlatformDifferences,
                    footnote: appLocalizations.shadowOnDemandPlatformDesc,
                    children: [],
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

class _Group extends StatelessWidget {
  const _Group({
    required this.title,
    required this.footnote,
    required this.children,
  });

  final String title;
  final String footnote;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Text(title, style: DashboardText.label(context)),
        ),
        if (children.isNotEmpty)
          DashboardCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: children,
            ),
          ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Text(footnote, style: DashboardText.label(context)),
        ),
      ],
    );
  }
}

class _NavRow extends StatelessWidget {
  const _NavRow({required this.title, this.value, required this.onTap});

  final String title;
  final String? value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressRegion(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Expanded(
              child: Text(title, style: DashboardText.rowTitle(context)),
            ),
            if (value case final value?)
              Text(value, style: DashboardText.label(context)),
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
