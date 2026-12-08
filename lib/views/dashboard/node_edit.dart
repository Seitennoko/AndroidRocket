import 'dart:async';
import 'dart:io';

import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/features/form/form.dart';
import 'package:fl_clash/models/models.dart';
import 'package:fl_clash/plugins/app.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:fl_clash/ui/icons/icons.dart';
import 'package:fl_clash/views/dashboard/subscription_edit.dart';
import 'package:fl_clash/widgets/widgets.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

const _nodeTypes = [
  'socks5',
  'http',
  'ss',
  'vmess',
  'vless',
  'trojan',
  'hysteria2',
  'tuic',
];

const _subscribeType = 'Subscribe';

const _ssCiphers = [
  'aes-128-gcm',
  'aes-192-gcm',
  'aes-256-gcm',
  'chacha20-ietf-poly1305',
  'xchacha20-ietf-poly1305',
  '2022-blake3-aes-128-gcm',
  '2022-blake3-aes-256-gcm',
  'none',
];

const _vmessCiphers = ['auto', 'aes-128-gcm', 'chacha20-poly1305', 'none'];

/// Shadowrocket's 編輯伺服器 page. Own nodes edit their stored
/// definition; subscription nodes stay read-only apart from 代理通過.
/// Adding offers Subscribe alongside the node types, which opens the
/// subscription form instead.
class NodeEditPage extends ConsumerStatefulWidget {
  const NodeEditPage({super.key, this.ownProxy, this.subscriptionNode});

  /// The own node being edited; null with [subscriptionNode] null adds one.
  final CustomProxy? ownProxy;

  /// A subscription node shown read-only; its 代理通過 stays editable.
  final ShadowNodeInfo? subscriptionNode;

  @override
  ConsumerState<NodeEditPage> createState() => _NodeEditPageState();
}

class _NodeEditPageState extends ConsumerState<NodeEditPage> {
  final _nameController = TextEditingController();
  final _serverController = TextEditingController();
  final _portController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _pluginController = TextEditingController();
  final _pluginOptsController = TextEditingController();
  final _linkController = TextEditingController();

  String _type = 'socks5';
  String _cipher = _ssCiphers.first;
  bool _tfo = false;
  bool _udp = true;
  String _frontRef = '';
  bool _saving = false;
  String? _formError;
  String? _serverFlag;
  Timer? _flagTimer;

  bool get _readOnly => widget.subscriptionNode != null;

  bool get _isNew => widget.ownProxy == null && !_readOnly;

  String get _nodeRef => switch (widget.subscriptionNode) {
    final node? => node.ref,
    null => widget.ownProxy == null ? '' : shadowOwnRef(widget.ownProxy!.id),
  };

  @override
  void initState() {
    super.initState();
    _serverController.addListener(_scheduleFlagLookup);
    final node = widget.subscriptionNode;
    if (node != null) {
      _fillFromDefinition(node.definition ?? const {});
      _nameController.text = node.originalName;
      _frontRef = node.dialerRef ?? '';
      _scheduleFlagLookup();
      return;
    }
    _fillFromDefinition(widget.ownProxy?.definition ?? const {});
    final own = widget.ownProxy;
    if (own != null) {
      _frontRef = ref.read(shadowDataProvider).ownDialers[own.id] ?? '';
    }
    _scheduleFlagLookup();
  }

  void _scheduleFlagLookup() {
    _flagTimer?.cancel();
    _flagTimer = Timer(const Duration(milliseconds: 600), _lookupFlag);
  }

  Future<void> _lookupFlag() async {
    final server = _serverController.text.trim();
    if (server.isEmpty) {
      if (mounted && _serverFlag != null) {
        setState(() => _serverFlag = null);
      }
      return;
    }
    final index = await geoCountryIndex(await appPath.homeDirPath);
    if (index == null) {
      return;
    }
    var ip = parseIpLiteral(server);
    if (ip == null) {
      try {
        final addresses = await InternetAddress.lookup(
          server,
        ).timeout(const Duration(seconds: 3));
        ip = addresses.firstOrNull?.rawAddress;
      } catch (_) {
        ip = null;
      }
    }
    if (!mounted || _serverController.text.trim() != server) {
      return;
    }
    final country = ip == null ? null : index.countryOf(ip);
    setState(() => _serverFlag = country == null ? null : flagEmojiOf(country));
  }

  @override
  void dispose() {
    _flagTimer?.cancel();
    _serverController.removeListener(_scheduleFlagLookup);
    _nameController.dispose();
    _serverController.dispose();
    _portController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    _pluginController.dispose();
    _pluginOptsController.dispose();
    _linkController.dispose();
    super.dispose();
  }

  void _fillFromDefinition(Map<String, dynamic> definition) {
    String text(String key) => definition[key]?.toString() ?? '';
    _nameController.text = text('name');
    _serverController.text = text('server');
    _portController.text = text('port');
    _usernameController.text = text('username').isNotEmpty
        ? text('username')
        : text('uuid');
    _passwordController.text = text('password');
    _pluginController.text = text('plugin');
    _pluginOptsController.text = switch (definition['plugin-opts']) {
      final Map opts =>
        opts.entries.map((entry) => '${entry.key}=${entry.value}').join(';'),
      final Object value => value.toString(),
      null => '',
    };
    final type = text('type');
    if (_nodeTypes.contains(type)) {
      _type = type;
    }
    final cipher = text('cipher');
    if (cipher.isNotEmpty) {
      _cipher = cipher;
    }
    _tfo = definition['tfo'] == true;
    _udp = definition['udp'] != false;
  }

  bool get _usesUuid => _type == 'vmess' || _type == 'vless' || _type == 'tuic';

  bool get _usesUsername => _type == 'socks5' || _type == 'http' || _usesUuid;

  bool get _usesPassword => _type != 'vless';

  bool get _usesCipher => _type == 'ss' || _type == 'vmess';

  List<String> get _ciphers => _type == 'vmess' ? _vmessCiphers : _ssCiphers;

  Map<String, dynamic> _definition() {
    final definition = <String, dynamic>{
      ...?widget.ownProxy?.definition,
      'name': _nameController.text.trim(),
      'type': _type,
      'server': _serverController.text.trim(),
      'port': int.tryParse(_portController.text.trim()) ?? 0,
    };
    for (final key in const [
      'username',
      'uuid',
      'password',
      'cipher',
      'plugin',
      'plugin-opts',
      'alterId',
      'tfo',
      'udp',
      'dialer-proxy',
    ]) {
      definition.remove(key);
    }
    if (_usesUuid) {
      definition['uuid'] = _usernameController.text.trim();
      if (_type == 'vmess') {
        definition['alterId'] = 0;
      }
    } else if (_usesUsername && _usernameController.text.trim().isNotEmpty) {
      definition['username'] = _usernameController.text.trim();
    }
    if (_usesPassword && _passwordController.text.isNotEmpty) {
      definition['password'] = _passwordController.text;
    }
    if (_usesCipher) {
      definition['cipher'] = _cipher;
    }
    if (_type == 'ss' && _pluginController.text.trim().isNotEmpty) {
      definition['plugin'] = _pluginController.text.trim();
      final opts = _pluginOptsController.text.trim();
      if (opts.isNotEmpty) {
        definition['plugin-opts'] = {
          for (final pair in opts.split(';'))
            if (pair.contains('='))
              pair.split('=').first.trim(): pair.split('=').last.trim(),
        };
      }
    }
    if (_tfo) {
      definition['tfo'] = true;
    }
    definition['udp'] = _udp;
    return definition;
  }

  String? _validate() {
    final appLocalizations = context.appLocalizations;
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      return appLocalizations.shadowRemarkRequired;
    }
    if (_serverController.text.trim().isEmpty) {
      return appLocalizations.shadowAddressRequired;
    }
    final port = int.tryParse(_portController.text.trim());
    if (port == null || port < 1 || port > 65535) {
      return appLocalizations.shadowPortRange;
    }
    if (_usesUuid && _usernameController.text.trim().isEmpty) {
      return appLocalizations.shadowUuidRequired;
    }
    if ((_type == 'ss' || _type == 'trojan' || _type == 'hysteria2') &&
        _passwordController.text.isEmpty) {
      return appLocalizations.shadowPasswordRequired;
    }
    // Typed fallback: an untyped `const []` makes the loop variable
    // dynamic, and the `name` extension getter then throws.
    final taken = <String>{
      for (final proxy
          in ref.read(customProxiesProvider).value ?? const <CustomProxy>[])
        if (proxy.id != widget.ownProxy?.id) proxy.name,
    };
    if (taken.contains(name)) {
      return appLocalizations.shadowNodeNameExists;
    }
    return null;
  }

  void _showError(String message) {
    if (mounted) {
      setState(() => _formError = message);
    }
    dialogs.showBanner(message, level: BannerLevel.error);
  }

  Future<void> _save() async {
    if (_saving) {
      return;
    }
    final appLocalizations = context.appLocalizations;
    final action = ref.read(shadowActionProvider.notifier);
    final node = widget.subscriptionNode;
    if (node == null) {
      final error = _validate();
      if (error != null) {
        _showError(error);
        return;
      }
    }
    setState(() {
      _saving = true;
      _formError = null;
    });
    try {
      if (node != null) {
        await action.setNodeDialer(
          node.subscriptionId!,
          node.originalName,
          _frontRef.isEmpty ? null : _frontRef,
        );
      } else {
        final proxy = CustomProxy.fromDefinition(
          _definition(),
          id: widget.ownProxy?.id,
        );
        ref.read(customProxiesProvider.notifier).put(proxy);
        await action.setOwnDialer(
          proxy.id,
          _frontRef.isEmpty ? null : _frontRef,
        );
      }
      if (mounted) {
        Navigator.of(context).pop();
      }
    } catch (error) {
      _showError(appLocalizations.shadowSaveFailed('$error'));
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  Future<void> _delete() async {
    final appLocalizations = context.appLocalizations;
    final own = widget.ownProxy;
    if (own == null) {
      return;
    }
    final confirmed = await dialogs.showMessage(
      message: TextSpan(
        text: appLocalizations.shadowDeleteNodeConfirm(own.name),
      ),
    );
    if (confirmed != true || !mounted) {
      return;
    }
    setState(() => _saving = true);
    try {
      await ref.read(shadowActionProvider.notifier).deleteOwnNode(own.id);
      if (mounted) {
        Navigator.of(context).pop();
      }
    } catch (error) {
      _showError(appLocalizations.shadowDeleteFailed('$error'));
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  Future<void> _parseLink() async {
    final appLocalizations = context.appLocalizations;
    final link = _linkController.text.trim();
    if (link.isEmpty) {
      return;
    }
    final decoded = await ref.read(coreHandlerProvider).decodeShareLinks([
      link,
    ]);
    final definition = decoded.firstOrNull?.firstOrNull;
    if (definition == null || !mounted) {
      dialogs.showBanner(
        appLocalizations.shadowParseLinkFailed,
        level: BannerLevel.error,
      );
      return;
    }
    setState(() => _fillFromDefinition(definition));
  }

  Future<String?> _shareLink() async {
    final appLocalizations = context.appLocalizations;
    final links = await ref.read(coreHandlerProvider).encodeShareLinks([
      _definition(),
    ]);
    final link = links.firstOrNull;
    if (link == null || link.isEmpty) {
      dialogs.showBanner(
        appLocalizations.shadowShareLinkUnavailable,
        level: BannerLevel.error,
      );
      return null;
    }
    return link;
  }

  Future<void> _copyUrl() async {
    final link = await _shareLink();
    if (link != null) {
      await dialogs.copy(link);
    }
  }

  Future<void> _shareUrl() async {
    final link = await _shareLink();
    if (link == null) {
      return;
    }
    final shared = await app?.shareText(link);
    if (shared != true) {
      await dialogs.copy(link);
    }
  }

  String _frontLabel(ShadowCatalog? catalog) {
    if (_frontRef.isEmpty) {
      return context.appLocalizations.none;
    }
    return shadowRefLabel(ref, _frontRef, catalog);
  }

  Future<void> _pickFront() async {
    final catalog = await ref.read(shadowCatalogProvider.future);
    if (!mounted) {
      return;
    }
    final data = ref.read(shadowDataProvider);
    bool loopsBack(String candidateRef) {
      if (candidateRef == _nodeRef) {
        return true;
      }
      var current = candidateRef;
      for (var depth = 0; depth < 8; depth++) {
        final node = catalog.nodeByRef(current);
        final next = node?.dialerRef;
        if (next == null) {
          return false;
        }
        if (next == _nodeRef) {
          return true;
        }
        current = next;
      }
      return false;
    }

    final groupRefs = <String>[
      for (final group in data.groups)
        if (catalog.groupNames.containsKey(group.id)) shadowGroupRef(group.id),
    ];
    final subscriptionRefs = <String>[
      for (final id in catalog.subGroupNames.keys) shadowSubscriptionRef(id),
    ];
    final nodeRefs = <String>[
      for (final node in catalog.allNodes)
        if (!loopsBack(node.ref)) node.ref,
    ];
    final res = await showNestedSheet<String>(
      context,
      builder: (_) => SelectionSheet<String>(
        title: context.appLocalizations.shadowDialerProxy,
        sections: [
          const SelectionSection(items: ['']),
          if (groupRefs.isNotEmpty)
            SelectionSection(
              label: context.appLocalizations.proxyGroup,
              items: groupRefs,
            ),
          if (subscriptionRefs.isNotEmpty)
            SelectionSection(
              label: context.appLocalizations.shadowSubscription,
              items: subscriptionRefs,
            ),
          SelectionSection(
            label: context.appLocalizations.shadowNode,
            items: nodeRefs,
          ),
        ],
        labelBuilder: (item) => item.isEmpty
            ? context.appLocalizations.none
            : shadowRefLabel(ref, item, catalog),
        selectedOf: (_) => _frontRef,
        onSelected: (item) => Navigator.of(context).pop(item),
      ),
    );
    if (res != null && mounted) {
      setState(() => _frontRef = res);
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

  Widget _serverRow(String title) {
    final flag = _serverFlag;
    if (_readOnly) {
      return FormRow(
        title: title,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 6,
          children: [
            Text(_serverController.text.isEmpty ? '—' : _serverController.text),
            if (flag != null) EmojiText(flag),
          ],
        ),
      );
    }
    return FormRow(
      title: title,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 6,
        children: [
          SizedBox(
            width: 200,
            child: FormRowTextField(
              controller: _serverController,
              autocorrect: false,
            ),
          ),
          if (flag != null) EmojiText(flag),
        ],
      ),
    );
  }

  Widget _textRow(
    String title,
    TextEditingController controller, {
    String? hint,
    TextInputType? keyboardType,
    bool secret = false,
  }) {
    if (_readOnly) {
      final value = secret
          ? (controller.text.isEmpty ? '—' : '••••••')
          : (controller.text.isEmpty ? '—' : controller.text);
      return FormRow(title: title, trailing: Text(value));
    }
    return FormRow(
      title: title,
      trailing: secret
          ? FormRowSecretTextField(controller: controller, hintText: hint)
          : FormRowTextField(
              controller: controller,
              hintText: hint,
              keyboardType: keyboardType,
              autocorrect: false,
            ),
    );
  }

  Widget _choiceRow(
    String title,
    String value,
    List<String> choices,
    ValueChanged<String> onChanged,
  ) {
    return FormRow(
      title: title,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 4,
        children: [
          Text(value),
          if (!_readOnly) const GlyphIcon(AppGlyphs.chevronForward, size: 16),
        ],
      ),
      onPressed: _readOnly
          ? null
          : () async {
              final res = await showNestedSheet<String>(
                context,
                builder: (_) => SelectionSheet<String>(
                  title: title,
                  sections: [SelectionSection(items: choices)],
                  labelBuilder: (item) => item,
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

  Widget _toggleRow(String title, bool value, ValueChanged<bool> onChanged) {
    return FormRow(
      title: title,
      trailing: Switch(
        value: value,
        semanticLabel: title,
        onChanged: _readOnly ? null : onChanged,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = context.appLocalizations;
    final node = widget.subscriptionNode;
    final catalog = ref.watch(shadowCatalogProvider).value;
    final subscription = node == null
        ? null
        : ref
              .watch(shadowSubscriptionsProvider)
              .where((profile) => profile.id == node.subscriptionId)
              .firstOrNull;
    return Scaffold(
      title: _isNew
          ? appLocalizations.shadowAddNode
          : appLocalizations.shadowEditServer,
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
                  if (_formError case final formError?)
                    _section([
                      FormRow(
                        title: formError,
                        titleStyle: AppTextStyle.footnote
                            .of(context)
                            .copyWith(color: context.colorScheme.error),
                      ),
                    ]),
                  if (_readOnly)
                    Text(
                      appLocalizations.shadowSubscriptionNodeReadonly,
                      style: AppTextStyle.footnote
                          .of(context)
                          .copyWith(
                            color: context.colorScheme.onSurfaceVariant,
                          ),
                    ),
                  if (_isNew)
                    _section([
                      FormRow(
                        title: appLocalizations.shadowPasteLink,
                        trailing: FormRowTextField(
                          controller: _linkController,
                          hintText: 'socks5://…',
                          autocorrect: false,
                        ),
                      ),
                      FormRow(
                        title: appLocalizations.shadowParseLink,
                        trailing: const GlyphIcon(AppGlyphs.chevronForward),
                        onPressed: _parseLink,
                      ),
                    ]),
                  _section([
                    if (node != null)
                      FormRow(
                        title: appLocalizations.shadowType,
                        trailing: Text(node.type),
                      )
                    else
                      _choiceRow(
                        appLocalizations.shadowType,
                        _type,
                        [..._nodeTypes, if (_isNew) _subscribeType],
                        (value) {
                          if (value == _subscribeType) {
                            final navigator = Navigator.of(context);
                            navigator.pop();
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              if (navigator.mounted) {
                                BaseNavigator.push(
                                  navigator.context,
                                  const SubscriptionEditPage(),
                                );
                              }
                            });
                            return;
                          }
                          setState(() {
                            _type = value;
                            if (_usesCipher && !_ciphers.contains(_cipher)) {
                              _cipher = _ciphers.first;
                            }
                          });
                        },
                      ),
                  ]),
                  _section([
                    _serverRow(appLocalizations.server),
                    _textRow(
                      appLocalizations.port,
                      _portController,
                      keyboardType: TextInputType.number,
                    ),
                    if (_usesUsername)
                      _textRow(
                        _usesUuid ? 'UUID' : appLocalizations.username,
                        _usernameController,
                      ),
                    if (_usesPassword)
                      _textRow(
                        appLocalizations.password,
                        _passwordController,
                        secret: true,
                      ),
                    if (_usesCipher)
                      _choiceRow(
                        appLocalizations.shadowAlgorithm,
                        _cipher,
                        _ciphers,
                        (value) => setState(() => _cipher = value),
                      ),
                    if (_type == 'ss') ...[
                      _textRow(
                        appLocalizations.shadowPlugin,
                        _pluginController,
                      ),
                      _textRow(
                        appLocalizations.shadowPluginOptions,
                        _pluginOptsController,
                      ),
                    ],
                    _toggleRow(
                      appLocalizations.shadowTcpFastOpen,
                      _tfo,
                      (value) => setState(() => _tfo = value),
                    ),
                    _toggleRow(
                      appLocalizations.shadowUdpForward,
                      _udp,
                      (value) => setState(() => _udp = value),
                    ),
                    FormRow(
                      title: appLocalizations.shadowDialerProxy,
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 4,
                        children: [
                          EmojiText(
                            _frontLabel(catalog),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const GlyphIcon(AppGlyphs.chevronForward, size: 16),
                        ],
                      ),
                      onPressed: _pickFront,
                    ),
                    _textRow(
                      appLocalizations.shadowRemark,
                      _nameController,
                      hint: appLocalizations.shadowOptional,
                    ),
                    if (subscription != null)
                      FormRow(
                        title: appLocalizations.shadowBelongsToSubscription,
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          spacing: 4,
                          children: [
                            EmojiText(
                              subscription.realLabel,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const GlyphIcon(AppGlyphs.chevronForward, size: 16),
                          ],
                        ),
                        onPressed: () => BaseNavigator.push(
                          context,
                          SubscriptionEditPage(profile: subscription),
                        ),
                      ),
                  ]),
                  if (!_readOnly)
                    _section([
                      FormRow(
                        title: appLocalizations.shadowShareServer,
                        trailing: const GlyphIcon(AppGlyphs.chevronForward),
                        onPressed: _shareUrl,
                      ),
                      FormRow(
                        title: appLocalizations.shadowCopyUrl,
                        trailing: const GlyphIcon(AppGlyphs.chevronForward),
                        onPressed: _copyUrl,
                      ),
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

/// Display label for a node/group reference: original node name with
/// its subscription, group name, or subscription name.
String shadowRefLabel(WidgetRef ref, String nodeRef, ShadowCatalog? catalog) {
  if (nodeRef.startsWith('g:')) {
    final id = int.tryParse(nodeRef.substring(2));
    return ref.read(shadowDataProvider).groupById(id ?? -1)?.name ?? nodeRef;
  }
  if (nodeRef.startsWith('s:')) {
    final id = int.tryParse(nodeRef.substring(2));
    return ref
            .read(shadowSubscriptionsProvider)
            .where((profile) => profile.id == id)
            .firstOrNull
            ?.realLabel ??
        nodeRef;
  }
  final node = catalog?.nodeByRef(nodeRef);
  if (node == null) {
    if (nodeRef.startsWith('x:')) {
      return Uri.decodeComponent(nodeRef.substring(2));
    }
    return nodeRef;
  }
  if (node.isOwn) {
    return node.originalName;
  }
  final subscription = ref
      .read(shadowSubscriptionsProvider)
      .where((profile) => profile.id == node.subscriptionId)
      .firstOrNull;
  return subscription == null
      ? node.originalName
      : '${node.originalName}（${subscription.realLabel}）';
}
