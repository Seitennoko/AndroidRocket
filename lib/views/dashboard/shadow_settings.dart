import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/features/form/form.dart';
import 'package:fl_clash/models/models.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:fl_clash/ui/icons/icons.dart';
import 'package:fl_clash/views/config/general.dart';
import 'package:fl_clash/views/dashboard/style.dart';
import 'package:fl_clash/widgets/widgets.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'widgets/card.dart';

/// Writes a general override the way the stock override section
/// does: the value plus its picked key, so the patch applies it.
void _setGeneralOverride(
  WidgetRef ref,
  GeneralOverrideKey key,
  PatchClashConfig Function(PatchClashConfig config) update,
) {
  ref
      .read(patchClashConfigProvider.notifier)
      .update(
        (state) => update(
          state,
        ).copyWith(generalOverrideKeys: {...state.generalOverrideKeys, key}),
      );
}

/// Shadowrocket's 延遲測試方法 page. mihomo times an HTTP request
/// through the proxy; it has no CONNECT-style test, so the method
/// row says so instead of offering a choice that does nothing.
class ShadowDelayTestPage extends ConsumerWidget {
  const ShadowDelayTestPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unifiedDelay = ref.watch(
      patchClashConfigProvider.select((state) => state.unifiedDelay),
    );
    final testUrl = ref.watch(
      patchClashConfigProvider.select((state) => state.testUrl),
    );
    final appLocalizations = context.appLocalizations;
    return Scaffold(
      title: appLocalizations.shadowDelayTest,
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
                  DashboardCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _ValueRow(
                          title: appLocalizations.shadowTestMethod,
                          value: 'HTTP',
                        ),
                        const DelayTestTimeoutItem(),
                        _ToggleRow(
                          title: appLocalizations.shadowUnifiedDelay,
                          value: unifiedDelay,
                          onChanged: (value) => _setGeneralOverride(
                            ref,
                            GeneralOverrideKey.unifiedDelay,
                            (config) => config.copyWith(unifiedDelay: value),
                          ),
                        ),
                        _NavRow(
                          title: appLocalizations.shadowTestUrlLabel,
                          value: testUrl,
                          onTap: () => showFormSheet<void>(
                            context: context,
                            builder: (_) => _TestUrlForm(initial: testUrl),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    appLocalizations.shadowDelayMethodDesc,
                    style: DashboardText.label(context),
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

class _TestUrlForm extends ConsumerStatefulWidget {
  const _TestUrlForm({required this.initial});

  final String initial;

  @override
  ConsumerState<_TestUrlForm> createState() => _TestUrlFormState();
}

class _TestUrlFormState extends ConsumerState<_TestUrlForm> {
  late final _controller = TextEditingController(text: widget.initial);
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() {
    final value = _controller.text.trim();
    if (!value.isUrl) {
      setState(() => _error = context.appLocalizations.shadowInvalidTestUrl);
      return;
    }
    _setGeneralOverride(
      ref,
      GeneralOverrideKey.testUrl,
      (config) => config.copyWith(testUrl: value),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return FormPage(
      title: context.appLocalizations.shadowTestUrlLabel,
      onSave: _save,
      error: _error,
      children: [
        TextFormField(
          controller: _controller,
          autocorrect: false,
          decoration: const InputDecoration(hintText: 'http://…'),
        ),
      ],
    );
  }
}

/// Shadowrocket's TCP page: the one TCP behaviour mihomo exposes
/// as a switch. Keep-alive tuning lives on the 隧道 page.
class ShadowTcpPage extends ConsumerWidget {
  const ShadowTcpPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tcpConcurrent = ref.watch(
      patchClashConfigProvider.select((state) => state.tcpConcurrent),
    );
    final appLocalizations = context.appLocalizations;
    return Scaffold(
      title: 'TCP',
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
                  DashboardCard(
                    child: _ToggleRow(
                      title: appLocalizations.shadowTcpConcurrentDial,
                      value: tcpConcurrent,
                      onChanged: (value) => _setGeneralOverride(
                        ref,
                        GeneralOverrideKey.tcpConcurrent,
                        (config) => config.copyWith(tcpConcurrent: value),
                      ),
                    ),
                  ),
                  Text(
                    appLocalizations.shadowTcpConcurrentDesc,
                    style: DashboardText.label(context),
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

class _ToggleRow extends StatelessWidget {
  const _ToggleRow({
    required this.title,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return PressRegion(
      onTap: () => onChanged(!value),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Expanded(
              child: Text(title, style: DashboardText.rowTitle(context)),
            ),
            Switch(value: value, onChanged: onChanged),
          ],
        ),
      ),
    );
  }
}

class _ValueRow extends StatelessWidget {
  const _ValueRow({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Expanded(child: Text(title, style: DashboardText.rowTitle(context))),
          Text(value, style: DashboardText.label(context)),
        ],
      ),
    );
  }
}

class _NavRow extends StatelessWidget {
  const _NavRow({
    required this.title,
    required this.value,
    required this.onTap,
  });

  final String title;
  final String value;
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
            Flexible(
              child: Text(
                value,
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
