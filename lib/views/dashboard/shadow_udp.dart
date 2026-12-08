import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/features/form/form.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:fl_clash/ui/icons/icons.dart';
import 'package:fl_clash/views/dashboard/layout.dart';
import 'package:fl_clash/views/dashboard/style.dart';
import 'package:fl_clash/widgets/widgets.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'widgets/card.dart';

/// The UDP page: every control maps to a mechanism the Core really
/// runs — forwarding, the STUN block and the port gate become
/// generated rules, the timeout is the TUN `udp-timeout` override.
class ShadowUdpView extends ConsumerWidget {
  const ShadowUdpView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final udp = ref.watch(shadowDataProvider.select((data) => data.udp));
    final action = ref.read(shadowActionProvider.notifier);
    final appLocalizations = context.appLocalizations;
    return Scaffold(
      title: 'UDP',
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
                    spacing: 20,
                    children: [
                      _Section(
                        footnote: appLocalizations.shadowUdpForwardDesc,
                        child: _ToggleRow(
                          title: appLocalizations.shadowEnableForwarding,
                          value: udp.forward,
                          onChanged: (value) => action.setUdpSettings(
                            udp.copyWith(forward: value),
                          ),
                        ),
                      ),
                      _Section(
                        footnote: appLocalizations.shadowBlockStunDesc,
                        child: _ToggleRow(
                          title: appLocalizations.shadowDisableStun,
                          value: udp.blockStun,
                          onChanged: (value) => action.setUdpSettings(
                            udp.copyWith(blockStun: value),
                          ),
                        ),
                      ),
                      _Section(
                        footnote: appLocalizations.shadowAllowedPortsDesc,
                        child: _PortsRow(udp: udp),
                      ),
                      _Section(
                        footnote: appLocalizations.shadowUdpTimeoutDesc,
                        child: const _TimeoutRow(),
                      ),
                      Text(
                        appLocalizations.shadowUdpNodeSupportDesc,
                        style: DashboardText.label(context),
                      ),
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

class _Section extends StatelessWidget {
  const _Section({required this.footnote, required this.child});

  final String footnote;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 6,
      children: [
        DashboardCard(child: child),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Text(footnote, style: DashboardText.label(context)),
        ),
      ],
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
      child: FormRow(
        title: title,
        trailing: Switch(
          value: value,
          semanticLabel: title,
          onChanged: onChanged,
        ),
      ),
    );
  }
}

class _PortsRow extends ConsumerWidget {
  const _PortsRow({required this.udp});

  final ShadowUdpSettings udp;

  Future<void> _edit(BuildContext context, WidgetRef ref) async {
    final result = await showFormSheet<String>(
      context: context,
      builder: (_) => _PortsForm(initial: udp.allowedPorts),
    );
    if (result == null) {
      return;
    }
    await ref
        .read(shadowActionProvider.notifier)
        .setUdpSettings(udp.copyWith(allowedPorts: result));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = udp.allowedPorts.trim();
    final appLocalizations = context.appLocalizations;
    return PressRegion(
      onTap: () => _edit(context, ref),
      child: FormRow(
        title: appLocalizations.shadowAllowedPorts,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 6,
          children: [
            Flexible(
              child: Text(
                value.isEmpty ? appLocalizations.shadowAll : value,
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

class _PortsForm extends StatefulWidget {
  const _PortsForm({required this.initial});

  final String initial;

  @override
  State<_PortsForm> createState() => _PortsFormState();
}

class _PortsFormState extends State<_PortsForm> {
  late final TextEditingController _controller;
  String? _error;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initial);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() {
    final text = _controller.text.trim();
    if (!shadowUdpPortsValid(text)) {
      setState(() => _error = context.appLocalizations.shadowPortsFormatError);
      return;
    }
    Navigator.of(context).pop(text);
  }

  @override
  Widget build(BuildContext context) {
    return FormPage(
      title: context.appLocalizations.shadowAllowedPorts,
      onSave: _save,
      error: _error,
      children: [
        TextFormField(
          controller: _controller,
          autocorrect: false,
          decoration: InputDecoration(
            hintText: context.appLocalizations.shadowPortsHint,
          ),
        ),
      ],
    );
  }
}

class _TimeoutRow extends ConsumerWidget {
  const _TimeoutRow();

  Future<void> _edit(BuildContext context, WidgetRef ref, int current) async {
    final result = await showFormSheet<int>(
      context: context,
      builder: (_) => _TimeoutForm(initial: current),
    );
    if (result == null) {
      return;
    }
    // The patch watcher applies tun overrides; no manual apply here.
    ref
        .read(patchClashConfigProvider.notifier)
        .update(
          (state) => state.copyWith(
            tunOverride: state.tunOverride.copyWith(udpTimeout: result),
            tunOverrideKeys: {
              ...state.tunOverrideKeys,
              TunOverrideKey.udpTimeout,
            },
          ),
        );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final picked = ref.watch(
      patchClashConfigProvider.select(
        (state) => state.tunOverrideKeys.contains(TunOverrideKey.udpTimeout),
      ),
    );
    final value = ref.watch(
      patchClashConfigProvider.select((state) => state.tunOverride.udpTimeout),
    );
    final appLocalizations = context.appLocalizations;
    return PressRegion(
      onTap: () => _edit(context, ref, picked ? value : 30),
      child: FormRow(
        title: appLocalizations.shadowTimeoutLabel,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 6,
          children: [
            Flexible(
              child: Text(
                picked
                    ? appLocalizations.shadowSecondsValue(value)
                    : appLocalizations.shadowCoreDefault,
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

class _TimeoutForm extends StatefulWidget {
  const _TimeoutForm({required this.initial});

  final int initial;

  @override
  State<_TimeoutForm> createState() => _TimeoutFormState();
}

class _TimeoutFormState extends State<_TimeoutForm> {
  late final TextEditingController _controller;
  String? _error;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: '${widget.initial}');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() {
    final value = int.tryParse(_controller.text.trim());
    if (value == null || value < 1 || value > 86400) {
      setState(() => _error = context.appLocalizations.shadowTimeoutRangeError);
      return;
    }
    Navigator.of(context).pop(value);
  }

  @override
  Widget build(BuildContext context) {
    return FormPage(
      title: context.appLocalizations.shadowTimeoutLabel,
      onSave: _save,
      error: _error,
      children: [
        TextFormField(
          controller: _controller,
          keyboardType: TextInputType.number,
          autocorrect: false,
          decoration: InputDecoration(
            suffixText: context.appLocalizations.shadowSecondsUnit,
          ),
        ),
      ],
    );
  }
}
