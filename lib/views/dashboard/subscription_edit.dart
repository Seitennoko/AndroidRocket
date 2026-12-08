import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/features/form/form.dart';
import 'package:fl_clash/models/models.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:fl_clash/ui/icons/icons.dart';
import 'package:fl_clash/widgets/widgets.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

const _updateIntervals = <Duration?>[
  null,
  Duration(hours: 1),
  Duration(hours: 3),
  Duration(hours: 6),
  Duration(hours: 12),
  Duration(hours: 24),
];

/// Shadowrocket's subscription edit page: type Subscribe, the fetch
/// options, and the node options folded into the provider layer.
/// Adding goes through the same form with [profile] null.
class SubscriptionEditPage extends ConsumerStatefulWidget {
  const SubscriptionEditPage({super.key, this.profile});

  final Profile? profile;

  @override
  ConsumerState<SubscriptionEditPage> createState() =>
      _SubscriptionEditPageState();
}

class _SubscriptionEditPageState extends ConsumerState<SubscriptionEditPage> {
  final _urlController = TextEditingController();
  final _labelController = TextEditingController();
  final _maxNodesController = TextEditingController();
  final _userAgentController = TextEditingController();
  final _passwordController = TextEditingController();
  final _filterController = TextEditingController();

  ShadowTriState _udp = ShadowTriState.unset;
  ShadowTriState _skipCertVerify = ShadowTriState.unset;
  ShadowTriState _tfo = ShadowTriState.unset;
  Duration? _autoUpdateDuration;
  bool _saving = false;
  bool _updating = false;

  bool get _isNew => widget.profile == null;

  @override
  void initState() {
    super.initState();
    final profile = widget.profile;
    if (profile == null) {
      _autoUpdateDuration = const Duration(hours: 24);
      return;
    }
    _urlController.text = profile.url;
    _labelController.text = profile.label;
    _autoUpdateDuration = profile.autoUpdate
        ? profile.autoUpdateDuration
        : null;
    final settings =
        ref.read(shadowDataProvider).settings[profile.id] ??
        const SubscriptionSettings();
    _udp = settings.udp;
    _skipCertVerify = settings.skipCertVerify;
    _tfo = settings.tfo;
    _maxNodesController.text = settings.maxNodes?.toString() ?? '';
    _userAgentController.text = settings.userAgent;
    _passwordController.text = settings.password;
    _filterController.text = settings.filter;
  }

  @override
  void dispose() {
    _urlController.dispose();
    _labelController.dispose();
    _maxNodesController.dispose();
    _userAgentController.dispose();
    _passwordController.dispose();
    _filterController.dispose();
    super.dispose();
  }

  SubscriptionSettings get _settings => SubscriptionSettings(
    udp: _udp,
    skipCertVerify: _skipCertVerify,
    tfo: _tfo,
    maxNodes: int.tryParse(_maxNodesController.text.trim()),
    userAgent: _userAgentController.text.trim(),
    password: _passwordController.text,
    filter: _filterController.text.trim(),
  );

  String? _validate() {
    final appLocalizations = context.appLocalizations;
    final url = _urlController.text.trim();
    if (url.isEmpty) {
      return appLocalizations.shadowUrlRequired;
    }
    final uri = Uri.tryParse(url);
    if (uri == null || !uri.hasScheme || uri.host.isEmpty) {
      return appLocalizations.shadowUrlInvalid;
    }
    final maxNodes = _maxNodesController.text.trim();
    if (maxNodes.isNotEmpty) {
      final parsed = int.tryParse(maxNodes);
      if (parsed == null || parsed <= 0) {
        return appLocalizations.shadowMaxMustPositive;
      }
    }
    return null;
  }

  String get _label {
    final label = _labelController.text.trim();
    if (label.isNotEmpty) {
      return label;
    }
    final host = Uri.tryParse(_urlController.text.trim())?.host ?? '';
    return host.isEmpty
        ? context.appLocalizations.shadowSubscriptionFallbackName
        : host;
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
    final action = ref.read(shadowActionProvider.notifier);
    if (_isNew) {
      final addError = await action.addSubscription(
        url: _urlController.text.trim(),
        label: _label,
        settings: _settings,
        autoUpdateDuration: _autoUpdateDuration,
      );
      if (!mounted) {
        return;
      }
      if (addError != null) {
        dialogs.showBanner(
          context.appLocalizations.shadowSubscriptionAddedUpdateFailed(
            addError,
          ),
          level: BannerLevel.error,
        );
      }
      Navigator.of(context).pop();
      return;
    }
    final profile = widget.profile!;
    final urlChanged = profile.url != _urlController.text.trim();
    final updated = profile.copyWith(
      url: _urlController.text.trim(),
      label: _label,
      autoUpdate: _autoUpdateDuration != null,
      autoUpdateDuration: _autoUpdateDuration ?? profile.autoUpdateDuration,
    );
    ref.read(profilesProvider.notifier).put(updated);
    await action.setSubscriptionSettings(profile.id, _settings);
    if (urlChanged) {
      await _updateNow(updated, popAfter: true);
      return;
    }
    ref
        .read(setupActionProvider.notifier)
        .applyProfileDebounce(force: true, silence: true);
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  Future<void> _updateNow(Profile profile, {bool popAfter = false}) async {
    if (_updating) {
      return;
    }
    setState(() => _updating = true);
    try {
      await ref
          .read(profilesActionProvider.notifier)
          .updateProfile(profile, showLoading: true);
      if (mounted) {
        dialogs.showBanner(context.appLocalizations.shadowSubscriptionUpdated);
      }
    } catch (e) {
      if (mounted) {
        dialogs.showBanner(
          context.appLocalizations.shadowUpdateFailed('$e'),
          level: BannerLevel.error,
        );
      }
    } finally {
      if (mounted) {
        setState(() => _updating = false);
        if (popAfter) {
          Navigator.of(context).pop();
        }
      }
    }
  }

  Future<void> _delete() async {
    final profile = widget.profile;
    if (profile == null) {
      return;
    }
    final confirmed = await dialogs.showMessage(
      message: TextSpan(
        text: context.appLocalizations.shadowDeleteSubscriptionConfirm(
          profile.realLabel,
        ),
      ),
    );
    if (confirmed != true || !mounted) {
      return;
    }
    setState(() => _saving = true);
    await ref
        .read(shadowActionProvider.notifier)
        .deleteSubscription(profile.id);
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  Future<void> _share() async {
    await dialogs.copy(_urlController.text.trim());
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

  Widget _textRow(
    String title,
    TextEditingController controller, {
    String? hint,
    TextInputType? keyboardType,
    bool secret = false,
    int? maxLength,
  }) {
    final formatters = maxLength == null
        ? null
        : [LengthLimitingTextInputFormatter(maxLength)];
    return FormRow(
      title: title,
      trailing: secret
          ? FormRowSecretTextField(
              controller: controller,
              hintText: hint,
              inputFormatters: formatters,
            )
          : FormRowTextField(
              controller: controller,
              hintText: hint,
              keyboardType: keyboardType,
              autocorrect: false,
              inputFormatters: formatters,
            ),
    );
  }

  Widget _triStateRow(
    String title,
    ShadowTriState value,
    ValueChanged<ShadowTriState> onChanged,
  ) {
    return FormRow(
      title: title,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 4,
        children: [
          Text(switch (value) {
            ShadowTriState.unset => context.appLocalizations.shadowTriDefault,
            ShadowTriState.on => context.appLocalizations.shadowTriOn,
            ShadowTriState.off => context.appLocalizations.shadowOff,
          }),
          const GlyphIcon(AppGlyphs.chevronForward, size: 16),
        ],
      ),
      onPressed: () async {
        final res = await showNestedSheet<ShadowTriState>(
          context,
          builder: (_) => SelectionSheet<ShadowTriState>(
            title: title,
            sections: [
              const SelectionSection(
                items: [
                  ShadowTriState.unset,
                  ShadowTriState.on,
                  ShadowTriState.off,
                ],
              ),
            ],
            labelBuilder: (item) => switch (item) {
              ShadowTriState.unset => context.appLocalizations.shadowTriDefault,
              ShadowTriState.on => context.appLocalizations.shadowTriOn,
              ShadowTriState.off => context.appLocalizations.shadowOff,
            },
            selectedOf: (_) => value,
            onSelected: (item) => Navigator.of(context).pop(item),
          ),
        );
        if (res != null && mounted) {
          onChanged(res);
        }
      },
    );
  }

  Widget _intervalRow() {
    final appLocalizations = context.appLocalizations;
    String intervalLabel(Duration? duration) => duration == null
        ? appLocalizations.shadowOff
        : appLocalizations.shadowEveryHours(duration.inHours);
    return FormRow(
      title: appLocalizations.shadowAutoUpdate,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 4,
        children: [
          Text(intervalLabel(_autoUpdateDuration)),
          const GlyphIcon(AppGlyphs.chevronForward, size: 16),
        ],
      ),
      onPressed: () async {
        final res = await showNestedSheet<Duration?>(
          context,
          builder: (_) => SelectionSheet<Duration?>(
            title: appLocalizations.shadowAutoUpdate,
            sections: [const SelectionSection(items: _updateIntervals)],
            labelBuilder: intervalLabel,
            selectedOf: (_) => _autoUpdateDuration,
            onSelected: (item) => Navigator.of(context).pop(item),
          ),
        );
        if (mounted) {
          setState(() => _autoUpdateDuration = res);
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = context.appLocalizations;
    final profile = widget.profile;
    final catalog = ref.watch(shadowCatalogProvider).value;
    final nodeCount = profile == null
        ? null
        : catalog?.bySubscription[profile.id]?.length;
    return Scaffold(
      title: appLocalizations.shadowEditServer,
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
                      title: appLocalizations.shadowType,
                      trailing: const Text('Subscribe'),
                    ),
                  ]),
                  _section([
                    _textRow('URL', _urlController, hint: 'https://…'),
                    _triStateRow(
                      appLocalizations.shadowUdpForward,
                      _udp,
                      (value) => setState(() => _udp = value),
                    ),
                    _triStateRow(
                      appLocalizations.shadowAllowInsecure,
                      _skipCertVerify,
                      (value) => setState(() => _skipCertVerify = value),
                    ),
                    _triStateRow(
                      appLocalizations.shadowTcpFastOpen,
                      _tfo,
                      (value) => setState(() => _tfo = value),
                    ),
                    FormRow(
                      title: appLocalizations.shadowMaxNodes,
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 4,
                        children: [
                          SizedBox(
                            width: 96,
                            child: FormRowTextField(
                              controller: _maxNodesController,
                              hintText: appLocalizations.shadowOptional,
                              keyboardType: TextInputType.number,
                              autocorrect: false,
                            ),
                          ),
                          IconButton(
                            tooltip: appLocalizations.shadowMaxNodesHint,
                            padding: EdgeInsets.zero,
                            iconSize: 18,
                            onPressed: () => dialogs.showMessage(
                              message: TextSpan(
                                text: appLocalizations.shadowMaxNodesDesc,
                              ),
                            ),
                            icon: const GlyphIcon(AppGlyphs.info, size: 18),
                          ),
                        ],
                      ),
                    ),
                    _textRow(
                      appLocalizations.shadowUserAgent,
                      _userAgentController,
                      hint: appLocalizations.shadowOptional,
                    ),
                    _textRow(
                      appLocalizations.shadowPassword,
                      _passwordController,
                      hint: appLocalizations.shadowOptional,
                      secret: true,
                      maxLength: 128,
                    ),
                    _textRow(
                      appLocalizations.shadowFilter,
                      _filterController,
                      hint: appLocalizations.shadowFilterHintKeywords,
                    ),
                    _textRow(
                      appLocalizations.shadowRemark,
                      _labelController,
                      hint: appLocalizations.shadowOptional,
                    ),
                    _intervalRow(),
                  ]),
                  Text(
                    appLocalizations.shadowSubscriptionOptionsDesc,
                    style: AppTextStyle.footnote
                        .of(context)
                        .copyWith(color: context.colorScheme.onSurfaceVariant),
                  ),
                  if (profile != null)
                    _section([
                      FormRow(
                        title: appLocalizations.shadowNodeCountLabel,
                        trailing: Text('${nodeCount ?? '—'}'),
                      ),
                      FormRow(
                        title: appLocalizations.shadowTraffic,
                        trailing: Text(_trafficText(profile)),
                      ),
                      FormRow(
                        title: appLocalizations.shadowExpiry,
                        trailing: Text(_expiryText(profile)),
                      ),
                      FormRow(
                        title: appLocalizations.shadowLastUpdated,
                        trailing: Text(_updatedText(profile)),
                      ),
                    ]),
                  _section([
                    if (profile != null)
                      FormRow(
                        title: appLocalizations.shadowUpdateNow,
                        trailing: _updating
                            ? const ActivityIndicator(size: 18)
                            : const GlyphIcon(AppGlyphs.chevronForward),
                        onPressed: _updating ? null : () => _updateNow(profile),
                      ),
                    FormRow(
                      title: appLocalizations.shadowShareServer,
                      trailing: const GlyphIcon(AppGlyphs.chevronForward),
                      onPressed: _share,
                    ),
                    if (profile != null)
                      FormRow(
                        title: appLocalizations.shadowDeleteSubscription,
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

  String _trafficText(Profile profile) {
    final info = profile.subscriptionInfo;
    if (info == null || info.total <= 0) {
      return '—';
    }
    return '${_bytes(info.upload + info.download)} / ${_bytes(info.total)}';
  }

  String _expiryText(Profile profile) {
    final expire = profile.subscriptionInfo?.expireDate;
    if (expire == null) {
      return '—';
    }
    return '${expire.year}-${expire.month.toString().padLeft(2, '0')}-${expire.day.toString().padLeft(2, '0')}';
  }

  String _updatedText(Profile profile) {
    final updated = profile.lastUpdateDate;
    if (updated == null) {
      return context.appLocalizations.shadowNeverUpdated;
    }
    return '${updated.year}-${updated.month.toString().padLeft(2, '0')}-${updated.day.toString().padLeft(2, '0')} '
        '${updated.hour.toString().padLeft(2, '0')}:${updated.minute.toString().padLeft(2, '0')}';
  }

  String _bytes(int bytes) {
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
}
