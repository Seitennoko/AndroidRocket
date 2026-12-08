import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/models/models.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:fl_clash/ui/icons/icons.dart';
import 'package:fl_clash/views/about.dart';
import 'package:fl_clash/views/access.dart';
import 'package:fl_clash/views/backup_and_restore.dart';
import 'package:fl_clash/views/config/general.dart';
import 'package:fl_clash/views/hotkey.dart';
import 'package:fl_clash/widgets/widgets.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'config/advanced.dart';
import 'config/network.dart';
import 'dashboard/shadow_on_demand.dart';
import 'dashboard/style.dart';
import 'dashboard/shadow_settings.dart';
import 'dashboard/shadow_udp.dart';
import 'developer.dart';
import 'disclaimer.dart';
import 'logs.dart';
import 'theme.dart';

class ToolsView extends ConsumerStatefulWidget {
  const ToolsView({super.key});

  @override
  ConsumerState<ToolsView> createState() => _ToolViewState();
}

class _ToolViewState extends ConsumerState<ToolsView> {
  late final ScrollController _controller;

  @override
  void initState() {
    super.initState();
    _controller = sheetScrollController(context);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildNavigationMenuItem(NavigationItem navigationItem) {
    return ListItem.open(
      leading: GlyphIcon(navigationItem.glyph),
      title: Text(navigationItem.label.label),
      widget: navigationItem.builder(context),
      forceFull: navigationItem.modes.contains(NavigationItemMode.moreFull),
    );
  }

  Widget _getOtherList(bool enableDeveloperMode) {
    return generateSection(
      title: context.appLocalizations.other,
      items: [
        const _DisclaimerItem(),
        if (enableDeveloperMode) const _DeveloperItem(),
        const _InfoItem(),
      ],
    );
  }

  Widget _getSettingList() {
    return generateSection(
      title: context.appLocalizations.settings,
      items: [
        const _LocaleItem(),
        const _ThemeItem(),
        if (system.isDesktop) const _HotkeyItem(),
        if (system.isAndroid) const _AccessItem(),
        const _BackupItem(),
        const _AdvancedConfigItem(),
        const _GeneralItem(),
      ],
    );
  }

  /// Shadowrocket's settings grouping: 語言， then 高階 and 隧道
  /// groups whose rows all open real pages. SR rows with no Android
  /// or Core equivalent （小工具、捷徑、Tailscale) are omitted.
  List<Widget> _getShadowLists(bool developerMode) {
    final appLocalizations = context.appLocalizations;
    return [
      generateSection(items: const [_LocaleItem()]),
      generateSection(
        title: appLocalizations.shadowAdvanced,
        items: [
          _ShadowNavItem(
            glyph: AppGlyphs.speed,
            title: appLocalizations.delayTest,
            widget: const ShadowDelayTestPage(),
          ),
          _ShadowNavItem(
            glyph: AppGlyphs.logs,
            title: appLocalizations.logsAndDiagnostics,
            widget: const LogsView(),
          ),
          _ShadowNavItem(
            glyph: AppGlyphs.paintbrush,
            title: appLocalizations.theme,
            widget: const ThemeView(),
          ),
          _ShadowNavItem(
            glyph: AppGlyphs.cloudSync,
            title: appLocalizations.backupAndRestore,
            widget: const BackupAndRestore(),
          ),
        ],
      ),
      generateSection(
        title: appLocalizations.shadowTunnel,
        items: [
          _ShadowNavItem(
            glyph: AppGlyphs.vpn,
            title: appLocalizations.onDemand,
            widget: const ShadowOnDemandPage(),
          ),
          _ShadowNavItem(
            glyph: AppGlyphs.layers,
            title: appLocalizations.network,
            widget: const NetworkListView(),
          ),
          if (system.isAndroid)
            _ShadowNavItem(
              glyph: AppGlyphs.appsList,
              title: appLocalizations.accessControl,
              widget: const AccessView(),
            ),
          const _ShadowNavItem(
            glyph: AppGlyphs.connections,
            title: 'TCP',
            widget: ShadowTcpPage(),
          ),
          const _ShadowNavItem(
            glyph: AppGlyphs.send,
            title: 'UDP',
            widget: ShadowUdpView(),
          ),
        ],
      ),
      generateSection(
        title: context.appLocalizations.other,
        items: [
          const _AdvancedConfigItem(),
          const _GeneralItem(),
          if (system.isDesktop) const _HotkeyItem(),
          const _DisclaimerItem(),
          if (developerMode) const _DeveloperItem(),
          const _InfoItem(),
        ],
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final developerMode = ref.watch(
      appSettingProvider.select((state) => state.developerMode),
    );
    final shadowMode = ref.watch(shadowModeProvider);
    final items = shadowMode
        ? _getShadowLists(developerMode)
        : [
            Consumer(
              builder: (_, ref, _) {
                final state = ref.watch(moreToolsSelectorStateProvider);
                if (state.navigationItems.isEmpty) {
                  return Container();
                }
                return generateSection(
                  items: state.navigationItems.map(_buildNavigationMenuItem),
                );
              },
            ),
            _getSettingList(),
            _getOtherList(developerMode),
          ];
    return Scaffold(
      barBackgroundColor: shadowMode && ViewScope.isMobileOf(context)
          ? shadowBarBlue
          : null,
      title: context.appLocalizations.tools,
      body: Builder(
        builder: (context) => PrismListView(
          key: toolsStoreKey,
          controller: _controller,
          itemCount: items.length,
          itemBuilder: (_, index) => items[index],
          padding: context.listInsets.page(
            top: context.sectionsTopPadding,
            bottom: 20 + context.bottomInset,
          ),
        ),
      ),
    );
  }
}

class _ShadowNavItem extends StatelessWidget {
  const _ShadowNavItem({
    required this.glyph,
    required this.title,
    required this.widget,
  });

  final Glyph glyph;
  final String title;
  final Widget widget;

  @override
  Widget build(BuildContext context) {
    return ListItem.open(
      leading: GlyphIcon(glyph, color: context.colorScheme.primary),
      title: Text(title),
      widget: widget,
    );
  }
}

class _LocaleItem extends ConsumerWidget {
  const _LocaleItem();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(
      appSettingProvider.select((state) => state.locale),
    );
    return ListItem<Locale>.options(
      leading: const GlyphIcon(AppGlyphs.language),
      title: Text(context.appLocalizations.language),
      options: supportedAppLocales,
      onChanged: (Locale locale) {
        ref
            .read(appSettingProvider.notifier)
            .update((state) => state.copyWith(locale: locale.toString()));
      },
      textBuilder: (locale) => locale.label,
      value: resolveAppLocale(locale),
    );
  }
}

class _ThemeItem extends StatelessWidget {
  const _ThemeItem();

  @override
  Widget build(BuildContext context) {
    return ListItem.open(
      leading: const GlyphIcon(AppGlyphs.paintbrush),
      title: Text(context.appLocalizations.theme),
      widget: const ThemeView(),
    );
  }
}

class _BackupItem extends StatelessWidget {
  const _BackupItem();

  @override
  Widget build(BuildContext context) {
    return ListItem.open(
      leading: const GlyphIcon(AppGlyphs.cloudSync),
      title: Text(context.appLocalizations.backupAndRestore),
      widget: const BackupAndRestore(),
    );
  }
}

class _HotkeyItem extends StatelessWidget {
  const _HotkeyItem();

  @override
  Widget build(BuildContext context) {
    return ListItem.open(
      leading: const GlyphIcon(AppGlyphs.keyboard),
      title: Text(context.appLocalizations.hotkeyManagement),
      widget: const HotKeyView(),
    );
  }
}

class _AccessItem extends StatelessWidget {
  const _AccessItem();

  @override
  Widget build(BuildContext context) {
    return ListItem.open(
      leading: const GlyphIcon(AppGlyphs.appsList),
      title: Text(context.appLocalizations.accessControl),
      widget: const AccessView(),
    );
  }
}

class _GeneralItem extends StatelessWidget {
  const _GeneralItem();

  @override
  Widget build(BuildContext context) {
    return ListItem.open(
      leading: const GlyphIcon(AppGlyphs.settings),
      title: Text(context.appLocalizations.general),
      widget: const GeneralView(),
    );
  }
}

class _AdvancedConfigItem extends StatelessWidget {
  const _AdvancedConfigItem();

  @override
  Widget build(BuildContext context) {
    return ListItem.open(
      leading: const GlyphIcon(AppGlyphs.wrench),
      title: Text(context.appLocalizations.advancedConfig),
      widget: const AdvancedConfigView(),
    );
  }
}

class _DisclaimerItem extends StatelessWidget {
  const _DisclaimerItem();

  @override
  Widget build(BuildContext context) {
    return ListItem.open(
      leading: const GlyphIcon(AppGlyphs.gavel),
      title: Text(context.appLocalizations.disclaimer),
      widget: const DisclaimerView(),
    );
  }
}

class _InfoItem extends StatelessWidget {
  const _InfoItem();

  @override
  Widget build(BuildContext context) {
    return ListItem.open(
      leading: const GlyphIcon(AppGlyphs.info),
      title: Text(context.appLocalizations.about),
      widget: const AboutView(),
    );
  }
}

class _DeveloperItem extends StatelessWidget {
  const _DeveloperItem();

  @override
  Widget build(BuildContext context) {
    return ListItem.open(
      leading: const GlyphIcon(AppGlyphs.cpu),
      title: Text(context.appLocalizations.developerMode),
      widget: const DeveloperView(),
    );
  }
}
