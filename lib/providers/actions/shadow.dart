part of '../action.dart';

/// Mutations of the Shadowrocket layer. Every change saves and
/// re-applies the merged config, so the Core always runs what the
/// pages show.
@Riverpod(keepAlive: true)
class ShadowAction extends _$ShadowAction {
  @override
  void build() {}

  ShadowData get _data => ref.read(shadowDataProvider);

  Future<void> _commit(ShadowData data) async {
    await ref.read(shadowDataProvider.notifier).save(data);
    ref
        .read(setupActionProvider.notifier)
        .applyProfileDebounce(force: true, silence: true);
  }

  int _takeId(ShadowData data) => data.nextId;

  Future<ShadowGroup> putGroup(ShadowGroup group) async {
    var data = _data;
    var saved = group;
    if (group.id == 0) {
      saved = ShadowGroup(
        id: _takeId(data),
        name: group.name,
        type: group.type,
        memberRefs: group.memberRefs,
        filter: group.filter,
        testUrl: group.testUrl,
        interval: group.interval,
      );
      data = data.copyWith(nextId: data.nextId + 1);
    }
    final groups = [...data.groups];
    final index = groups.indexWhere((item) => item.id == saved.id);
    if (index == -1) {
      groups.add(saved);
    } else {
      groups[index] = saved;
    }
    await _commit(data.copyWith(groups: groups));
    return saved;
  }

  Future<void> deleteGroup(int groupId) async {
    final data = _data;
    final groups = [
      for (final group in data.groups)
        if (group.id != groupId)
          group.copyWith(
            memberRefs: [
              for (final ref in group.memberRefs)
                if (ref != shadowGroupRef(groupId)) ref,
            ],
          ),
    ];
    final rules = [
      for (final rule in data.rules)
        if (rule.target == shadowGroupRef(groupId))
          rule.copyWith(target: shadowMasterTarget)
        else
          rule,
    ];
    final selections = {...data.selections}
      ..remove(data.groupById(groupId)?.name);
    await _commit(
      data.copyWith(groups: groups, rules: rules, selections: selections),
    );
  }

  Future<ShadowRule> putRule(ShadowRule rule) async {
    var data = _data;
    var saved = rule;
    if (rule.id == 0) {
      saved = ShadowRule(
        id: _takeId(data),
        type: rule.type,
        value: rule.value,
        target: rule.target,
        noResolve: rule.noResolve,
      );
      data = data.copyWith(nextId: data.nextId + 1);
    }
    final rules = [...data.rules];
    final index = rules.indexWhere((item) => item.id == saved.id);
    if (index == -1) {
      rules.add(saved);
    } else {
      rules[index] = saved;
    }
    await _commit(data.copyWith(rules: rules));
    return saved;
  }

  Future<void> deleteRule(int ruleId) async {
    await _commit(
      _data.copyWith(
        rules: [
          for (final rule in _data.rules)
            if (rule.id != ruleId) rule,
        ],
      ),
    );
  }

  Future<void> moveRule(int ruleId, int delta) async {
    final rules = [..._data.rules];
    final index = rules.indexWhere((rule) => rule.id == ruleId);
    final target = index + delta;
    if (index == -1 || target < 0 || target >= rules.length) {
      return;
    }
    final rule = rules.removeAt(index);
    rules.insert(target, rule);
    await _commit(_data.copyWith(rules: rules));
  }

  Future<void> setOwnDialer(int proxyId, String? frontRef) async {
    final ownDialers = {..._data.ownDialers};
    if (frontRef == null || frontRef.isEmpty) {
      ownDialers.remove(proxyId);
    } else {
      ownDialers[proxyId] = frontRef;
    }
    await _commit(_data.copyWith(ownDialers: ownDialers));
  }

  Future<void> setNodeDialer(
    int profileId,
    String originalName,
    String? frontRef,
  ) async {
    final nodeDialers = {
      for (final entry in _data.nodeDialers.entries)
        entry.key: {...entry.value},
    };
    final forProfile = nodeDialers.putIfAbsent(profileId, () => {});
    if (frontRef == null || frontRef.isEmpty) {
      forProfile.remove(originalName);
    } else {
      forProfile[originalName] = frontRef;
    }
    if (forProfile.isEmpty) {
      nodeDialers.remove(profileId);
    }
    await _commit(_data.copyWith(nodeDialers: nodeDialers));
  }

  /// Records a group selection and pushes it to the Core.
  void setSelection(String groupName, String generatedName) {
    final selections = {..._data.selections, groupName: generatedName};
    unawaited(
      ref
          .read(shadowDataProvider.notifier)
          .save(_data.copyWith(selections: selections)),
    );
    ref
        .read(proxiesActionProvider.notifier)
        .changeProxyDebounce(groupName, generatedName);
  }

  Map<String, String> _userSelections(ShadowCatalog? catalog) => {
    for (final entry in _data.selections.entries)
      if (!shadowIsStructuralSelectionKey(entry.key, catalog))
        entry.key: entry.value,
  };

  void _driveDerivedSelections(ShadowCatalog catalog, ShadowData data) {
    final derived = shadowDerivedSelections(catalog, data);
    final proxies = ref.read(proxiesActionProvider.notifier);
    for (final entry in derived.entries) {
      if (shadowIsStructuralSelectionKey(entry.key, catalog)) {
        proxies.changeProxyDebounce(entry.key, entry.value);
      }
    }
  }

  /// Tap semantics of the home list: the tapped node becomes the one
  /// selected node everywhere. The Core's structural selections are
  /// driven from that single state, never stored per group.
  void selectNode(ShadowNodeInfo node, ShadowCatalog catalog) {
    if (catalog.nodeByRef(node.ref) == null) {
      dialogs.showBanner(
        currentAppLocalizations.shadowNodeGone,
        level: BannerLevel.error,
      );
      return;
    }
    final next = _data.copyWith(
      currentNodeRef: node.ref,
      selections: _userSelections(catalog),
    );
    unawaited(ref.read(shadowDataProvider.notifier).save(next));
    _driveDerivedSelections(catalog, next);
  }

  /// One-time upgrade from per-group selections to the single current
  /// node: the old master leaf becomes the current node, the retired
  /// DIRECT override clears, and the structural keys leave storage.
  void migrateLegacySelection({ShadowCatalog? catalog}) {
    final data = _data;
    if (data.currentNodeRef != null && !data.directOverride) {
      return;
    }
    final resolvedCatalog = catalog ?? ref.read(shadowCatalogProvider).value;
    if (resolvedCatalog == null) {
      return;
    }
    final node = shadowResolveCurrentNode(resolvedCatalog, data);
    final hasStructural = data.selections.keys.any(
      (key) => shadowIsStructuralSelectionKey(key, resolvedCatalog),
    );
    if (node == null && !hasStructural && !data.directOverride) {
      return;
    }
    unawaited(
      ref
          .read(shadowDataProvider.notifier)
          .save(
            data.copyWith(
              currentNodeRef: node?.ref,
              directOverride: false,
              selections: _userSelections(resolvedCatalog),
            ),
          ),
    );
  }

  Future<void> setUdpSettings(ShadowUdpSettings udp) async {
    await _commit(_data.copyWith(udp: udp));
  }

  Future<void> setSortByDelay(bool value) async {
    await _commit(_data.copyWith(sortByDelay: value));
  }

  /// 恢復預設配置: user groups and rules cleared, nodes kept.
  Future<void> resetGroupsAndRules() async {
    await _commit(_data.copyWith(groups: const [], rules: const []));
  }

  Future<void> setSubscriptionSettings(
    int profileId,
    SubscriptionSettings settings,
  ) async {
    final next = {..._data.settings};
    if (settings.isEmpty) {
      next.remove(profileId);
    } else {
      next[profileId] = settings;
    }
    await _commit(_data.copyWith(settings: next));
  }

  /// Creates a subscription from the Subscribe form, downloads it and
  /// applies. A failed download keeps the subscription so it can be
  /// retried from its edit page; the error is returned for display.
  Future<String?> addSubscription({
    required String url,
    required String label,
    required SubscriptionSettings settings,
    required Duration? autoUpdateDuration,
  }) async {
    final profile = Profile.normal(url: url).copyWith(
      label: label,
      autoUpdate: autoUpdateDuration != null,
      autoUpdateDuration: autoUpdateDuration ?? const Duration(hours: 24),
    );
    ref.read(profilesActionProvider.notifier).putProfile(profile);
    await setSubscriptionSettings(profile.id, settings);
    String? error;
    try {
      await ref.read(profilesActionProvider.notifier).updateProfile(profile);
    } catch (e) {
      error = e.toString();
    }
    ref
        .read(setupActionProvider.notifier)
        .applyProfileDebounce(force: true, silence: true);
    return error;
  }

  Future<void> deleteSubscription(int profileId) async {
    final data = _data;
    final settings = {...data.settings}..remove(profileId);
    final nodeDialers = {...data.nodeDialers}..remove(profileId);
    final selections = {...data.selections}
      ..remove(shadowSubGroupName(profileId));
    final currentGone =
        data.currentNodeRef?.startsWith('n:$profileId:') ?? false;
    await ref
        .read(shadowDataProvider.notifier)
        .save(
          data.copyWith(
            settings: settings,
            nodeDialers: nodeDialers,
            selections: selections,
            clearCurrentNodeRef: currentGone,
          ),
        );
    await ref.read(profilesActionProvider.notifier).deleteProfile(profileId);
    ref
        .read(setupActionProvider.notifier)
        .applyProfileDebounce(force: true, silence: true);
  }

  Future<void> deleteOwnNode(int proxyId) async {
    final ownRef = shadowOwnRef(proxyId);
    final data = _data;
    final ownDialers = {...data.ownDialers}..remove(proxyId);
    final groups = [
      for (final group in data.groups)
        group.copyWith(
          memberRefs: [
            for (final member in group.memberRefs)
              if (member != ownRef) member,
          ],
        ),
    ];
    await _commit(
      data.copyWith(
        ownDialers: ownDialers,
        groups: groups,
        clearCurrentNodeRef: data.currentNodeRef == ownRef,
      ),
    );
    ref.read(customProxiesProvider.notifier).delAll([proxyId]);
    ref
        .read(setupActionProvider.notifier)
        .applyProfileDebounce(force: true, silence: true);
  }

  /// Imports parsed app.conf groups and rules, replacing or merging.
  Future<void> importAppConf(
    AppConfImport imported, {
    required bool replace,
  }) async {
    final data = _data;
    var nextId = data.nextId;
    for (final group in imported.groups) {
      if (group.id >= nextId) {
        nextId = group.id + 1;
      }
    }
    for (final rule in imported.rules) {
      if (rule.id >= nextId) {
        nextId = rule.id + 1;
      }
    }
    if (replace) {
      await _commit(
        data.copyWith(
          groups: imported.groups,
          rules: imported.rules,
          nextId: nextId,
        ),
      );
      return;
    }
    final takenNames = {for (final group in data.groups) group.name};
    final groups = [
      ...data.groups,
      for (final group in imported.groups)
        if (!takenNames.contains(group.name)) group,
    ];
    await _commit(
      data.copyWith(
        groups: groups,
        rules: [...data.rules, ...imported.rules],
        nextId: nextId,
      ),
    );
  }

  /// One-time migration of the M3 storage (name-keyed dialers) into
  /// reference-keyed ShadowData. Existing profiles become the
  /// subscription sources untouched. A storage failure leaves the flag
  /// unset so the next launch retries; it never breaks setup.
  Future<void> migrateIfNeeded() async {
    // Best-effort: a storage layer that is not ready yet (no paths, no
    // database) must never surface as an uncaught error; the flag stays
    // unset and the next launch retries.
    await runZonedGuarded(
      () async {
        try {
          await _migrate();
        } catch (e) {
          commonPrint.log(
            'shadow migration failed: $e',
            logLevel: LogLevel.error,
          );
        }
      },
      (error, _) {
        commonPrint.log(
          'shadow migration failed: $error',
          logLevel: LogLevel.error,
        );
      },
    );
  }

  Future<void> _migrate() async {
    try {
      await appPath.databasePath;
    } catch (_) {
      return;
    }
    if (await preferences.getShadowMigrated()) {
      return;
    }
    if (!ref.mounted) {
      return;
    }
    final profiles = await database.profilesDao.query().get();
    final own = await database.customProxiesDao.query().get();
    final ownByName = {for (final proxy in own) proxy.name: proxy.id};
    final subscriptions = [
      for (final profile in profiles)
        if (profile.type != ProfileType.custom) profile,
    ];

    String? toRef(String frontName, {int? fromProfileId}) {
      final ownId = ownByName[frontName];
      if (ownId != null) {
        return shadowOwnRef(ownId);
      }
      for (final profile in subscriptions) {
        if (profile.realLabel == frontName) {
          return shadowSubscriptionRef(profile.id);
        }
      }
      if (fromProfileId != null) {
        return shadowNodeRef(fromProfileId, frontName);
      }
      return shadowNameRef(frontName);
    }

    final nodeDialers = <int, Map<String, String>>{};
    final legacyNodeDialers = await preferences.getNodeDialers();
    for (final entry in legacyNodeDialers.entries) {
      final profileId = int.tryParse(entry.key);
      if (profileId == null) {
        continue;
      }
      nodeDialers[profileId] = {
        for (final dialer in entry.value.entries)
          dialer.key: ?toRef(dialer.value, fromProfileId: profileId),
      };
    }

    final ownDialers = <int, String>{};
    for (final profile in profiles) {
      final rows = await database.proxyDialersDao.query(profile.id).get();
      for (final row in rows) {
        final front = toRef(row.target, fromProfileId: profile.id);
        if (front != null) {
          ownDialers[row.proxyId] = front;
        }
      }
    }

    final selections = <String, String>{};
    final currentId = ref.read(currentProfileIdProvider);
    final current = profiles.where((p) => p.id == currentId).firstOrNull;
    if (current != null) {
      for (final entry in current.selectedMap.entries) {
        if (entry.key == shadowMasterGroupName ||
            entry.key == shadowIspGroupName ||
            entry.key == shadowFrontGroupName) {
          selections[entry.key] = entry.value;
        }
      }
      final ispSelection = selections[shadowIspGroupName];
      if (ispSelection != null && !ownByName.containsKey(ispSelection)) {
        selections[shadowIspGroupName] =
            '${shadowSubscriptionPrefix(current.realLabel)}$ispSelection';
      }
    }

    final existing = await preferences.getShadowData();
    await preferences.saveShadowData(
      existing.copyWith(
        ownDialers: {...ownDialers, ...existing.ownDialers},
        nodeDialers: {...nodeDialers, ...existing.nodeDialers},
        selections: {...selections, ...existing.selections},
      ),
    );
    await preferences.saveShadowMigrated();
    ref.invalidate(shadowDataProvider);
    if (ownDialers.isNotEmpty ||
        nodeDialers.isNotEmpty ||
        selections.isNotEmpty) {
      ref
          .read(setupActionProvider.notifier)
          .applyProfileDebounce(force: true, silence: true);
    }
  }
}
