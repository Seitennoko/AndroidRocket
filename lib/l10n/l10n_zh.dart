// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get rule => '規則';

  @override
  String get rules => '規則';

  @override
  String get global => '全局';

  @override
  String get direct => '直連';

  @override
  String get dashboard => '首頁';

  @override
  String get proxies => '代理';

  @override
  String get profile => '配置';

  @override
  String get profiles => '配置';

  @override
  String get data => '資料';

  @override
  String get tools => '設定';

  @override
  String get logs => '日誌';

  @override
  String get resources => '資源';

  @override
  String get trafficUsage => '流量統計';

  @override
  String get networkSpeed => '網絡速度';

  @override
  String get outboundMode => '出站模式';

  @override
  String get serviceStatus => '服務狀態';

  @override
  String get serviceRestricted => '訪問受限';

  @override
  String get serviceAvailable => '可用';

  @override
  String get serviceUnavailable => '不可用';

  @override
  String get serviceFailed => '檢測失敗';

  @override
  String get serviceDisallowedIsp => '不允許的 ISP';

  @override
  String get serviceBlocked => '已被封禁';

  @override
  String get serviceUnsupportedRegion => '地區不支持';

  @override
  String get serviceOriginalsOnly => '僅限自制內容';

  @override
  String get serviceComingSoon => '即將上線';

  @override
  String get servicePending => '待檢測';

  @override
  String get serviceManage => '管理服務';

  @override
  String get serviceCheckAll => '全部檢測';

  @override
  String get upload => '上載';

  @override
  String get download => '下載';

  @override
  String get usedTraffic => '已用流量';

  @override
  String get totalTraffic => '總流量';

  @override
  String get expireTime => '到期時間';

  @override
  String get nullProfileDesc => '新增一個配置檔案後即可開始使用';

  @override
  String get settings => '設定';

  @override
  String get language => '語言';

  @override
  String get defaultText => '預設';

  @override
  String get more => '更多';

  @override
  String get other => '其他';

  @override
  String get about => '關於';

  @override
  String get en => 'English';

  @override
  String get ja => '日本語';

  @override
  String get ko => '한국어';

  @override
  String get zhHK => '繁體粵語';

  @override
  String get zhTW => '繁體中文';

  @override
  String get theme => '主題';

  @override
  String get extend => '擴展';

  @override
  String get runtimeConfig => '運行時配置';

  @override
  String get allowLan => '局域網代理';

  @override
  String get tun => '虛擬網卡';

  @override
  String get tunDesc => '虛擬網卡僅在管理員模式生效。';

  @override
  String get minimizeOnExit => '退出時最小化';

  @override
  String get autoLaunch => '自啟動';

  @override
  String get silentLaunch => '靜默啟動';

  @override
  String get autoRun => '自動運行';

  @override
  String get autoRunDesc => '自動運行會在開啟應用時啟動代理。';

  @override
  String get logcat => '日誌捕獲';

  @override
  String get logcatDesc => '關閉日誌捕獲會隱藏日誌入口。';

  @override
  String get autoCheckUpdate => '自動檢查更新';

  @override
  String get updateChannel => '更新渠道';

  @override
  String get updateChannelStable => '正式版';

  @override
  String get updateChannelPre => '預覽版';

  @override
  String get checkCertificate => '校驗 TLS 證書';

  @override
  String get checkCertificateDesc => '關閉證書校驗後，訂閱和備份可能遭中間人攻擊。';

  @override
  String get accessControl => '訪問控制';

  @override
  String get edit => '編輯';

  @override
  String get confirm => '確定';

  @override
  String get update => '更新';

  @override
  String get add => '新增';

  @override
  String get save => '儲存';

  @override
  String get delete => '刪除';

  @override
  String get seconds => '秒';

  @override
  String get qrcode => '二維碼';

  @override
  String get qrcodeDesc => '掃描二維碼獲取配置檔案';

  @override
  String get url => 'URL';

  @override
  String get link => '連結';

  @override
  String get file => '檔案';

  @override
  String get name => '名稱';

  @override
  String get profileNameNullValidationDesc => '請輸入配置名稱';

  @override
  String get rename => '重命名';

  @override
  String get profileUrlNullValidationDesc => '請輸入配置URL';

  @override
  String get profileUrlInvalidValidationDesc => '請輸入有效配置URL';

  @override
  String get autoUpdate => '自動更新';

  @override
  String get autoUpdateInterval => '自動更新間隔';

  @override
  String get profileAutoUpdateIntervalNullValidationDesc => '請輸入自動更新間隔時間';

  @override
  String get profileAutoUpdateIntervalInvalidValidationDesc => '請輸入有效間隔時間格式';

  @override
  String get themeMode => '主題模式';

  @override
  String get themeColor => '主題色彩';

  @override
  String get preview => '預覽';

  @override
  String get auto => '自動';

  @override
  String get light => '淺色';

  @override
  String get dark => '深色';

  @override
  String get importFromLink => '從連結匯入';

  @override
  String get sendFromPhone => '從手機發送';

  @override
  String get sendFromPhoneTip => '用手機相機掃描二維碼，在開啟的頁面裏貼上連結。兩台設備需要連在同一個網絡。';

  @override
  String get sendFromPhoneNoNetwork => '這台設備沒有連線局域網';

  @override
  String get sendFromPhonePermissionDenied =>
      '從手機接收連結需要「附近的設備」權限，FlClash 才能訪問局域網。請在應用設定中開啟。';

  @override
  String get sendFromPhonePageTitle => '把連結發送到 FlClash';

  @override
  String get sendFromPhonePageHint => '訂閱連結或代理分享連結';

  @override
  String get send => '發送';

  @override
  String get sendFromPhonePageSent => '已發送，請在另一台設備上確認匯入。';

  @override
  String get sendFromPhoneConfirmTitle => '匯入手機發來的連結？';

  @override
  String get shareQrcodeTip => '在另一台設備上用 FlClash 掃碼即可匯入此配置。';

  @override
  String get qrcodeTooLongTip => '連結過長，無法生成二維碼，請改用“複製連結”。';

  @override
  String get submit => '提交';

  @override
  String createProfileFromUrlTip(Object url) {
    return '是否要通過 $url 建立配置？';
  }

  @override
  String get create => '建立';

  @override
  String get pleaseUploadValidQrcode => '請上載有效的二維碼';

  @override
  String get blacklistMode => '黑名單模式';

  @override
  String get whitelistMode => '白名單模式';

  @override
  String get selectAll => '全選';

  @override
  String get cancelSelectAll => '取消全選';

  @override
  String get appAccessControl => '應用訪問控制';

  @override
  String get accessControlAllowDesc => '只允許已選取的應用進入 VPN';

  @override
  String get accessControlNotAllowDesc => '已選取的應用將會被排除在 VPN 之外';

  @override
  String get accessControlDisabledDesc => '應用訪問控制已關閉';

  @override
  String accessControlSelectedCount(num count) {
    return '已選 $count';
  }

  @override
  String get port => '埠';

  @override
  String get logLevel => '日誌等級';

  @override
  String get show => '顯示';

  @override
  String get exit => '退出';

  @override
  String get systemProxy => '系統代理';

  @override
  String get safeMode => '安全模式';

  @override
  String safeModeAppTitle(Object appName) {
    return '$appName（安全模式）';
  }

  @override
  String get project => '項目';

  @override
  String get core => '內核';

  @override
  String get tabAnimation => '選項卡動畫';

  @override
  String get desc => '基於ClashMeta的多平台代理客户端，簡單易用，開源無廣告。';

  @override
  String get startVpn => '正在啟動VPN…';

  @override
  String get stopVpn => '正在停止VPN…';

  @override
  String get localNetworkDeniedTip => '本地網絡權限被拒絕：已改用 gvisor 棧，局域網無法訪問。';

  @override
  String get compatible => '兼容模式';

  @override
  String get notSelectedTip => '目前代理組無法選取';

  @override
  String get changeProxyFailedTip => '切換代理失敗，已恢復上一次的選擇';

  @override
  String get databaseWriteFailedTip => '儲存更改失敗，已回滾';

  @override
  String get tip => '提示';

  @override
  String get account => '賬號';

  @override
  String get backup => '備份';

  @override
  String get backupSuccess => '備份成功';

  @override
  String get noInfo => '暫無資訊';

  @override
  String get pleaseBindWebDAV => '請綁定WebDAV';

  @override
  String get bind => '綁定';

  @override
  String get connectivity => '連通性：';

  @override
  String get webDAVConfiguration => 'WebDAV配置';

  @override
  String get address => '地址';

  @override
  String get addressTip => '請輸入有效的WebDAV地址';

  @override
  String get password => '密碼';

  @override
  String get authentication => '認證';

  @override
  String get authenticationSystemProxyDesc => '認證啟用時，系統代理不生效。';

  @override
  String get checkUpdate => '檢查更新';

  @override
  String get discoverNewVersion => '發現新版本';

  @override
  String get checkUpdateError => '當前應用已經是最新版了';

  @override
  String get goDownload => '前往下載';

  @override
  String get unknown => '未知';

  @override
  String get country => '區域';

  @override
  String get search => '搜尋';

  @override
  String get allowBypass => '允許應用繞過VPN';

  @override
  String get externalController => '外部控制器';

  @override
  String get externalControllerDesc => '外部控制器監聽 9090 埠。';

  @override
  String get externalControllerSecret => '外部控制器密鑰';

  @override
  String get ipv6Desc => '開啟 IPv6 後才會接收 IPv6 流量。';

  @override
  String get app => '應用';

  @override
  String get general => '常規';

  @override
  String get startupAndBackground => '啟動與後台';

  @override
  String get logsAndDiagnostics => '日誌與診斷';

  @override
  String get userAgent => '用户代理';

  @override
  String get unifiedDelay => '統一延遲';

  @override
  String get tcpConcurrent => 'TCP併發';

  @override
  String get geodataLoader => 'Geo低記憶體模式';

  @override
  String get requests => '請求';

  @override
  String get recentRequests => '最近請求';

  @override
  String get alwaysFindProcess => '始終查找進程';

  @override
  String get init => '初始化';

  @override
  String get infiniteTime => '長期有效';

  @override
  String get connections => '連線';

  @override
  String get liveConnections => '實時連線';

  @override
  String get speed => '速度';

  @override
  String get closeActiveConnections => '關閉全部活動連線';

  @override
  String closeActiveConnectionsTip(int count) {
    return '關閉全部 $count 條活動連線？正在使用它們的應用會自行重連，進行中的下載或通話可能中斷。';
  }

  @override
  String get connectionsAll => '全部';

  @override
  String get connectionsActive => '活動';

  @override
  String get connectionsFailed => '失敗';

  @override
  String get connectionsDecrypted => '已解密';

  @override
  String get connectionRuleGlobal => '全局模式';

  @override
  String get connectionRuleNone => '未經規則';

  @override
  String get failureRefused => '連線被拒絕';

  @override
  String get failureUnreachable => '不可達';

  @override
  String get failureDns => 'DNS 解析失敗';

  @override
  String get dnsNoSuchDomain => '域名不存在';

  @override
  String get dnsServerFailure => '上游出錯';

  @override
  String get dnsRefused => '上游拒絕了查詢';

  @override
  String get dnsTimedOut => '查詢超時';

  @override
  String get dnsBlockedByRule => '被規則攔截';

  @override
  String get failureHandshake => '握手失敗';

  @override
  String get failureOther => '其他錯誤';

  @override
  String get connectionClosed => '已關閉';

  @override
  String get timeline => '時間線';

  @override
  String get connectionInfo => '資訊';

  @override
  String get decryption => '解密';

  @override
  String connectionRuleIndex(Object number) {
    return '第 $number 條';
  }

  @override
  String get handshake => '握手';

  @override
  String get now => '現在';

  @override
  String get mitmCertificateRefused => '客户端拒絕了證書';

  @override
  String get connectionEndLocal => '本地關閉';

  @override
  String get connectionEndRemote => '對端關閉';

  @override
  String get connectionEndFinished => '已結束';

  @override
  String get connectionEndReset => '被重設';

  @override
  String get connectionEndCore => '被核心關閉';

  @override
  String get fakeIpMapping => 'fake-ip 映射';

  @override
  String get dnsFromHosts => '來自 hosts';

  @override
  String get condition => '條件';

  @override
  String get addCondition => '新增條件';

  @override
  String get conditionField => '字段';

  @override
  String get conditionContains => '包含';

  @override
  String get conditionEquals => '等於';

  @override
  String get conditionTip =>
      '同一字段的條件滿足其一即可，不同字段的都要滿足。搜尋框裏也能這樣寫：host:github.com -app:slack';

  @override
  String get conditionNotContains => '不包含';

  @override
  String get conditionNotEquals => '不等於';

  @override
  String get editCondition => '編輯條件';

  @override
  String conditionValuesIn(String field) {
    return '當前連線裏的$field';
  }

  @override
  String conditionShows(String count) {
    return '將篩出 $count 條連線';
  }

  @override
  String get conditionRows => '同一行滿足其一，各行都要滿足';

  @override
  String get clearAll => '清除全部';

  @override
  String get conditionOr => '或';

  @override
  String get selectConnection => '選擇一條連線';

  @override
  String get selectConnectionHint => '這裏會顯示它的時間線、HTTP 請求和連線資訊';

  @override
  String get selectDnsQuery => '選擇一次查詢';

  @override
  String get selectDnsQueryHint => '這裏會顯示它的應答、上游，以及相關的連線';

  @override
  String get relatedConnections => '相關的連線';

  @override
  String get upstream => '上游';

  @override
  String get dnsQueryFields => '查詢';

  @override
  String dnsQueryAskedBy(String initiator) {
    return '$initiator發起';
  }

  @override
  String get dnsConditionTip => '同一字段的條件滿足其一即可，不同字段的都要滿足。';

  @override
  String dnsConditionValuesIn(String field) {
    return '當前查詢裏的$field';
  }

  @override
  String dnsConditionShows(String count) {
    return '將篩出 $count 次查詢';
  }

  @override
  String get connectionPath => '鏈路';

  @override
  String get processPath => '進程路徑';

  @override
  String get proxyNode => '節點';

  @override
  String get closingTime => '關閉時間';

  @override
  String processUid(int uid) {
    return 'UID $uid';
  }

  @override
  String get onlyThisApp => '只看此應用';

  @override
  String get onlyThisDomain => '只看此域名';

  @override
  String get hideThisHost => '隱藏此主機';

  @override
  String get copySummary => '複製摘要';

  @override
  String get copyDomain => '複製域名';

  @override
  String get copyAnswers => '複製應答';

  @override
  String get viewHttp => '查看 HTTP';

  @override
  String get inbound => '入站';

  @override
  String get intranetIP => '內網 IP';

  @override
  String get view => '查看';

  @override
  String get cut => '剪下';

  @override
  String get copy => '複製';

  @override
  String get clipboardWriteFailed => '無法複製到剪貼板，所選內容可能過大';

  @override
  String get paste => '貼上';

  @override
  String get testUrl => '測速連結';

  @override
  String get delayTestTimeout => '延遲測試超時';

  @override
  String get sync => '同步';

  @override
  String get exclude => '從最近任務中隱藏';

  @override
  String get compact => '緊湊';

  @override
  String get tab => '分頁';

  @override
  String get list => '清單';

  @override
  String get delay => '延遲';

  @override
  String get style => '風格';

  @override
  String get size => '尺寸';

  @override
  String get sort => '排序';

  @override
  String get columns => '列數';

  @override
  String get proxyGroup => '策略組';

  @override
  String get go => '前往';

  @override
  String get externalLink => '外部連結';

  @override
  String get otherContributors => '其他貢獻者';

  @override
  String get appIconDesign => '應用圖示設計';

  @override
  String get autoCloseConnections => '自動關閉連線';

  @override
  String get onlyStatisticsProxy => '僅統計代理流量';

  @override
  String get showNotificationStopAction => '通知欄顯示停止按鈕';

  @override
  String get pureBlackMode => '純黑模式';

  @override
  String get sidebar => '側邊欄';

  @override
  String get backgroundBlur => '背景模糊';

  @override
  String get liquidGlass => '液態玻璃';

  @override
  String get keepAliveIntervalDesc => 'TCP保持活動間隔';

  @override
  String get entries => '個條目';

  @override
  String get local => '本地';

  @override
  String get remote => '遠程';

  @override
  String get mode => '模式';

  @override
  String get time => '時間';

  @override
  String get source => '來源';

  @override
  String get action => '操作';

  @override
  String get intelligentSelected => '智能選擇';

  @override
  String get clipboardImport => '剪貼板匯入';

  @override
  String get clipboardNoPackageNames => '剪貼板中沒有有效的包名';

  @override
  String get clipboardExport => '匯出剪貼板';

  @override
  String get layout => '佈局';

  @override
  String get tight => '緊湊';

  @override
  String get standard => '標準';

  @override
  String get ultra => '極致';

  @override
  String get loose => '寬鬆';

  @override
  String get profilesSort => '配置排序';

  @override
  String get start => '啟動';

  @override
  String get runTime => '運行時長';

  @override
  String get stop => '暫停';

  @override
  String get key => '鍵';

  @override
  String get value => '值';

  @override
  String get options => '選項';

  @override
  String get enabled => '已開啟';

  @override
  String get disabled => '已關閉';

  @override
  String get loopback => 'UWP 迴環解鎖';

  @override
  String get providers => '外部資源';

  @override
  String get proxyProviders => '代理集';

  @override
  String get ruleProviders => '規則集';

  @override
  String get providerUrlTip => '僅支持遠程資源';

  @override
  String get ruleSetEmptyTip => '規則集中沒有可用的條目';

  @override
  String get ruleSetMixedTip => '規則集同時包含域名和 IP 段，無法判斷類型';

  @override
  String get ruleSetInvalidTip => '無法讀取該 mrs 檔案';

  @override
  String get subscriptionInfo => '訂閱資訊';

  @override
  String get server => '伺服器';

  @override
  String get ntpInterval => '同步間隔（分鐘）';

  @override
  String get dialerProxy => '撥號代理';

  @override
  String get writeToSystem => '寫入系統';

  @override
  String get writeToSystemDesc => '寫入系統在 Android 上不生效。';

  @override
  String get sniffer => '域名嗅探';

  @override
  String get overrideDestination => '覆蓋目標地址';

  @override
  String get forceDnsMapping => '強制DNS映射';

  @override
  String get parsePureIp => '解析純IP';

  @override
  String get forceDomain => '強制嗅探域名';

  @override
  String get forceDomainDesc => '強制嗅探域名中的域名同樣會被嗅探，其餘已有域名的連線不嗅探。';

  @override
  String get skipDomain => '跳過域名';

  @override
  String get skipSrcAddress => '跳過來源地址';

  @override
  String get skipDstAddress => '跳過目標地址';

  @override
  String get sniffProtocols => '協議';

  @override
  String get ports => '埠';

  @override
  String get overrideEntries => '覆寫項';

  @override
  String get addOverrideEntry => '新增覆寫項';

  @override
  String get dnsOverrideDesc => '新增的項覆寫 URL 和檔案配置的 DNS。';

  @override
  String get settingEntries => '設定項';

  @override
  String get addSettingEntry => '新增設定項';

  @override
  String get profileSettingsDesc => '僅作用於當前配置，未新增的項使用預設值。';

  @override
  String get healthCheck => '健康檢查';

  @override
  String get discardChanges => '是否放棄更改？';

  @override
  String get quickEdit => '快速編輯';

  @override
  String get status => '狀態';

  @override
  String get statusDesc => '關閉 DNS 後將使用系統 DNS。';

  @override
  String get respectRules => '遵守規則';

  @override
  String get respectRulesDesc => '遵守規則需配置 Proxy Server Nameserver。';

  @override
  String get dnsMode => 'DNS模式';

  @override
  String get fakeipRange => 'Fake-IP範圍';

  @override
  String get fakeipFilter => 'Fake-IP過濾';

  @override
  String get useHosts => '使用Hosts';

  @override
  String get useSystemHosts => '使用系統Hosts';

  @override
  String get fallbackFilter => 'Fallback過濾';

  @override
  String get domain => '域名';

  @override
  String get listenRoutingMark => '監聽路由標記';

  @override
  String get listenRoutingMarkDesc => '監聽路由標記僅在 Linux 生效。';

  @override
  String get ipv6Timeout => 'IPv6超時（毫秒）';

  @override
  String get cacheAlgorithm => '緩存算法';

  @override
  String get cacheMaxSize => '緩存大小';

  @override
  String get fakeipRange6 => 'Fake-IP範圍（IPv6）';

  @override
  String get fakeipFilterMode => 'Fake-IP過濾模式';

  @override
  String get fakeipTtl => 'Fake-IP TTL';

  @override
  String get reset => '重設';

  @override
  String get actionView => '顯示/隱藏';

  @override
  String get actionStart => '啟動/停止';

  @override
  String get actionMode => '切換模式';

  @override
  String get actionProxy => '系統代理';

  @override
  String get actionTun => '虛擬網卡';

  @override
  String get actionRuleMode => '規則模式';

  @override
  String get actionGlobalMode => '全局模式';

  @override
  String get actionDirectMode => '直連模式';

  @override
  String get actionDelayTest => '測試全部延遲';

  @override
  String get actionUpdateProfiles => '更新全部配置';

  @override
  String get disclaimer => '免責聲明';

  @override
  String get disclaimerDesc =>
      '在使用 FlClash（以下簡稱“本軟件”）前，請仔細閱讀並充分理解本聲明。點擊“同意”表示你已閱讀並理解以下內容；如不想繼續，可點擊“退出”。';

  @override
  String get disclaimerSoftwareTitle => '軟件性質';

  @override
  String get disclaimerSoftwareContent =>
      '本軟件是基於 Clash.Meta（mihomo）內核的開源網絡代理客户端，僅提供配置管理、規則分流與流量轉發等本地工具功能。';

  @override
  String get disclaimerNoServiceStatement =>
      '本軟件自身不提供任何代理伺服器、節點、訂閱、機場或網絡接入服務，也不與任何此類服務的提供者存在合作、代理或擔保關係。';

  @override
  String get disclaimerUsageTitle => '使用説明';

  @override
  String get disclaimerUsageContent =>
      '任何人基於本軟件開展的商業活動，包括付費分發、捆綁銷售或作為商業服務的組成部分，均與本軟件的開發者無關，開發者不為其提供背書、支持或擔保。\n\n你須自行遵守所在國家或地區的法律法規，因違法使用本軟件產生的後果由你自行承擔。';

  @override
  String get disclaimerResponsibilityTitle => '用户責任';

  @override
  String get disclaimerResponsibilityContent =>
      '你應自行確認使用本軟件在你所在國家或地區是合法的，並對使用本軟件的全部行為及其後果獨立承擔法律責任。\n\n你匯入的訂閱、節點與配置由你自行選擇和判斷，其來源是否合法、內容是否安全、服務是否穩定，均由你與相關提供者自行負責。';

  @override
  String get disclaimerThirdPartyTitle => '第三方內容';

  @override
  String get disclaimerThirdPartyContent =>
      '訂閱連結、配置檔案、規則集、腳本、外部資源及外部連結均由第三方提供，開發者無法也不會對其合法性、準確性、安全性和可用性進行審查或擔保。\n\n因使用第三方內容導致的資料泄露、財產損失、賬號封禁或其他任何損失，由你與第三方自行解決，開發者不承擔任何責任。';

  @override
  String get disclaimerWarrantyTitle => '無擔保聲明';

  @override
  String get disclaimerWarrantyContent =>
      '本軟件按“現狀”和“可用”的原則提供，不附帶任何明示或默示的擔保，包括但不限於適銷性、特定用途適用性、不侵權以及持續可用、無錯誤、無安全漏洞的擔保。\n\n開發者不保證本軟件能滿足你的需求，也不保證本軟件的運行不會中斷或不會出現錯誤。';

  @override
  String get disclaimerLiabilityTitle => '責任限制';

  @override
  String get disclaimerLiabilityContent =>
      '在適用法律允許的最大範圍內，開發者及所有貢獻者均不對因使用或無法使用本軟件而產生的任何直接、間接、偶然、特殊、懲罰性或後果性損害承擔責任，包括但不限於資料丟失、設備損壞、網絡異常、業務中斷、利潤損失或因此引起的任何法律糾紛，即使已被告知發生此類損害的可能性。';

  @override
  String get disclaimerPrivacyTitle => '資料收集與隱私';

  @override
  String get disclaimerPrivacyContent =>
      '本軟件不會收集或上載你的訂閱地址、節點資訊、配置內容、訪問的網站、連線記錄、流量內容和日誌，這些資料僅儲存在你的設備本地，開發者無法獲取。\n\n本軟件只會在你使用相應功能時訪問外部網絡，例如更新訂閱時訪問你提供的訂閱地址、檢查更新時訪問 GitHub。\n\n本軟件在所有平台上均未集成任何資料統計或崩潰上報服務。';

  @override
  String get disclaimerLicenseTitle => '開源協議';

  @override
  String get disclaimerLicenseContent =>
      '本軟件以 GPL-3.0 協議開源，你可以依該協議運行、研究、修改和分發本軟件；分發本軟件或其修改版本時，須同樣以 GPL-3.0 協議提供源代碼並保留原有的版權聲明。\n\n本軟件包含的第三方組件（包括 Clash.Meta 內核）分別遵循其各自的開源協議。基於本軟件修改或分發的版本所產生的任何問題，與原作者無關。';

  @override
  String get disclaimerChangesTitle => '聲明變更';

  @override
  String get disclaimerChangesContent => '本聲明可能隨版本更新而修訂，以每個版本附帶的內容為準。';

  @override
  String get disclaimerAcceptTitle => '與開源協議的關係';

  @override
  String get disclaimerAcceptContent =>
      '本聲明是對軟件性質、風險與責任的説明，不是 GPL-3.0 之外的附加條款，也不限制該協議授予你的運行、複製、修改和分發等任何權利；兩者不一致時，以 GPL-3.0 為準。';

  @override
  String get disclaimerRestateTitle => '複述聲明';

  @override
  String get disclaimerRestateTip => '為確認你已知悉，請在下方輸入框中完整複述以下聲明：';

  @override
  String get disclaimerRestateHint => '在此輸入上述聲明';

  @override
  String get disclaimerRestateMismatch => '與聲明內容不一致';

  @override
  String get disclaimerAcknowledgeTitle => '確認聲明';

  @override
  String get disclaimerAcknowledgeTip => '為確認你已知悉，請閱讀以下聲明並勾選下方選項：';

  @override
  String get disclaimerAcknowledgeLabel => '我已閱讀並理解此聲明';

  @override
  String get agree => '同意';

  @override
  String get hotkeyManagement => '快捷鍵管理';

  @override
  String get hotkeyDesc => '全局快捷鍵在視窗隱藏時依然生效，點擊操作即可錄製組合鍵。';

  @override
  String get hotkeyNotSet => '未設定';

  @override
  String get pressKeyboard => '請按下組合鍵';

  @override
  String hotkeyNeedsModifier(Object modifiers) {
    return '至少包含 $modifiers 中的一個';
  }

  @override
  String hotkeyConflictWith(Object action) {
    return '已被“$action”使用，儲存後將移到這裏';
  }

  @override
  String get hotkeyUnavailable => '未能註冊，可能已被其他應用佔用';

  @override
  String get remove => '移除';

  @override
  String get noNetwork => '無網絡';

  @override
  String get exportLogs => '匯出日誌';

  @override
  String get exportSuccess => '匯出成功';

  @override
  String get iconStyle => '圖示樣式';

  @override
  String get iconStyleFilled => '色塊';

  @override
  String get iconStylePlain => '純圖示';

  @override
  String get iconStyleHidden => '隱藏';

  @override
  String get filter => '篩選';

  @override
  String get hideTimeoutProxies => '隱藏超時代理';

  @override
  String get stackMode => '棧模式';

  @override
  String get network => '網絡';

  @override
  String get bypassDomain => '排除域名';

  @override
  String get pacMode => 'PAC 模式';

  @override
  String get pacScript => 'PAC 腳本';

  @override
  String get bypassDomainDesc => '排除域名僅在系統代理啟用時生效。';

  @override
  String get bypassLocalWindowsOnly => '僅 Windows：不帶點的內網主機名';

  @override
  String get resetTip => '確定要重設嗎？';

  @override
  String get icon => '圖示';

  @override
  String get noData => '暫無資料';

  @override
  String get fontFamily => '字體';

  @override
  String get installedFonts => '已安裝字體';

  @override
  String get toggle => '切換';

  @override
  String get system => '系統';

  @override
  String get routeAddress => '路由地址';

  @override
  String get interfaceNameMode => '出站網卡';

  @override
  String get interfaceNameModeClear => '清空';

  @override
  String get interfaceNameModeFollow => '跟隨配置';

  @override
  String get interfaceNameModeCustom => '自定義';

  @override
  String get interfaceName => '網卡名稱';

  @override
  String get copyEnvVar => '複製環境變量';

  @override
  String get memoryInfo => '記憶體資訊';

  @override
  String get total => '總計';

  @override
  String get releaseMemory => '釋放記憶體';

  @override
  String get memoryCoreHeapInuse => '堆記憶體使用中';

  @override
  String get memoryCoreHeapIdle => '堆記憶體空閒';

  @override
  String get memoryCoreStack => '協程棧';

  @override
  String get memoryCoreRuntime => '運行時開銷';

  @override
  String get memoryCoreNotRunning => '內核未運行';

  @override
  String get memoryAppResident => '常駐記憶體';

  @override
  String get memoryAppShared => '應用及共享';

  @override
  String get memoryEstimateDesc => '基於進程常駐記憶體估算，可能與系統顯示的數值不同。';

  @override
  String get memoryEstimateSharedDesc =>
      '內核與應用運行在同一進程，內核部分按運行時統計估算，其餘計入應用及共享記憶體。';

  @override
  String get memoryReleased => '記憶體已釋放';

  @override
  String memoryReleasedSize(Object size) {
    return '已釋放 $size';
  }

  @override
  String get releaseMemoryFailed => '釋放記憶體失敗';

  @override
  String get dialog => '對話框';

  @override
  String get cancel => '取消';

  @override
  String get fileIsUpdate => '檔案有修改，是否儲存修改';

  @override
  String get profileHasUpdate => '配置檔案已經修改，是否關閉自動更新？';

  @override
  String get hasCacheChange => '是否緩存修改';

  @override
  String get copySuccess => '複製成功';

  @override
  String get copyLink => '複製連結';

  @override
  String get exportFile => '匯出檔案';

  @override
  String get cacheCorrupt => '緩存已損壞，是否清空？';

  @override
  String get detectionTip => '依賴第三方api，僅供參考';

  @override
  String get listen => '監聽';

  @override
  String get undo => '撤銷';

  @override
  String get redo => '重做';

  @override
  String get lineWrap => '自動換行';

  @override
  String get none => '無';

  @override
  String get advancedConfig => '進階配置';

  @override
  String get addRule => '新增規則';

  @override
  String get content => '內容';

  @override
  String get ruleTarget => '規則目標';

  @override
  String get exitDefault => '預設';

  @override
  String get customExit => '自定義出口';

  @override
  String get inputExitName => '輸入出口名稱';

  @override
  String get scriptFailed => '腳本運行失敗';

  @override
  String get sourceIp => '源IP';

  @override
  String get noResolve => '不解析IP';

  @override
  String get saveChanges => '是否儲存更改？';

  @override
  String get applyNow => '立即應用';

  @override
  String get applied => '已應用';

  @override
  String get cannotSave => '無法儲存';

  @override
  String get navigationBarStyle => '底欄';

  @override
  String get floating => '懸浮';

  @override
  String get docked => '固定';

  @override
  String get slide => '滑動';

  @override
  String get fade => '淡入';

  @override
  String get pureBlack => '純黑';

  @override
  String get customColor => '自定義顏色';

  @override
  String get colorStyle => '配色風格';

  @override
  String get grid => '網格';

  @override
  String get spectrum => '光譜';

  @override
  String get sliders => '滑塊';

  @override
  String get hue => '色相';

  @override
  String get saturation => '飽和度';

  @override
  String get brightness => '亮度';

  @override
  String get hex => '十六進制';

  @override
  String get monochromeScheme => '單色';

  @override
  String get vividStyle => '鮮明';

  @override
  String get tintedStyle => '氛圍';

  @override
  String get softStyle => '柔和';

  @override
  String get developerMode => '開發者模式';

  @override
  String get developerModeEnableTip => '開發者模式已啟用。';

  @override
  String get messageTest => '消息測試';

  @override
  String get messageTestTip => '這是一條消息。';

  @override
  String get crashTest => '崩潰測試';

  @override
  String get crashDetected => '檢測到崩潰';

  @override
  String crashDetectedTip(Object name) {
    return '應用連續兩次未能完成啟動。為打斷崩潰循環，已取消選取配置 $name，並跳過本次自動配置，你可以隨時重新選取它。';
  }

  @override
  String get launchInterrupted => '啟動未完成';

  @override
  String get launchInterruptedTip => '應用上次在啟動過程中意外退出。已跳過本次自動配置，你可以手動啟動重試。';

  @override
  String get clearData => '清除資料';

  @override
  String get textScale => '文本縮放';

  @override
  String get textScalePreview => '應用內的文字將以這個大小顯示';

  @override
  String get followSystem => '跟隨系統';

  @override
  String get internet => '互聯網';

  @override
  String get systemApp => '系統應用';

  @override
  String get noNetworkApp => '無網絡應用';

  @override
  String get restoreStrategy => '恢復策略';

  @override
  String get restoreStrategyOverride => '覆蓋';

  @override
  String get restoreStrategyCompatible => '兼容';

  @override
  String get logsTest => '日誌測試';

  @override
  String emptyTip(Object label) {
    return '$label不能為空';
  }

  @override
  String urlTip(Object label) {
    return '$label必須為URL';
  }

  @override
  String get invalidLinkTip => '不是有效的訂閱連結或代理分享連結';

  @override
  String numberTip(Object label) {
    return '$label必須為數字';
  }

  @override
  String numberRangeTip(Object label, Object min, Object max) {
    return '$label必須在 $min 到 $max 之間';
  }

  @override
  String get interval => '間隔';

  @override
  String existsTip(Object label) {
    return '$label當前已存在';
  }

  @override
  String maxLengthTip(Object label, Object max) {
    return '$label最多$max個字符';
  }

  @override
  String get singleImport => '單條匯入';

  @override
  String get batchImport => '批量匯入';

  @override
  String get batchUrlInputTip => '每行一個URL';

  @override
  String get batchLinkInputTip => '每行一個連結';

  @override
  String batchPreviewTip(Object count, Object skipped) {
    return '將新增 $count 項，跳過 $skipped 項已存在';
  }

  @override
  String lineIssueTip(Object line, Object message) {
    return '第 $line 行：$message';
  }

  @override
  String singleValueTip(Object label) {
    return '$label只能是一項';
  }

  @override
  String deleteTip(Object label) {
    return '確定刪除當前$label嗎？';
  }

  @override
  String deleteMultipTip(Object label) {
    return '確定刪除已選取的$label嗎？';
  }

  @override
  String nullTip(Object label) {
    return '暫無$label';
  }

  @override
  String get script => '腳本';

  @override
  String get color => '顏色';

  @override
  String get unnamed => '未命名';

  @override
  String get pleaseEnterScriptName => '請輸入腳本名稱';

  @override
  String get mixedPort => '混合埠';

  @override
  String get socksPort => 'Socks埠';

  @override
  String get redirPort => 'Redir埠';

  @override
  String get tproxyPort => 'Tproxy埠';

  @override
  String portTip(Object label) {
    return '$label 必須在 1024 到 49151 之間';
  }

  @override
  String get portConflictTip => '請輸入不同的埠';

  @override
  String get import => '匯入';

  @override
  String get importFile => '通過檔案匯入';

  @override
  String get importUrl => '通過URL匯入';

  @override
  String get startFromScratch => '從零開始';

  @override
  String details(Object label) {
    return '$label詳情';
  }

  @override
  String get creationTime => '建立時間';

  @override
  String get process => '進程';

  @override
  String get host => '主機';

  @override
  String get destination => '目標地址';

  @override
  String get destinationGeoIP => '目標地理定位';

  @override
  String get destinationIPASN => '目標IP ASN';

  @override
  String get specialProxy => '特殊代理';

  @override
  String get specialRules => '特殊規則';

  @override
  String get remoteDestination => '遠程目標';

  @override
  String get networkType => '網絡類型';

  @override
  String get proxyChains => '代理鏈';

  @override
  String get log => '日誌';

  @override
  String get connection => '連線';

  @override
  String get request => '請求';

  @override
  String get connected => '已連線';

  @override
  String get disconnected => '已斷開';

  @override
  String get connecting => '連線中…';

  @override
  String get restartCoreTip => '您確定要重啟核心嗎？';

  @override
  String get forceRestartCoreTip => '您確定要強制重啟核心嗎？';

  @override
  String get dnsHijacking => 'DNS劫持';

  @override
  String get coreStatus => '核心狀態';

  @override
  String get appendSystemDns => '追加系統DNS';

  @override
  String get editRule => '編輯規則';

  @override
  String get addedRules => '附加規則';

  @override
  String get addedRulesAfterScript => '在腳本之後插入，排在配置規則前面';

  @override
  String get controlGlobalAddedRules => '控制全局附加規則';

  @override
  String get quickActions => '快捷操作';

  @override
  String get rulePresetBlockQuic => '屏蔽 QUIC';

  @override
  String get rulePresetBlockStun => '屏蔽 STUN';

  @override
  String get rulePresetBlockDot => '屏蔽 DNS over TLS';

  @override
  String get rulePresetBlockLoopback => '防止代理迴環';

  @override
  String get rulePresetSystemServicesDirect => 'Apple 與 Microsoft 直連';

  @override
  String get rulePresetBittorrentDirect => 'BT 下載直連';

  @override
  String get rulePresetLanDirect => '局域網直連';

  @override
  String get extendScript => '擴展腳本';

  @override
  String get goToConfigureScript => '前往配置腳本';

  @override
  String get goToConfigureAddedRules => '前往配置附加規則';

  @override
  String get editGlobalRules => '編輯全局規則';

  @override
  String get confirmForceCrashCore => '確定要強制崩潰核心？';

  @override
  String get confirmClearAllData => '確定要清除所有資料？';

  @override
  String get loading => '加載中…';

  @override
  String yearsAgo(num count) {
    return '$count 年前';
  }

  @override
  String monthsAgo(num count) {
    return '$count 個月前';
  }

  @override
  String daysAgo(num count) {
    return '$count 天前';
  }

  @override
  String hoursAgo(num count) {
    return '$count 小時前';
  }

  @override
  String minutesAgo(num count) {
    return '$count 分鐘前';
  }

  @override
  String get justNow => '剛剛';

  @override
  String yearsAgoShort(num count) {
    return '$count 年前';
  }

  @override
  String monthsAgoShort(num count) {
    return '$count 個月前';
  }

  @override
  String daysAgoShort(num count) {
    return '$count 天前';
  }

  @override
  String hoursAgoShort(num count) {
    return '$count 小時前';
  }

  @override
  String minutesAgoShort(num count) {
    return '$count 分鐘前';
  }

  @override
  String get noLongerRemind => '不再提示';

  @override
  String get turnOn => '開啟';

  @override
  String get turnOff => '關閉';

  @override
  String get vpnConfigChangeDetected => 'VPN 相關配置已改動，點擊重啟';

  @override
  String get restart => '重啟';

  @override
  String get speedStatistics => '網速統計';

  @override
  String get resetPageChangesTip => '當前頁面存在更改，確定重設嗎？';

  @override
  String get customProfile => '自定義';

  @override
  String get customResources => '自定義';

  @override
  String get unknownNetworkError => '未知網絡錯誤';

  @override
  String get backupFromNewerVersion => '該備份來自更高版本的應用，請先更新應用再恢復';

  @override
  String get networkTimeoutError => '請求超時，請檢查網絡或代理後重試';

  @override
  String get networkHostLookupError => '無法解析伺服器地址，請確認連結正確且 DNS 可用';

  @override
  String get monochromeIcon => '單色圖示';

  @override
  String get networkConnectionError => '無法連線到伺服器，請檢查網絡連線或代理設定';

  @override
  String get networkTlsError => '安全連線失敗，伺服器證書可能無效，或連線被攔截';

  @override
  String get networkCancelledError => '請求已取消';

  @override
  String networkAccessDeniedError(Object code) {
    return '伺服器拒絕訪問（HTTP $code），連結可能已過期或憑據有誤';
  }

  @override
  String networkNotFoundError(Object code) {
    return '該地址下沒有內容（HTTP $code），請確認連結是否正確';
  }

  @override
  String get networkRateLimitedError => '請求過於頻繁（HTTP 429），請稍後再試';

  @override
  String networkServerError(Object code) {
    return '伺服器出現問題（HTTP $code），請稍後再試';
  }

  @override
  String networkBadResponseError(Object code) {
    return '伺服器拒絕了請求（HTTP $code）';
  }

  @override
  String networkRequestFailed(Object detail) {
    return '網絡請求失敗：$detail';
  }

  @override
  String get invalidBackupFile => '無效備份檔案';

  @override
  String get pruneCache => '修剪緩存';

  @override
  String get backupAndRestore => '備份與恢復';

  @override
  String get restore => '恢復';

  @override
  String get restoreSuccess => '恢復成功';

  @override
  String get restoreOnlyConfig => '僅恢復配置檔案';

  @override
  String get restoreAllData => '恢復所有資料';

  @override
  String get addProfile => '新增配置';

  @override
  String get delayTest => '延遲測試';

  @override
  String get proxyGroupEmpty => '策略組為空';

  @override
  String get confirmExitWindow => '確定要退出當前視窗嗎？';

  @override
  String get optional => '可選';

  @override
  String get maxFailedTimes => '最大失敗次數';

  @override
  String get testInterval => '測試間隔';

  @override
  String get excludeFilter => '排除篩選';

  @override
  String get expectedStatus => '預期狀態';

  @override
  String get strategy => '策略';

  @override
  String get tolerance => '容差';

  @override
  String get inputProxyGroupName => '輸入策略組名稱';

  @override
  String get helperCorruptTip => 'Helper 服務不可用，無法啟用 TUN 模式，請重新安裝 FlClash。';

  @override
  String get tunAuthorizationFailed => '虛擬網卡授權失敗，已關閉。';

  @override
  String get sudoPasswordTitle => '輸入 sudo 密碼';

  @override
  String coreBlockedByPolicyTip(Object code) {
    return 'Windows 拒絕運行 FlClashCore.exe（錯誤 $code）。智能應用控制、AppLocker 等應用控制策略會攔截未簽名程式，請在該策略中放行 FlClash 或關閉策略後重試。';
  }

  @override
  String get coreBlockedBySmartAppControlTip =>
      'Windows 智能應用控制攔截了未簽名的 FlClashCore.exe。請開啟 Windows 安全中心 → 應用和瀏覽器控制 → 智能應用控制設定，選擇「關閉」後重新啟動 FlClash。智能應用控制關閉後無法再開啟，除非重裝 Windows。';

  @override
  String get hideFromList => '從清單中隱藏';

  @override
  String get testWhenUsed => '使用時測試';

  @override
  String get disableUDP => '停用UDP';

  @override
  String get confirmDeleteProxyGroup => '確定要刪除當前策略組嗎？';

  @override
  String get ruleEmpty => '規則為空';

  @override
  String get inputRuleContent => '輸入規則內容';

  @override
  String get ruleSet => '規則集';

  @override
  String get selectRuleSet => '請選擇規則集';

  @override
  String get splitStrategy => '分流策略';

  @override
  String get selectSplitStrategy => '請選擇分流策略';

  @override
  String get noResolveHostname => '不解析主機名';

  @override
  String get matchSourceIp => '匹配來源IP';

  @override
  String get basicInfo => '基礎資訊';

  @override
  String get additionalParameters => '附加參數';

  @override
  String get proxyType => '代理類型';

  @override
  String get basicStrategy => '基礎策略';

  @override
  String get editProxy => '編輯代理';

  @override
  String get addNodes => '新增節點';

  @override
  String get addProxyGroup => '新增策略組';

  @override
  String get editProxyGroup => '編輯策略組';

  @override
  String get iconUrl => '圖示連結';

  @override
  String get iconRecords => '圖示記錄';

  @override
  String get custom => '自定義';

  @override
  String get ruleActionDomainDesc => '匹配完整域名';

  @override
  String get ruleActionDomainSuffixDesc => '匹配域名後綴';

  @override
  String get ruleActionDomainKeywordDesc => '匹配域名關鍵字';

  @override
  String get ruleActionDomainRegexDesc => '使用域名正則表達式匹配';

  @override
  String get ruleActionDomainWildcardDesc => '通配符匹配，僅支持*和?通配符';

  @override
  String get ruleActionGeositeDesc => '匹配 Geosite 內的域名';

  @override
  String get ruleActionIpCidrDesc => '匹配 IP 地址範圍';

  @override
  String get ruleActionIpCidr6Desc => '匹配 IP 地址範圍，IP-CIDR6 只是一個別名';

  @override
  String get ruleActionIpSuffixDesc => '匹配 IP 後綴範圍';

  @override
  String get ruleActionIpAsnDesc => '匹配 IP 所屬 ASN';

  @override
  String get ruleActionGeoipDesc => '匹配 IP 所屬國家代碼';

  @override
  String get ruleActionSrcGeoipDesc => '匹配來源 IP 所屬國家代碼';

  @override
  String get ruleActionSrcIpAsnDesc => '匹配來源 IP 所屬 ASN';

  @override
  String get ruleActionSrcIpCidrDesc => '匹配來源 IP 地址範圍';

  @override
  String get ruleActionSrcIpSuffixDesc => '匹配來源 IP 後綴範圍';

  @override
  String get ruleActionDstPortDesc => '匹配請求目標埠範圍';

  @override
  String get ruleActionSrcPortDesc => '匹配請求來源埠範圍';

  @override
  String get ruleActionInPortDesc => '匹配入站埠';

  @override
  String get ruleActionInTypeDesc => '匹配入站類型';

  @override
  String get ruleActionInUserDesc => '匹配入站用户名，支持使用 / 分隔多個用户名';

  @override
  String get ruleActionInNameDesc => '匹配入站名稱';

  @override
  String get ruleActionRematchNameDesc => '匹配重匹配名稱，多個名稱用/分隔';

  @override
  String get ruleActionProcessPathDesc => '使用完整進程路徑匹配';

  @override
  String get ruleActionProcessPathRegexDesc => '使用進程路徑正則表達式匹配';

  @override
  String get ruleActionProcessPathWildcardDesc => '使用進程路徑通配符匹配，僅支持*和?通配符';

  @override
  String get ruleActionProcessNameDesc => '使用進程匹配，在Android平台可以匹配包名';

  @override
  String get ruleActionProcessNameRegexDesc => '使用進程名稱正則表達式匹配，在Android平台可以匹配包名';

  @override
  String get ruleActionProcessNameWildcardDesc => '使用進程名稱通配符匹配，僅支持*和?通配符';

  @override
  String get ruleActionUidDesc => '匹配 Linux USER ID';

  @override
  String get ruleActionNetworkDesc => '匹配TCP或者UDP';

  @override
  String get ruleActionDscpDesc => '匹配DSCP標記（僅限 tproxy udp 入站）';

  @override
  String get ruleActionRuleSetDesc => '引用規則集合，需配置rule-providers';

  @override
  String get ruleActionAndDesc => '邏輯規則 AND';

  @override
  String get ruleActionOrDesc => '邏輯規則 OR';

  @override
  String get ruleActionNotDesc => '邏輯規則 NOT';

  @override
  String get ruleActionSubRuleDesc => '匹配至子規則，需要注意括號的使用';

  @override
  String get ruleActionMatchDesc => '匹配所有請求，無需條件';

  @override
  String get contentNotEmpty => '內容不能為空';

  @override
  String get splitStrategyNotEmpty => '分流策略不能為空';

  @override
  String get timeout => '超時';

  @override
  String get delayFailed => '失敗';

  @override
  String invalidSubRule(Object subRule) {
    return '$subRule 是一個無效的SUB_RULE';
  }

  @override
  String invalidPolicy(Object target) {
    return '$target 是一個無效的策略';
  }

  @override
  String invalidProxyProvider(Object providerName) {
    return '$providerName 是一個無效的代理集';
  }

  @override
  String invalidRuleSet(Object ruleSet) {
    return '$ruleSet 不是有效的規則集';
  }

  @override
  String get invalidNetworkContent => '僅支持 tcp 或 udp';

  @override
  String get invalidRangeContent => '請輸入數字或範圍，如 80 或 8000-9000，多個用 / 分隔';

  @override
  String get invalidDscpContent => 'DSCP 標記不能超過 63';

  @override
  String get invalidCidrContent => '請輸入 CIDR 格式的 IP 段，如 192.168.0.0/16';

  @override
  String get invalidPortRangeContent => '請輸入埠或範圍，如 443 或 8000-9000';

  @override
  String get invalidHostContent => '請輸入域名或 IP 地址';

  @override
  String get invalidListenContent => '請輸入地址和埠，如 0.0.0.0:1053';

  @override
  String invalidProxy(Object proxyName) {
    return '$proxyName 是一個無效的代理';
  }

  @override
  String get locationPermissionRequired => '需要位置權限';

  @override
  String locationPermissionGuide(Object appName) {
    return '1. 開啟 系統設定 > 隱私與安全性\n2. 選擇 定位服務\n3. 在右側清單中找到並勾選 $appName\n\n完成設定後，返回應用即可正常使用。感謝您的配合。';
  }

  @override
  String get prerequisites => '前置條件';

  @override
  String get ignoreBatteryOptimization => '忽略電池優化';

  @override
  String get locationPermission => '位置權限';

  @override
  String get locationPermissionDesc =>
      '根據系統要求，獲取Wi-Fi名稱需要您授予位置權限。Android 上請選擇“始終允許”，否則應用在後台時無法獲取 Wi-Fi 名稱。';

  @override
  String get excludeSsids => '排除SSIDs';

  @override
  String get excludeSsidsDesc => '連線到被排除 SSID 的 Wi-Fi 時，將會自動切換應用運行狀態。';

  @override
  String get ssidsEmpty => 'SSIDs為空';

  @override
  String get onDemand => '按需運行';

  @override
  String get locationPermissionDeniedMessage =>
      '位置權限已被拒絕，無法獲取當前 Wi-Fi 名稱。請前往系統設定手動開啟位置權限。';

  @override
  String get addSsid => '新增SSID';

  @override
  String get editSsid => '編輯SSID';

  @override
  String get authorized => '已授權';

  @override
  String get tapToAuthorize => '點擊授權';

  @override
  String get suspended => '掛起中…';

  @override
  String get resourceUpdateInterval => '自動更新間隔';

  @override
  String get resourceUpdateIntervalTip => '自動更新間隔必須大於0';

  @override
  String get hours => '小時';

  @override
  String get minutes => '分鐘';

  @override
  String get geoResources => 'Geo';

  @override
  String geoSkipped(Object name) {
    return '$name 已是最新版本';
  }

  @override
  String geoUpdated(Object name) {
    return '$name 已更新';
  }

  @override
  String secondsCount(num count) {
    return '$count 秒';
  }

  @override
  String proxiesCount(num count, Object label) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$label 個代理',
    );
    return '$_temp0';
  }

  @override
  String rulesCount(num count, Object label) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$label 條規則',
    );
    return '$_temp0';
  }

  @override
  String proxyGroupsCount(num count, Object label) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$label 個策略組',
    );
    return '$_temp0';
  }

  @override
  String get changelogBreaking => '重大變更';

  @override
  String get changelogFeatures => '新功能';

  @override
  String get changelogFixes => '問題修復';

  @override
  String get changelogPerformance => '性能優化';

  @override
  String get changelogReverts => '已回滾';

  @override
  String get close => '關閉';

  @override
  String get back => '返回';

  @override
  String get minimize => '最小化';

  @override
  String get maximize => '最大化';

  @override
  String get unmaximize => '向下還原';

  @override
  String get pinWindow => '視窗置頂';

  @override
  String get unpinWindow => '取消置頂';

  @override
  String get exitFullScreen => '退出全屏';

  @override
  String get torch => '手電筒';

  @override
  String get pickFromAlbum => '從相冊選擇';

  @override
  String get scrollToSelected => '滾動到已選';

  @override
  String get showMore => '展開';

  @override
  String get showLess => '收起';

  @override
  String get previousMatch => '上一個匹配';

  @override
  String get nextMatch => '下一個匹配';

  @override
  String get clearSearch => '清除搜尋';

  @override
  String get noSearchResults => '沒有匹配的結果';

  @override
  String get noActiveConnections => '暫無活動連線';

  @override
  String get noFailedConnections => '暫無失敗的連線';

  @override
  String get noFailedDnsQueries => '暫無失敗的DNS查詢';

  @override
  String get noCachedDnsQueries => '暫無命中緩存的DNS查詢';

  @override
  String get noFailedHttpRequests => '暫無失敗的 HTTP 請求';

  @override
  String get noRewrittenHttpRequests => '暫無改寫過的 HTTP 請求';

  @override
  String get showPassword => '顯示密碼';

  @override
  String get hidePassword => '隱藏密碼';

  @override
  String get authorize => '授權';

  @override
  String get installedAppsPermissionRequired => '需要讀取應用清單權限';

  @override
  String get installedAppsPermissionDesc =>
      '當前系統在授權前不會提供已安裝的應用清單，授權後即可配置分應用代理。';

  @override
  String get installedAppsPermissionDeniedMessage =>
      '讀取應用清單權限已被拒絕，無法獲取已安裝的應用。請前往系統設定手動開啟。';

  @override
  String get outboundIp => '出站 IP';

  @override
  String get ipAddress => 'IP 地址';

  @override
  String get ipQualityLevel => '等級';

  @override
  String get ipQualityGood => '優';

  @override
  String get ipQualityNormal => '普通';

  @override
  String get ipQualityRisky => '風險';

  @override
  String get ipType => '類型';

  @override
  String get ipTypeResidential => '住宅';

  @override
  String get ipTypeMobile => '移動網絡';

  @override
  String get ipTypeBusiness => '商業';

  @override
  String get ipTypeHosting => '機房';

  @override
  String get ipFlags => '命中標記';

  @override
  String get ipFlagProxy => '代理';

  @override
  String get ipFlagVpn => 'VPN';

  @override
  String get ipFlagTor => 'Tor';

  @override
  String get ipFlagAbuser => '濫用記錄';

  @override
  String get ipOrganization => '組織';

  @override
  String get ipAsn => 'ASN';

  @override
  String get ipQualitySource => '採用來源';

  @override
  String get ipQualitySources => '各來源';

  @override
  String get ipQualityFailed => '類型查詢失敗';

  @override
  String get ipQualityRetry => '重新查詢';

  @override
  String get ipSourceNoType => '無法判定類型';

  @override
  String get ipSourceRateLimited => '限流';

  @override
  String get ipSourceIpMismatch => '出站 IP 不一致';

  @override
  String get hideIp => '隱藏 IP';

  @override
  String get editorUnavailable => '編輯器不可用';

  @override
  String get replace => '替換';

  @override
  String get replaceAll => '全部替換';

  @override
  String get cameraPermissionRequired => '需要相機權限';

  @override
  String get cameraPermissionDesc => '請在系統設定中允許訪問相機以掃描二維碼，或從相冊選擇二維碼圖片。';

  @override
  String get cameraUnavailable => '相機不可用';

  @override
  String get retry => '重試';

  @override
  String get invalidProfileQrcode => '該二維碼不包含配置檔案連結';

  @override
  String get dnsQueries => 'DNS 查詢';

  @override
  String get recordType => '記錄類型';

  @override
  String get answers => '應答';

  @override
  String get responseCode => '響應碼';

  @override
  String get error => '錯誤';

  @override
  String get initiator => '發起方';

  @override
  String get cache => '緩存';

  @override
  String get yes => '是';

  @override
  String get no => '否';

  @override
  String get nonTextProviderFile => '該外部資源不是文本檔案';

  @override
  String get addCustomProxy => '新增代理';

  @override
  String get definitionNotMap => '配置必須是包含 name 和 type 的 YAML 映射';

  @override
  String get ruleTextInvalid => '規則必須以受支持的類型開頭，例如 DOMAIN,example.com,DIRECT';

  @override
  String get ruleListInvalid =>
      '規則必須是 YAML 清單，每項一條規則，例如 - DOMAIN,example.com,DIRECT';

  @override
  String get shareLinksInvalid => '無法從連結中讀取代理';

  @override
  String shareLinkUnreadable(Object link) {
    return '無法從 $link 中讀取代理';
  }

  @override
  String proxiesProfileLabel(Object name, Object count) {
    return '$name 等 $count 個代理';
  }

  @override
  String get singleShareLinkOnly => '這裏只能填寫一條連結，多條請在清單的快速編輯中填寫';

  @override
  String get username => '用戶名稱';

  @override
  String get emptyFallback => '空組兜底';

  @override
  String get defaultSelected => '預設已選取';

  @override
  String get hashByInUser => '按入站用户哈希';

  @override
  String get appProxiesEmpty => '暫無本地代理';

  @override
  String get nodes => '節點';

  @override
  String get localProxies => '本地代理';

  @override
  String get customIssueEmptyName => '名稱為空';

  @override
  String customIssueReservedName(Object name) {
    return '$name 是內置策略名，不能在此使用';
  }

  @override
  String customIssueDuplicateName(Object name) {
    return '名稱 $name 已被其他代理或策略組使用';
  }

  @override
  String customIssueCoreRejected(Object message) {
    return '內核無法解析該代理：$message';
  }

  @override
  String customIssueMissingProxies(Object names) {
    return '以下代理或策略不存在：$names';
  }

  @override
  String customIssueMissingProviders(Object names) {
    return '以下代理集不存在：$names';
  }

  @override
  String get customIssueNoProxySource => '未選擇任何代理或代理集，內核會拒絕該策略組';

  @override
  String customIssueGroupLoop(Object path) {
    return '策略組之間存在循環引用：$path';
  }

  @override
  String customIssueInvalidEmptyFallback(Object name) {
    return '空組兜底只能是代理，$name 不存在或是策略組';
  }

  @override
  String customIssueInvalidFilter(Object name, Object message) {
    return '$name不是有效的正則：$message';
  }

  @override
  String customIssueMissingDialer(Object name) {
    return '撥號代理 $name 不存在';
  }

  @override
  String customIssueDialerLoop(Object proxy, Object target) {
    return '$proxy 經 $target 撥號，而 $target 又會回到 $proxy，形成環路';
  }

  @override
  String dialerProxyLoopStopped(Object name) {
    return '經 $name 撥號會繞回使用它的代理，連線已中止';
  }

  @override
  String customIssuesSummary(Object count) {
    return '$count 項存在問題，應用配置可能失敗';
  }

  @override
  String providerInUse(Object label, Object profiles) {
    return '$label 仍被 $profiles 使用，刪除後這些配置會異常。確定刪除嗎？';
  }

  @override
  String proxyGroupInUse(Object label) {
    return '$label 仍被當前配置的規則、策略組、撥號代理、DNS 或 NTP 引用，刪除後這些引用會失效。確定刪除嗎？';
  }

  @override
  String proxiesRemovedTip(Object removed) {
    return '以下代理將被刪除：$removed。改了名字的行按新代理處理，自定義配置中對被刪除代理的引用會標為缺失。確定應用嗎？';
  }

  @override
  String proxiesReplacedTip(Object removed, Object added) {
    return '以下代理將被刪除：$removed。以下代理將新增：$added。改了名字的行按新代理處理，自定義配置中對被刪除代理的引用會標為缺失。確定應用嗎？';
  }

  @override
  String get fontSize => '大小';

  @override
  String get large => '大';

  @override
  String get extraLarge => '超大';

  @override
  String get switchProfile => '切換配置';

  @override
  String get lastUpdated => '上次更新';

  @override
  String get filters => '篩選';

  @override
  String get label => '標籤';

  @override
  String get regex => '正則';

  @override
  String get matchCase => '區分大小寫';

  @override
  String get iconSets => '圖示集';

  @override
  String get invalidIconSet => '不是有效的圖示集';

  @override
  String get recommendedIcons => '推薦';

  @override
  String get localImage => '本地圖片';

  @override
  String get iconSetsEmptyTip => '暫無圖示集，可在「自定義配置資源 → 圖示集」中新增';

  @override
  String get outbound => '出站';

  @override
  String get strictRoute => '嚴格路由';

  @override
  String get congestionController => 'TCP 擁塞控制';

  @override
  String get congestionControllerDesc => 'TCP 擁塞控制僅在 mips 棧生效。';

  @override
  String get routeExcludeAddress => '排除路由地址';

  @override
  String get keepAliveIdle => 'TCP 保持活動空閒時間';

  @override
  String get disableKeepAlive => '停用 TCP 保持活動';

  @override
  String get routingMark => '路由標記';

  @override
  String get strictRouteDesc => '關閉 IPv6 時，嚴格路由會阻斷本機的 IPv6 連線。';

  @override
  String get initFailed => '啟動失敗';

  @override
  String get initFailedTip =>
      'FlClash 啟動時出錯，無法繼續運行。可以複製錯誤詳情用於反饋；如果問題反覆出現，清除資料後通常可以重新啟動。';

  @override
  String get errorDetails => '錯誤詳情';

  @override
  String get stackTrace => '堆棧資訊';

  @override
  String get clearDataAndExitTip => '將刪除所有配置、設定和本地資料，隨後關閉應用。重新開啟即可從頭開始。';

  @override
  String clearDataFailed(Object detail) {
    return '清除資料失敗：$detail';
  }

  @override
  String get bypassPrivateRoute => '繞過私有路由地址';

  @override
  String get disableIcmpForwarding => '停用ICMP轉發';

  @override
  String get disableIcmpForwardingDesc => '停用 ICMP 轉發後，ping 不再顯示真實延遲。';

  @override
  String get excludeInterface => '排除網卡';

  @override
  String get includeInterface => '包含網卡';

  @override
  String get includeInterfaceDesc => '設定後排除網卡不再生效。';

  @override
  String get includeUid => '包含用户 ID';

  @override
  String get excludeUid => '排除用户 ID';

  @override
  String get excludeSrcPort => '排除源埠';

  @override
  String get excludeDstPort => '排除目標埠';

  @override
  String get udpTimeout => 'UDP 超時';

  @override
  String get udpTimeoutDesc => 'UDP 超時以秒為單位，僅在 gvisor、system 和 mixed 棧生效。';

  @override
  String get dnsHijackDesc => '未新增時劫持所有發往 53 埠的 DNS 請求（any:53）。';

  @override
  String get tunOverrideDesc => '新增的項覆寫所有配置的設定，自定義配置自己的項優先。';

  @override
  String get generalOverrideDesc => '新增的項覆寫所有配置的對應設定。';

  @override
  String get profileTunSettingsDesc => '僅作用於當前配置，優先於網絡設定中的覆寫項。';

  @override
  String settingsCount(num count) {
    return '$count 項設定';
  }

  @override
  String sectionsInEffect(Object count) {
    return '$count 項生效';
  }

  @override
  String itemsCount(num count) {
    return '$count 項';
  }

  @override
  String get additionalPrefix => '名稱前綴';

  @override
  String get additionalSuffix => '名稱後綴';

  @override
  String get skipCertVerify => '跳過證書驗證';

  @override
  String get ipVersion => 'IP 版本';

  @override
  String get addFilters => '新增篩選';

  @override
  String failedItem(Object label, Object message) {
    return '$label：$message';
  }

  @override
  String failedCount(Object count) {
    return '$count 項失敗，點擊查看';
  }

  @override
  String get importConfigInvalid => '此檔案不是可匯入的配置';

  @override
  String get importConfigReplaceTip => '匯入會替換此配置現有的策略組、規則和設定';

  @override
  String get networkName => '網絡名稱';

  @override
  String get networkSecret => '網絡密碼';

  @override
  String get peers => '初始節點';

  @override
  String get virtualIpv4 => '虛擬 IPv4';

  @override
  String get hostname => '主機名';

  @override
  String get exitNodes => '出口節點';

  @override
  String get cipher => '加密方式';

  @override
  String get protocol => '協議';

  @override
  String get protocolParam => '協議參數';

  @override
  String get obfs => '混淆';

  @override
  String get obfsParam => '混淆參數';

  @override
  String get obfsPassword => '混淆密碼';

  @override
  String get obfsMode => '混淆模式';

  @override
  String get obfsHost => '混淆主機';

  @override
  String get plugin => '插件';

  @override
  String get pluginMode => '插件模式';

  @override
  String get pluginHost => '插件主機';

  @override
  String get pluginPath => '插件路徑';

  @override
  String get pluginUsername => '插件用户名';

  @override
  String get pluginPassword => '插件密碼';

  @override
  String get pluginCipher => '插件加密方式';

  @override
  String get privateKey => '私鑰';

  @override
  String get publicKey => '公鑰';

  @override
  String get privateKeyPassphrase => '私鑰密碼';

  @override
  String get preSharedKey => '預共享密鑰';

  @override
  String get secretKey => '密鑰';

  @override
  String get transport => '傳輸協議';

  @override
  String get uploadBandwidth => '上行帶寬';

  @override
  String get downloadBandwidth => '下行帶寬';

  @override
  String get protocolVersion => '協議版本';

  @override
  String get portHopping => '埠跳躍';

  @override
  String get hopInterval => '跳躍間隔';

  @override
  String get congestionControl => '擁塞控制';

  @override
  String get udpRelayMode => 'UDP 中繼模式';

  @override
  String get allowedIps => '允許的 IP';

  @override
  String get remoteDnsResolve => '遠程 DNS 解析';

  @override
  String get clientFingerprint => '客户端指紋';

  @override
  String get requestHeaders => '請求頭';

  @override
  String transportHeaders(Object transport) {
    return '$transport 請求頭';
  }

  @override
  String get required => '必填';

  @override
  String get ageSecretKey => 'age 私鑰';

  @override
  String get ageEncryptedProfile => '配置已加密';

  @override
  String get ageSecretKeyRequiredTip => '該配置已用 age 加密，需要 age 私鑰才能解密';

  @override
  String get currentOutboundDesc => '含啟動鍵，不可移除';

  @override
  String get running => '運行中';

  @override
  String get root => 'Root';

  @override
  String get notRunning => '未運行';

  @override
  String trafficPeak(Object value) {
    return '峯值 $value';
  }

  @override
  String trafficTotal(Object value) {
    return '累計 $value';
  }

  @override
  String get ipQualityShort => '質素';

  @override
  String get ipTypeUnknown => '類型未知';

  @override
  String get tapIconToRetry => '點擊圖示重試';

  @override
  String get networkTakeover => '網絡接管';

  @override
  String portValue(Object port) {
    return '埠 $port';
  }

  @override
  String serviceAbnormalCount(num count) {
    return '$count 項異常';
  }

  @override
  String get serviceAllAvailable => '全部可用';

  @override
  String get serviceShownOnDashboard => '顯示在儀表盤';

  @override
  String groupTimeoutCount(Object count) {
    return '$count 超時';
  }

  @override
  String get groupCountUnit => '個';

  @override
  String groupCount(num count) {
    return '$count 個';
  }

  @override
  String get proxyGroupsAfterStart => '啟動後在這裏顯示策略組';

  @override
  String get usedShort => '已用';

  @override
  String profileUpdatedAt(Object time) {
    return '更新於 $time';
  }

  @override
  String profileExpiresIn(Object date, num days) {
    return '$date 到期，剩餘 $days 天';
  }

  @override
  String profileDaysLeft(num days) {
    return '剩餘 $days 天';
  }

  @override
  String get target => '目標';

  @override
  String get outboundExit => '出口';

  @override
  String get duration => '時長';

  @override
  String get traffic => '流量';

  @override
  String get totalDownload => '下載總量';

  @override
  String get totalUpload => '上載總量';

  @override
  String get initiatorShort => '發起';

  @override
  String get result => '結果';

  @override
  String get elapsed => '耗時';

  @override
  String get connectionStats => '連線統計';

  @override
  String get connectionStatsDesc => '實時連線、最近請求、DNS查詢';

  @override
  String get memoryInfoDesc => '應用與內核佔用的記憶體';

  @override
  String get editDashboard => '編輯儀表盤';

  @override
  String get done => '完成';

  @override
  String get dashboardAddableSection => '可新增';

  @override
  String customImportDroppedSubRules(num count, Object label) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '自定義配置不支持子規則，已丟棄 $label 條 SUB-RULE 規則',
    );
    return '$_temp0';
  }

  @override
  String get autoInclude => '自動包含';

  @override
  String get allReferencedProxies => '全部被引用的代理';

  @override
  String get allReferencedProxyProviders => '全部被引用的代理集';

  @override
  String get clearDnsCache => '清除DNS緩存';

  @override
  String get dnsCacheCleared => 'DNS緩存已清除';

  @override
  String get clearDnsCacheFailed => '清除DNS緩存失敗';

  @override
  String get select => '選取';

  @override
  String get preferred => '首選';

  @override
  String get addToLocalProxies => '新增到本地代理';

  @override
  String addedToLocalProxies(Object name) {
    return '已將 $name 新增到本地代理';
  }

  @override
  String alreadyInLocalProxies(Object name) {
    return '本地代理中已有 $name';
  }

  @override
  String get mitm => 'MITM';

  @override
  String get httpsDecryption => 'HTTPS 解密';

  @override
  String get httpCapture => '抓包';

  @override
  String get httpCaptureNoHosts => '在“主機名”中新增主機後才會記錄。';

  @override
  String get httpCaptureLimit => '最多記錄條數';

  @override
  String get httpCaptureMemoryOnly => '僅儲存在記憶體中';

  @override
  String get httpRequests => 'HTTP 請求';

  @override
  String httpRequestCount(int count) {
    return '$count 個 HTTP 請求';
  }

  @override
  String latestHttpRequest(String request) {
    return '最近一次 $request';
  }

  @override
  String get httpRequestsMissing => '抓包開啟前發出或已被清除的請求不在清單中。';

  @override
  String get noHttpRequests => '還沒有請求';

  @override
  String get noHttpRequestsHint => '這條連線已經解密，上面的 HTTP 請求會出現在這裏';

  @override
  String get httpRequestCleared => '這條請求的記錄已清除';

  @override
  String get httpCaptureOff => '抓包未開啟';

  @override
  String get inProgress => '進行中';

  @override
  String get method => '方法';

  @override
  String get originalUrl => '原 URL';

  @override
  String get httpTiming => '耗時';

  @override
  String get httpWaiting => '等待響應';

  @override
  String get httpReceiving => '接收';

  @override
  String get requestBody => '請求體';

  @override
  String get response => '響應';

  @override
  String get responseBody => '響應體';

  @override
  String get responseHeaders => '響應頭';

  @override
  String get matchedRules => '命中的規則';

  @override
  String get overview => '概覽';

  @override
  String get viewAll => '查看全部';

  @override
  String get copyAsBase64 => '複製為 Base64';

  @override
  String get copyAsCurl => '複製為 cURL';

  @override
  String get closeConnection => '關閉連線';

  @override
  String get copyHost => '複製主機';

  @override
  String get copyDestination => '複製目標地址';

  @override
  String get copyRequest => '複製請求';

  @override
  String get copyResponse => '複製響應';

  @override
  String get copyResponseBody => '複製響應體';

  @override
  String get httpBodyProtobufGuess => '按 Protobuf 解析，沒有 .proto：只有字段編號，類型是推測的。';

  @override
  String get exportHar => '匯出 HAR';

  @override
  String get mitmAddRejectRule => '新增拒絕規則';

  @override
  String get mitmAddMapLocalRule => '新增本地映射規則';

  @override
  String get httpExportPrivateTitle => '包含隱私資訊';

  @override
  String get httpExportPrivate => '請求裏可能有 Cookie、令牌、密碼和表單內容，分享前請確認內容和對象。';

  @override
  String get mitmRuleCopiedForStash => '這個模塊是 Stash 覆寫，規則已複製，請手動新增。';

  @override
  String get binaryData => '二進制資料';

  @override
  String get httpBodyNotKept => '記憶體緊張時未記錄這段內容。';

  @override
  String get httpBodyTruncated => '只記錄了這段內容的開頭部分。';

  @override
  String httpBodyUndecoded(Object encoding) {
    return '無法解碼 $encoding，顯示的是傳輸時的原始資料。';
  }

  @override
  String get mitmEnableTip =>
      '開啟後，FlClash 能讀取發往被解密主機的全部內容，包括 Cookie 和密碼。請只為需要改寫的主機開啟。';

  @override
  String get generateCertificate => '生成證書';

  @override
  String get regenerateCertificate => '重新生成證書';

  @override
  String get regenerateCertificateTip =>
      '新證書會替換當前證書，FlClash 會盡量把當前證書從本機信任的根證書中移除。信任當前證書的其他設備都需要安裝新證書。';

  @override
  String get exportCertificate => '匯出證書';

  @override
  String get installCertificate => '安裝到系統';

  @override
  String get installCertificateSuccess => '證書已安裝';

  @override
  String validUntil(Object date) {
    return '有效期至 $date';
  }

  @override
  String get mitmCertificateExportTip => '匯出後在要解密的設備上信任此證書。';

  @override
  String get mitmTrustReady => '已信任';

  @override
  String get mitmTrustUntrusted => '未完全信任';

  @override
  String get mitmTrustNotInstalled => '未安裝';

  @override
  String get mitmTrustChecking => '正在檢查…';

  @override
  String get mitmCertificateAndroidReadyTip => '只有信任用户證書的應用（多為瀏覽器）會被解密。';

  @override
  String get mitmAndroidRootDesc => '未 root 時只解密信任用户證書的應用。';

  @override
  String get mitmCertificateLinuxTip => 'Flatpak 版瀏覽器需要手動匯入匯出的證書。';

  @override
  String mitmCertutilMissing(Object command) {
    return 'Chrome 和 Firefox 使用自己的證書庫，需要 certutil：$command';
  }

  @override
  String mitmMissingStores(Object stores) {
    return '尚未加入：$stores';
  }

  @override
  String get httpRequestsReadFailed => '無法讀取請求';

  @override
  String get requestBodyReadFailed => '無法讀取請求體';

  @override
  String get responseBodyReadFailed => '無法讀取響應體';

  @override
  String mitmGrpcOverLimit(Object size) {
    return '解壓後超過 $size MB，顯示壓縮資料';
  }

  @override
  String mitmUntrustedStores(Object stores) {
    return '已安裝但未信任：$stores';
  }

  @override
  String get mitmSystemStoreFailed => '無法把證書加入系統信任的根證書';

  @override
  String get mitmRootUntilReboot =>
      '未找到可保留證書的 Magisk、KernelSU 或 APatch，重啟手機後需要重新安裝。';

  @override
  String get mitmRootPendingReboot => '證書將在重啟手機後生效。';

  @override
  String get mitmInstallSystemCaTip =>
      '檢測到 root，證書將以 Magisk、KernelSU 或 APatch 模塊“FlClash MITM CA”加入系統信任的根證書。之後本機所有應用都會信任它，持有其私鑰的人可以解密本機的 HTTPS 流量。如需撤銷，可重新生成證書，或在 root 管理器中移除該模塊並重啟。若拒絕 root 授權，將改為安裝用户證書。';

  @override
  String get mitmInstallUserCaTip =>
      '未檢測到 root，證書只能安裝為用户證書。只有信任用户證書的應用（多為瀏覽器）會被解密，其他應用訪問列出的主機會失敗，請不要列出它們的主機。Android 11 起需在系統設定中手動完成安裝。';

  @override
  String mitmCertificateSavedTip(Object fileName) {
    return '已將 $fileName 儲存到“下載”。請在系統設定的“安全 › 加密與憑據 › 安裝證書 › CA 證書”中安裝。';
  }

  @override
  String get openSettings => '開啟設定';

  @override
  String mitmRemoveOldCertificateTip(Object name) {
    return '請在系統設定的“安全 › 加密與憑據 › 信任的憑據 › 用户”中移除舊證書 $name，再安裝新證書。';
  }

  @override
  String mitmOldCertificateLeftTip(Object name) {
    return '無法移除舊證書 $name，請自行從信任的根證書中移除。';
  }

  @override
  String mitmOldSystemCertificateLeftTip(Object name) {
    return '舊證書 $name 仍在系統信任的證書中。請在 root 管理器中允許 FlClash 使用 root 後重新生成，或在其中移除“FlClash MITM CA”模塊並重啟。';
  }

  @override
  String get removeCertificate => '移除證書';

  @override
  String get removeCertificateSuccess => '已移除證書';

  @override
  String get mitmSystemStoreRemoveFailed => '無法把證書從系統信任的根證書中移除';

  @override
  String get mitmRemoveInSettings => '在系統設定中移除';

  @override
  String mitmRemoveUserCertificateTip(Object name) {
    return 'Android 不允許應用移除用户證書。請在“安全 › 加密與憑據 › 信任的憑據 › 用户”中移除 $name。';
  }

  @override
  String get mitmCannotRemove => '無法移除';

  @override
  String get mitmRemoveSystemCertificateTip =>
      '證書由 root 模塊“FlClash MITM CA”加入系統。請在 root 管理器中允許 FlClash 使用 root 後再試，或在其中移除該模塊並重啟手機。';

  @override
  String get mitmDecryptHost => '解密此主機';

  @override
  String mitmDecryptHostTip(Object host) {
    return '要把 $host 加入主機名清單嗎？之後 FlClash 能讀取發往它的內容，包括 Cookie 和密碼。';
  }

  @override
  String get mitmClientRefusedCertificate => '客户端拒絕了證書。請安裝證書；如果應用固定了證書，請排除此主機。';

  @override
  String get mitmExcludeHost => '排除解密';

  @override
  String mitmExcludeHostTip(Object host) {
    return '要把 -$host 加到主機名清單頂部嗎？之後不再解密該主機。';
  }

  @override
  String get urlRewrite => 'URL 重寫';

  @override
  String get headerRewrite => 'Header 重寫';

  @override
  String get bodyRewrite => 'Body 重寫';

  @override
  String get mapLocal => '本地映射';

  @override
  String get requestBodyMock => '請求體替換';

  @override
  String get clientSourceAddress => '客户端地址';

  @override
  String get skipVerifyHostname => '不校驗證書的主機';

  @override
  String get mitmModules => '模塊';

  @override
  String get mitmModule => '模塊';

  @override
  String get mitmModuleInvalid =>
      '這不是 Surge 模塊、Loon 插件、Quantumult X 片段或 Stash 覆寫';

  @override
  String get arguments => '參數';

  @override
  String get mitmRoutingRules => '分流規則';

  @override
  String get mitmIgnoredLines => '忽略的行';

  @override
  String get mitmModuleRulesDesc => '先於配置自身的規則匹配。';

  @override
  String get mitmRequestRulesDesc =>
      'URL-REGEX 和 USER-AGENT 規則改作 URL 重寫，HTTPS 只對主機名中的主機生效。';

  @override
  String mitmModuleSystemTip(Object system) {
    return '為 $system 編寫，部分行可能不適用於本設備。';
  }

  @override
  String mitmModuleRequirementTip(Object requirement) {
    return '模塊要求 $requirement，本設備不滿足，可能無法按預期工作。';
  }

  @override
  String mitmExitModules(Object modules) {
    return '來自模塊：$modules';
  }

  @override
  String get mitmModuleRiskTitle => '啟用此模塊？';

  @override
  String get mitmNetworkRisk => '啟用時會覆蓋下列網絡設定。';

  @override
  String mitmSkipVerifyRisk(Object hosts) {
    return '開啟後，將不再校驗下列主機的伺服器證書，冒充這些伺服器的連線不會被發現：$hosts';
  }

  @override
  String mitmClientSourceRisk(Object addresses) {
    return '它只為這些客户端解密：$addresses。開啟 TUN 時，本機應用經 TUN 地址連入 FlClash，可能因此不再解密。';
  }

  @override
  String get mitmClientSourceTunTip => '開啟 TUN 時，需包含 TUN 地址才能解密本機應用。';

  @override
  String get mitmNetworkChanges => '網絡設定';

  @override
  String mitmChangeReplace(Object values) {
    return '替換為 $values';
  }

  @override
  String mitmChangeInsert(Object values) {
    return '在前面新增 $values';
  }

  @override
  String mitmChangeAppend(Object values) {
    return '新增 $values';
  }

  @override
  String get mitmChangeOverridesYours => '會蓋過你的設定';

  @override
  String mitmChangeReplacedBy(Object module) {
    return '已被模塊 $module 覆蓋';
  }

  @override
  String mitmSkipSection(Object section) {
    return '不支持 [$section] 段';
  }

  @override
  String get mitmSkipSetting => '不支持此設定';

  @override
  String get mitmSkipScriptType => '不支持此類腳本';

  @override
  String get mitmSkipRule => '不支持此規則類型';

  @override
  String get mitmSkipHttpRulePolicy =>
      'URL-REGEX 和 USER-AGENT 規則只能用 REJECT 類策略';

  @override
  String get mitmSkipFinalRule => '模塊的規則排在最前面，兜底規則會蓋住後面的所有規則';

  @override
  String get mitmSkipDeviceRule => '這類規則依賴 FlClash 讀不到的設備或網絡資訊';

  @override
  String get mitmSkipRequirement => '這一行的使用條件在本設備上不滿足';

  @override
  String get mitmSkipManagedCa => 'CA 證書由 FlClash 管理，模塊不能更改';

  @override
  String get mitmSkipProxies => '模塊不能修改節點和策略組';

  @override
  String get mitmSkipAppOnly => '這是原 App 獨有的功能，FlClash 沒有對應項';

  @override
  String get mitmSkipReflect => 'FlClash 不能把資料包原路彈回';

  @override
  String get mitmSkipConditional => '不支持條件重寫';

  @override
  String get mitmSkipSkipVerifyAll => '不會對全部主機關閉證書校驗';

  @override
  String get mitmSkipRelativeData => '此行引用的檔案不是附件，請改用 URL 或新增為附件';

  @override
  String get mitmSkipNotDownloaded => '其檔案尚未下載';

  @override
  String get mitmSkipUnreadable => '無法識別此行';

  @override
  String get mitmAddLocalFile => '新增本地檔案';

  @override
  String get mitmNewModule => '新建模塊';

  @override
  String get mitmAttachments => '附件';

  @override
  String get mitmAttachmentsDesc => '行內按檔案名引用附件，如 script-path=a.js。';

  @override
  String mitmFileTooLarge(Object size) {
    return '檔案大於 $size MB';
  }

  @override
  String get mitmSkipDisabled => '已被參數關閉';

  @override
  String get mitmSkipEvent => '不支持此事件';

  @override
  String get mitmRunScript => '立即運行';

  @override
  String get mitmScriptCron => '定時';

  @override
  String get mitmScriptEvent => '事件';

  @override
  String get mitmScriptGeneric => '通用';

  @override
  String get mitmExcluded => '排除';

  @override
  String get mitmScriptNoOutput => '腳本已運行完畢，沒有輸出';

  @override
  String get mitmScriptRiskTitle => '運行此模塊的腳本？';

  @override
  String get mitmModulesTurnedOff => '模塊已關閉';

  @override
  String mitmModuleTurnedOffDesc(Object name) {
    return '$name 的更新帶來了你未同意過的腳本或網絡改動';
  }

  @override
  String mitmModulesTurnedOffDesc(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個模塊的更新帶來了你未同意過的腳本或網絡改動',
    );
    return '$_temp0';
  }

  @override
  String get mitmScriptRisk =>
      '它的腳本能讀取並修改所匹配主機的流量，包括 Cookie 和令牌，還能自行發送請求。只在信任其來源時開啟。開啟後，它之後的更新會直接生效。';

  @override
  String get mitmModuleUnreadableRisk => '無法讀取模塊檔案，不清楚它會改動什麼。只在信任其來源時開啟。';

  @override
  String get skipServerCertVerify => '跳過伺服器證書驗證';

  @override
  String get blockQuic => '阻止 QUIC';

  @override
  String get http2 => 'HTTP/2';

  @override
  String get decryptUntrusted => '本機未信任時也解密';

  @override
  String invalidOfCount(Object invalid, Object total) {
    return '$total 條中 $invalid 條無效';
  }

  @override
  String get batchLineInputTip => '每行一項';

  @override
  String get downloadingUpdate => '正在下載更新';

  @override
  String get updateFailed => '更新失敗';

  @override
  String get updateDownloadTest => '更新下載測試';

  @override
  String get liveStatusTest => '實時狀態卡片測試';

  @override
  String get updateDownloadStarted => '已開始下載更新，可在首頁查看進度';

  @override
  String get updateReady => '更新已就緒';

  @override
  String get updateReadyTip => '更新已下載，點擊安裝';

  @override
  String get stopUpdateDownloadTip => '要停止下載更新嗎？';

  @override
  String get forceRestartCoreAsk => '強制重啟核心？';

  @override
  String get forceRestartCoreAskDesc => '進行中的連線會斷開';

  @override
  String get stopUpdateDownloadDesc => '已下載的部分會被刪除';

  @override
  String get stopDownload => '停止';

  @override
  String get updateInstallFailed => '無法安裝更新，可以前往發佈頁手動下載。';

  @override
  String get updateNotVerified => '下載的更新未通過校驗。';

  @override
  String get updateRestartTip => 'FlClash 將關閉以安裝更新，完成後自動重新開啟。';

  @override
  String get updateDownloadFailed => '無法下載更新。';

  @override
  String get updateFileMissing => '未找到更新檔案，請在發佈頁手動下載。';

  @override
  String get defaultNameserverDesc => '用於解析其他 DNS 伺服器的域名，只能填寫 IP 地址。';

  @override
  String get nameserverDesc =>
      '預設使用的 DNS 伺服器，如 223.5.5.5、tls://1.1.1.1、https://dns.google/dns-query。';

  @override
  String get fallbackDesc => 'Nameserver 的結果被 Fallback 過濾判定為污染時，改用這些伺服器的結果。';

  @override
  String get proxyServerNameserverDesc => '僅用於解析代理伺服器的域名。';

  @override
  String get proxyServerNameserverPolicyDesc =>
      '匹配的代理伺服器域名改用此處指定的 DNS 伺服器，優先於 Proxy Server Nameserver。';

  @override
  String get directNameserverDesc => '用於解析直連連線的域名。';

  @override
  String get nameserverPolicyDesc =>
      '匹配的域名改用此處指定的 DNS 伺服器，優先於 Nameserver 和 Fallback。';

  @override
  String get fakeipFilterDesc =>
      '這些域名不使用 Fake-IP，返回真實 IP；過濾模式為 whitelist 時則只有它們使用 Fake-IP。';

  @override
  String get fallbackFilterGeositeDesc => '屬於這些 GeoSite 分類的域名直接使用 Fallback 解析。';

  @override
  String get fallbackFilterIpcidrDesc =>
      'Nameserver 返回這些網段內的 IP 時，改用 Fallback 的結果。';

  @override
  String get fallbackFilterDomainDesc => '這些域名直接使用 Fallback 解析。';

  @override
  String get liveStatus => '實時狀態';

  @override
  String get coreStopped => '核心已停止';

  @override
  String get coreStoppedDesc => '應用與核心的連線已斷開';

  @override
  String coreStoppedWithReason(Object reason) {
    return '應用與核心的連線已斷開：$reason';
  }

  @override
  String mixedPortReset(Object value, Object port) {
    return '混合埠不能是 $value，已恢復為 $port';
  }

  @override
  String get restartCore => '重啟核心';

  @override
  String get installUpdate => '安裝更新';

  @override
  String liveStatusPosition(Object index, Object count) {
    return '第 $index 項，共 $count 項';
  }

  @override
  String get coreStarting => '正在啟動核心';

  @override
  String get coreStartingDesc => '正在連線核心';

  @override
  String get coreRunning => '核心運行中';

  @override
  String get coreRunningDesc => '應用已連線到核心';

  @override
  String get forceRestartCore => '強制重啟';

  @override
  String get vpnPermissionNotGranted =>
      '未獲得 VPN 權限，VPN 沒有啟動。其他應用設為始終開啟的 VPN 時也會如此。';

  @override
  String get vpnServiceStartFailed => 'VPN 服務無法啟動。';

  @override
  String get requestPath => '路徑';

  @override
  String get statusCode => '狀態碼';

  @override
  String get contentKind => '類型';

  @override
  String get httpRewritten => '已改寫';

  @override
  String get httpAnswerReject => '拒絕';

  @override
  String get httpAnswerRedirect => '重定向';

  @override
  String get httpAnswerScript => '腳本響應';

  @override
  String get httpBodyText => '文本';

  @override
  String get httpBodyImage => '圖片';

  @override
  String get regexReplace => '正則替換';

  @override
  String get owningConnection => '所屬連線';

  @override
  String get selectHttpRequest => '選擇一個請求';

  @override
  String get selectHttpRequestHint => '這裏會顯示它的請求、響應和耗時';

  @override
  String httpConditionShows(String count) {
    return '將篩出 $count 個請求';
  }

  @override
  String httpConditionValuesIn(String field) {
    return '當前請求裏的$field';
  }

  @override
  String get httpConditionTip => '同一字段的條件滿足其一即可，不同字段的都要滿足。';

  @override
  String get shadowRemarkRequired => '備註（名稱）不能為空';

  @override
  String get shadowAddressRequired => '地址不能為空';

  @override
  String get shadowPortRange => '埠必須是 1–65535';

  @override
  String get shadowUuidRequired => 'UUID 不能為空';

  @override
  String get shadowPasswordRequired => '密碼不能為空';

  @override
  String get shadowNodeNameExists => '已有同名節點';

  @override
  String shadowSaveFailed(String error) {
    return '儲存失敗：$error';
  }

  @override
  String shadowDeleteNodeConfirm(String name) {
    return '刪除節點「$name」？';
  }

  @override
  String shadowDeleteFailed(String error) {
    return '刪除失敗：$error';
  }

  @override
  String get shadowParseLinkFailed => '無法解析這條連結';

  @override
  String get shadowShareLinkUnavailable => '這個節點無法生成分享連結';

  @override
  String get shadowDialerProxy => '代理通過';

  @override
  String get shadowSubscription => '訂閱';

  @override
  String get shadowNode => '節點';

  @override
  String get shadowAddNode => '新增節點';

  @override
  String get shadowEditServer => '編輯伺服器';

  @override
  String get shadowSave => '儲存';

  @override
  String get shadowSubscriptionNodeReadonly => '訂閱節點由訂閱提供，欄位唯讀；僅可設定「代理通過」。';

  @override
  String get shadowPasteLink => '貼上連結';

  @override
  String get shadowParseLink => '解析連結';

  @override
  String get shadowType => '型別';

  @override
  String get shadowAlgorithm => '演算法';

  @override
  String get shadowPlugin => '外掛';

  @override
  String get shadowPluginOptions => '外掛選項';

  @override
  String get shadowTcpFastOpen => 'TCP 快速開啟';

  @override
  String get shadowUdpForward => 'UDP 轉發';

  @override
  String get shadowRemark => '備註';

  @override
  String get shadowOptional => '可選';

  @override
  String get shadowBelongsToSubscription => '所屬訂閱';

  @override
  String get shadowShareServer => '分享伺服器';

  @override
  String get shadowCopyUrl => '複製網址';

  @override
  String get shadowGroups => '分組';

  @override
  String get shadowNoGroupsYet => '還沒有分組。點 + 新增，或從下方匯入 app.conf。';

  @override
  String shadowMemberCount(int count) {
    return '成員 $count';
  }

  @override
  String shadowFilterHits(int count) {
    return '過濾命中 $count';
  }

  @override
  String get shadowNotActive => '未生效';

  @override
  String get shadowRules => '規則';

  @override
  String get shadowNoRulesYet => '還沒有規則。目前只有預設：GEOIP,CN 直連，其餘走總開關。';

  @override
  String get shadowMasterSwitch => '總開關';

  @override
  String get shadowMoveUp => '上移';

  @override
  String get shadowMoveDown => '下移';

  @override
  String get shadowTools => '工具';

  @override
  String get shadowTestRule => '測試規則';

  @override
  String get shadowImportAppConf => '匯入 app.conf';

  @override
  String get shadowViewGeneratedConfig => '查看生成配置';

  @override
  String get shadowCopyGeneratedConfig => '複製生成配置';

  @override
  String get shadowExportGeneratedConfig => '匯出生成配置';

  @override
  String get shadowRestoreDefaultConfig => '恢復預設配置';

  @override
  String get shadowRestoreConfirmClear => '清除所有自訂分組與規則？訂閱、節點與鏈式設定不受影響。';

  @override
  String get shadowRestoreConfirmUndo => '此操作無法撤銷，確定恢復預設？';

  @override
  String get shadowRestoredDefault => '已恢復預設配置';

  @override
  String get shadowGroupNameRequired => '分組名稱不能為空';

  @override
  String shadowReservedName(String name) {
    return '「$name」是保留名稱';
  }

  @override
  String get shadowGroupNameExists => '已有同名分組';

  @override
  String get shadowInvalidFilterRegex => '過濾正則無效';

  @override
  String shadowDeleteGroupConfirm(String name) {
    return '刪除分組「$name」？指向它的規則會改指總開關。';
  }

  @override
  String get shadowAddGroup => '新增分組';

  @override
  String get shadowEditGroup => '編輯分組';

  @override
  String get shadowName => '名稱';

  @override
  String get shadowGroupNameHint => '如 日本AI';

  @override
  String get shadowGroupType => '類型';

  @override
  String get shadowTestUrl => '測速網址';

  @override
  String get shadowTestIntervalSeconds => '測速間隔（秒）';

  @override
  String get shadowNameFilter => '名稱過濾';

  @override
  String get shadowFilterHint => '正則，如 JP|日本';

  @override
  String get shadowMembersBySelection => '成員由下方勾選決定；填名稱過濾後，命中的節點也會加入。';

  @override
  String shadowFilterHitsNodes(int count) {
    return '過濾命中 $count 個節點（另加下方勾選的成員）。';
  }

  @override
  String get shadowInvalidFilterRegexNote => '過濾正則無效。';

  @override
  String get shadowGroupMembers => '分組成員';

  @override
  String get shadowLocalServers => '本地伺服器';

  @override
  String get shadowCurrentSelection => '目前選擇';

  @override
  String get shadowRuleValueRequired => '規則值不能為空';

  @override
  String get shadowIpCidrPrefix => 'IP-CIDR 需要帶 / 前綴長度';

  @override
  String get shadowDeleteRuleConfirm => '刪除這條規則？';

  @override
  String get shadowAddRule => '新增規則';

  @override
  String get shadowEditRule => '編輯規則';

  @override
  String get shadowValue => '值';

  @override
  String get shadowValueHint => '如 example.com';

  @override
  String get shadowTarget => '目標';

  @override
  String shadowImportedSummary(int groups, int rules) {
    return '已匯入 $groups 個分組、$rules 條規則';
  }

  @override
  String get shadowImportAppConfDesc =>
      '貼上 Shadowrocket 的 app.conf 內容，或從檔案選擇。只匯入 [Proxy Group] 與 [Rule]；節點由現有訂閱提供，分組成員按節點名對應。';

  @override
  String get shadowChooseFromFile => '從檔案選擇';

  @override
  String get shadowParse => '解析';

  @override
  String shadowParseResult(int groups, int rules) {
    return '解析結果：$groups 個分組、$rules 條規則';
  }

  @override
  String shadowGroupPreviewLine(
    String name,
    String type,
    int count,
    String filterPart,
  ) {
    return '分組 $name（$type，成員 $count$filterPart）';
  }

  @override
  String shadowGroupPreviewFilter(String filter) {
    return '，過濾 $filter';
  }

  @override
  String get shadowOverwriteImport => '覆蓋匯入';

  @override
  String get shadowMergeImport => '合併匯入';

  @override
  String get shadowGeneratedConfig => '生成配置';

  @override
  String shadowReadFailed(String error) {
    return '讀取失敗：$error';
  }

  @override
  String get shadowNoLocalNodes => '暫無本地節點';

  @override
  String shadowNodeCount(int count) {
    return '$count 個節點';
  }

  @override
  String get shadowTapPlusToAddNode => '點右上角 + 新增節點';

  @override
  String get shadowNoNodesTapInfo => '暫無節點，點 i 更新或檢查訂閱';

  @override
  String shadowTrafficUsed(String used, String total) {
    return '已用 $used / $total';
  }

  @override
  String shadowExpiresOn(String date) {
    return '到期 $date';
  }

  @override
  String shadowUpdatedAt(String time) {
    return '更新於 $time';
  }

  @override
  String shadowDirectFailedTip(String name) {
    return '「$name」直連失敗。此節點未設代理通過，若它需要經前置節點撥號，請在節點頁設定代理通過。';
  }

  @override
  String get shadowGoSettings => '設定';

  @override
  String get shadowNodeListLoadFailed => '節點清單讀取失敗，請稍後再試。';

  @override
  String get shadowNoNodesYet => '還沒有節點';

  @override
  String get shadowNoNodesDesc => '新增一個本地節點，或經 Subscribe 型別新增訂閱。';

  @override
  String get shadowAddSubscription => '新增訂閱';

  @override
  String get shadowModeConfig => '配置';

  @override
  String get shadowModeDirect => '直連';

  @override
  String get shadowModeGlobal => '全局';

  @override
  String get shadowGlobalRouting => '全域路由';

  @override
  String get shadowExpandSectionFirst => '先展開分段再測速';

  @override
  String get shadowConnectivityTest => '連通性測試';

  @override
  String get shadowTimeout => '超時';

  @override
  String get shadowSortByDelay => '按延遲排序';

  @override
  String get shadowCancelSortByDelay => '取消按延遲排序';

  @override
  String shadowNodeDialerInactive(String name) {
    return '$name · 代理通過未生效';
  }

  @override
  String get shadowOnDemand => '按需求連線';

  @override
  String get shadowAlwaysOn => '始終開啟';

  @override
  String get shadowAlwaysOnDesc =>
      '由系統控制：在系統 VPN 設定中為本應用開啟「始終開啟的 VPN」後，開機自動連線，VPN 斷線時系統會阻斷流量直至恢復。';

  @override
  String get shadowSystemVpnSettings => '系統 VPN 設定';

  @override
  String get shadowOnDemandDesc =>
      '連上清單中的 Wi-Fi 時自動暫停代理（例如家中網絡），離開後自動恢復。讀取 Wi-Fi 名稱需要定位權限。';

  @override
  String get shadowWifiPauseList => 'Wi-Fi 暫停清單';

  @override
  String get shadowNotSet => '未設定';

  @override
  String shadowNetworkCount(int count) {
    return '$count 個網絡';
  }

  @override
  String shadowNetworkCountSuspended(int count) {
    return '$count 個網絡（暫停中）';
  }

  @override
  String get shadowPlatformDifferences => '平台差異';

  @override
  String get shadowOnDemandPlatformDesc =>
      'Shadowrocket 的按需求規則（按域名或應用自動連線/斷開）依賴 iOS 的 NEOnDemandRule；Android 第三方 VPN 沒有等價機制，「睡眠時斷開」「顯示斷開資訊」亦無對應開關。最接近的組合是上面的系統始終開啟加 Wi-Fi 暫停。';

  @override
  String get shadowPortNumberRange => '埠需為 1–65535 的數字';

  @override
  String shadowTestFailed(String error) {
    return '測試失敗：$error';
  }

  @override
  String get shadowRuleTestDesc =>
      '輸入域名或 IP，按生成配置的規則順序判定命中哪一條、出口是哪個節點。IP 類規則會先解析域名再判定；進程、規則集等本頁無法判定的規則會列明。';

  @override
  String get shadowDomainOrIpHint => '域名或 IP，例如 example.com';

  @override
  String get shadowTargetPortOptional => '目標埠（可選）';

  @override
  String get shadowTesting => '測試中…';

  @override
  String get shadowTest => '測試';

  @override
  String get shadowNoRuleMatched => '沒有規則命中';

  @override
  String get shadowMatchedRule => '命中規則';

  @override
  String shadowViaUdpSubRule(String rule) {
    return '經 UDP 子規則 $rule';
  }

  @override
  String shadowTargetValue(String target) {
    return '目標：$target';
  }

  @override
  String shadowExitValue(String exit) {
    return '出口：$exit';
  }

  @override
  String shadowResolvedResult(String ips) {
    return '解析結果：$ips';
  }

  @override
  String get shadowGeoNotReady => 'Geo 資料檔未就緒，GEOSITE/GEOIP 規則未能判定';

  @override
  String get shadowUnjudgedRules => '以下規則在本頁未能判定，核心實際連線時可能先命中其中一條：';

  @override
  String get shadowDelayTest => '延遲測試';

  @override
  String get shadowTestMethod => '測試方法';

  @override
  String get shadowUnifiedDelay => '統一延遲';

  @override
  String get shadowTestUrlLabel => '測試網址';

  @override
  String get shadowDelayMethodDesc =>
      '核心以 HTTP 請求經代理計時；Shadowrocket 的 CONNECT 測試方法在 mihomo 沒有對應實現，故不提供切換。統一延遲開啟時，測試會扣除握手時間，數值較接近實際體驗。';

  @override
  String get shadowInvalidTestUrl => '請輸入有效的 http:// 或 https:// 網址';

  @override
  String get shadowTcpConcurrentDial => 'TCP 並發撥號';

  @override
  String get shadowTcpConcurrentDesc =>
      '開啟時，核心會同時嘗試節點解析出的多個地址，取最快接通的一個，減少單一地址不通時的等待。TCP 保活間隔在「隧道」頁調整。';

  @override
  String get shadowUdpForwardDesc =>
      '開啟時 UDP 按配置規則轉發；關閉時全部 UDP 直連。DNS 查詢仍由核心解析，不受此開關影響。';

  @override
  String get shadowEnableForwarding => '開啟轉發';

  @override
  String get shadowBlockStunDesc =>
      '阻止 STUN 請求（UDP/TCP 3478、5349 埠與 stun 域名），防止 WebRTC 洩漏真實 IP。';

  @override
  String get shadowDisableStun => '禁用 STUN';

  @override
  String get shadowAllowedPortsDesc =>
      '留空允許全部埠；填 0 不允許任何埠轉發；多個埠以逗號分隔，可用範圍如 1000-2000。未允許的 UDP 直連，允許的按配置規則走。轉發關閉時此項不生效。';

  @override
  String get shadowUdpTimeoutDesc =>
      'UDP 會話超時（秒），對應核心 TUN 的 udp-timeout。Shadowrocket 預設 30 秒；未設定時沿用核心預設，修改後即時生效。';

  @override
  String get shadowUdpNodeSupportDesc =>
      'UDP 轉發需要節點本身支援 UDP（見節點編輯頁的「UDP 轉發」開關）；不支援 UDP 的節點會令 UDP 連線失敗，TCP 不受影響。';

  @override
  String get shadowAllowedPorts => '允許埠';

  @override
  String get shadowAll => '全部';

  @override
  String get shadowPortsFormatError =>
      '格式不正確：用逗號分隔埠或範圍，如 53,443,1000-2000；0 表示全不允許。';

  @override
  String get shadowPortsHint => '留空 = 全部允許';

  @override
  String get shadowTimeoutLabel => '超時';

  @override
  String shadowSecondsValue(int value) {
    return '$value 秒';
  }

  @override
  String get shadowCoreDefault => '核心預設';

  @override
  String get shadowTimeoutRangeError => '請輸入 1–86400 之間的秒數。';

  @override
  String get shadowSecondsUnit => '秒';

  @override
  String get shadowOff => '關閉';

  @override
  String shadowEveryHours(int count) {
    return '每 $count 小時';
  }

  @override
  String get shadowUrlRequired => 'URL 不能為空';

  @override
  String get shadowUrlInvalid => 'URL 格式不正確';

  @override
  String get shadowMaxMustPositive => '最大值必須是正整數';

  @override
  String get shadowSubscriptionFallbackName => '訂閱';

  @override
  String shadowSubscriptionAddedUpdateFailed(String error) {
    return '訂閱已新增，但首次更新失敗：$error';
  }

  @override
  String get shadowSubscriptionUpdated => '訂閱已更新';

  @override
  String shadowUpdateFailed(String error) {
    return '更新失敗：$error';
  }

  @override
  String shadowDeleteSubscriptionConfirm(String name) {
    return '刪除訂閱「$name」？其節點會一併移除。';
  }

  @override
  String get shadowTriDefault => '預設';

  @override
  String get shadowTriOn => '開啟';

  @override
  String get shadowAutoUpdate => '自動更新';

  @override
  String get shadowMaxNodes => '最大值';

  @override
  String get shadowMaxNodesHint => '最大值說明';

  @override
  String get shadowMaxNodesDesc =>
      '限制此訂閱最多保留的節點數，超出部分按訂閱順序捨棄。留空表示不限制。經 provider 提供的節點不受此限。';

  @override
  String get shadowUserAgent => '用戶代理';

  @override
  String get shadowPassword => '密碼';

  @override
  String get shadowFilter => '過濾';

  @override
  String get shadowFilterHintKeywords => '關鍵字或正則';

  @override
  String get shadowSubscriptionOptionsDesc =>
      'UDP 轉發、允許不安全與 TCP 快速開啟會覆寫此訂閱每個節點的對應參數；「預設」保留訂閱原值。過濾以關鍵字（空格分隔）或正則比對節點名，只保留命中的節點。';

  @override
  String get shadowAllowInsecure => '允許不安全';

  @override
  String get shadowNodeCountLabel => '節點數';

  @override
  String get shadowTraffic => '流量';

  @override
  String get shadowExpiry => '到期';

  @override
  String get shadowLastUpdated => '上次更新';

  @override
  String get shadowUpdateNow => '立即更新';

  @override
  String get shadowDeleteSubscription => '刪除訂閱';

  @override
  String get shadowNeverUpdated => '未更新';

  @override
  String get shadowAdvanced => '高階';

  @override
  String get shadowTunnel => '隧道';

  @override
  String shadowWarnGroupLineUnparsable(String line) {
    return '分組行無法解析：$line';
  }

  @override
  String shadowWarnGroupDuplicate(String name) {
    return '分組「$name」重複，只保留第一個';
  }

  @override
  String shadowWarnGroupTypeUnsupported(String name, String type) {
    return '分組「$name」類型「$type」不受支援，已跳過';
  }

  @override
  String shadowWarnLoadBalanceConverted(String name) {
    return '分組「$name」的 load-balance 已轉為故障轉移';
  }

  @override
  String shadowWarnRuleLineUnparsable(String line) {
    return '規則行無法解析：$line';
  }

  @override
  String shadowWarnRuleTypeUnsupported(String type) {
    return '規則類型「$type」不受支援，已跳過';
  }

  @override
  String shadowWarnRuleTargetRemapped(String name) {
    return '規則目標「$name」不是已匯入分組，已改指總開關';
  }

  @override
  String shadowWarnGroupFilterInvalid(String name) {
    return '分組「$name」的過濾正則無效，已忽略';
  }

  @override
  String shadowWarnGroupNoMembers(String name) {
    return '分組「$name」沒有成員，未生成';
  }

  @override
  String shadowWarnGroupBuiltinName(String name) {
    return '分組「$name」與內建出站同名，未生成';
  }

  @override
  String shadowWarnDialerTargetMissing(String name) {
    return '節點「$name」的代理通過目標不存在，已忽略';
  }

  @override
  String shadowWarnDialerLoop(String name) {
    return '節點「$name」的代理通過形成回環，已忽略';
  }

  @override
  String shadowWarnDialerPendingSync(String name) {
    return '節點「$name」的代理通過待節點清單同步後生效';
  }

  @override
  String get shadowWarnSubscriptionFilterConflict =>
      '訂閱過濾與 provider 自帶多重 filter 衝突，已保留 provider 的';

  @override
  String shadowWarnGroupCycle(String name, String other) {
    return '分組「$name」與「$other」互相引用，已斷開一邊';
  }

  @override
  String shadowWarnRuleTargetMissing(String type, String ruleValue) {
    return '規則「$type,$ruleValue」的目標不存在，已跳過';
  }

  @override
  String shadowWarnRuleValueMissing(String type) {
    return '規則「$type」缺少值，已跳過';
  }

  @override
  String shadowWarnUdpPortsInvalid(String ports) {
    return 'UDP 允許埠「$ports」格式不正確，已忽略';
  }

  @override
  String get shadowGroupSelect => '手動選擇';

  @override
  String get shadowGroupUrlTest => '自動測速';

  @override
  String get shadowGroupFallback => '故障轉移';

  @override
  String get shadowNodeGone => '節點已不存在，請重新整理後再試';

  @override
  String get shadowSetupFallback => '已回退至上一份可用配置';
}

/// The translations for Chinese, as used in Hong Kong (`zh_HK`).
class AppLocalizationsZhHk extends AppLocalizationsZh {
  AppLocalizationsZhHk() : super('zh_HK');

  @override
  String get rule => '規則';

  @override
  String get rules => '規則';

  @override
  String get global => '全局';

  @override
  String get direct => '直連';

  @override
  String get dashboard => '首頁';

  @override
  String get proxies => '代理';

  @override
  String get profile => '配置';

  @override
  String get profiles => '配置';

  @override
  String get data => '資料';

  @override
  String get tools => '設定';

  @override
  String get logs => '日誌';

  @override
  String get resources => '資源';

  @override
  String get trafficUsage => '流量統計';

  @override
  String get networkSpeed => '網絡速度';

  @override
  String get outboundMode => '出站模式';

  @override
  String get serviceStatus => '服務狀態';

  @override
  String get serviceRestricted => '訪問受限';

  @override
  String get serviceAvailable => '可用';

  @override
  String get serviceUnavailable => '不可用';

  @override
  String get serviceFailed => '檢測失敗';

  @override
  String get serviceDisallowedIsp => '不允許的 ISP';

  @override
  String get serviceBlocked => '已被封禁';

  @override
  String get serviceUnsupportedRegion => '地區不支持';

  @override
  String get serviceOriginalsOnly => '僅限自制內容';

  @override
  String get serviceComingSoon => '即將上線';

  @override
  String get servicePending => '待檢測';

  @override
  String get serviceManage => '管理服務';

  @override
  String get serviceCheckAll => '全部檢測';

  @override
  String get upload => '上載';

  @override
  String get download => '下載';

  @override
  String get usedTraffic => '已用流量';

  @override
  String get totalTraffic => '總流量';

  @override
  String get expireTime => '到期時間';

  @override
  String get nullProfileDesc => '新增一個配置檔案後即可開始使用';

  @override
  String get settings => '設定';

  @override
  String get language => '語言';

  @override
  String get defaultText => '預設';

  @override
  String get more => '更多';

  @override
  String get other => '其他';

  @override
  String get about => '關於';

  @override
  String get en => 'English';

  @override
  String get ja => '日本語';

  @override
  String get ko => '한국어';

  @override
  String get zhHK => '繁體粵語';

  @override
  String get zhTW => '繁體中文';

  @override
  String get theme => '主題';

  @override
  String get extend => '擴展';

  @override
  String get runtimeConfig => '運行時配置';

  @override
  String get allowLan => '局域網代理';

  @override
  String get tun => '虛擬網卡';

  @override
  String get tunDesc => '虛擬網卡僅在管理員模式生效。';

  @override
  String get minimizeOnExit => '退出時最小化';

  @override
  String get autoLaunch => '自啟動';

  @override
  String get silentLaunch => '靜默啟動';

  @override
  String get autoRun => '自動運行';

  @override
  String get autoRunDesc => '自動運行會在開啟應用時啟動代理。';

  @override
  String get logcat => '日誌捕獲';

  @override
  String get logcatDesc => '關閉日誌捕獲會隱藏日誌入口。';

  @override
  String get autoCheckUpdate => '自動檢查更新';

  @override
  String get updateChannel => '更新渠道';

  @override
  String get updateChannelStable => '正式版';

  @override
  String get updateChannelPre => '預覽版';

  @override
  String get checkCertificate => '校驗 TLS 證書';

  @override
  String get checkCertificateDesc => '關閉證書校驗後，訂閱和備份可能遭中間人攻擊。';

  @override
  String get accessControl => '訪問控制';

  @override
  String get edit => '編輯';

  @override
  String get confirm => '確定';

  @override
  String get update => '更新';

  @override
  String get add => '新增';

  @override
  String get save => '儲存';

  @override
  String get delete => '刪除';

  @override
  String get seconds => '秒';

  @override
  String get qrcode => '二維碼';

  @override
  String get qrcodeDesc => '掃描二維碼獲取配置檔案';

  @override
  String get url => 'URL';

  @override
  String get link => '連結';

  @override
  String get file => '檔案';

  @override
  String get name => '名稱';

  @override
  String get profileNameNullValidationDesc => '請輸入配置名稱';

  @override
  String get rename => '重命名';

  @override
  String get profileUrlNullValidationDesc => '請輸入配置URL';

  @override
  String get profileUrlInvalidValidationDesc => '請輸入有效配置URL';

  @override
  String get autoUpdate => '自動更新';

  @override
  String get autoUpdateInterval => '自動更新間隔';

  @override
  String get profileAutoUpdateIntervalNullValidationDesc => '請輸入自動更新間隔時間';

  @override
  String get profileAutoUpdateIntervalInvalidValidationDesc => '請輸入有效間隔時間格式';

  @override
  String get themeMode => '主題模式';

  @override
  String get themeColor => '主題色彩';

  @override
  String get preview => '預覽';

  @override
  String get auto => '自動';

  @override
  String get light => '淺色';

  @override
  String get dark => '深色';

  @override
  String get importFromLink => '從連結匯入';

  @override
  String get sendFromPhone => '從手機發送';

  @override
  String get sendFromPhoneTip => '用手機相機掃描二維碼，在開啟的頁面裏貼上連結。兩台設備需要連在同一個網絡。';

  @override
  String get sendFromPhoneNoNetwork => '這台設備沒有連線局域網';

  @override
  String get sendFromPhonePermissionDenied =>
      '從手機接收連結需要「附近的設備」權限，FlClash 才能訪問局域網。請在應用設定中開啟。';

  @override
  String get sendFromPhonePageTitle => '把連結發送到 FlClash';

  @override
  String get sendFromPhonePageHint => '訂閱連結或代理分享連結';

  @override
  String get send => '發送';

  @override
  String get sendFromPhonePageSent => '已發送，請在另一台設備上確認匯入。';

  @override
  String get sendFromPhoneConfirmTitle => '匯入手機發來的連結？';

  @override
  String get shareQrcodeTip => '在另一台設備上用 FlClash 掃碼即可匯入此配置。';

  @override
  String get qrcodeTooLongTip => '連結過長，無法生成二維碼，請改用“複製連結”。';

  @override
  String get submit => '提交';

  @override
  String createProfileFromUrlTip(Object url) {
    return '是否要通過 $url 建立配置？';
  }

  @override
  String get create => '建立';

  @override
  String get pleaseUploadValidQrcode => '請上載有效的二維碼';

  @override
  String get blacklistMode => '黑名單模式';

  @override
  String get whitelistMode => '白名單模式';

  @override
  String get selectAll => '全選';

  @override
  String get cancelSelectAll => '取消全選';

  @override
  String get appAccessControl => '應用訪問控制';

  @override
  String get accessControlAllowDesc => '只允許已選取的應用進入 VPN';

  @override
  String get accessControlNotAllowDesc => '已選取的應用將會被排除在 VPN 之外';

  @override
  String get accessControlDisabledDesc => '應用訪問控制已關閉';

  @override
  String accessControlSelectedCount(num count) {
    return '已選 $count';
  }

  @override
  String get port => '埠';

  @override
  String get logLevel => '日誌等級';

  @override
  String get show => '顯示';

  @override
  String get exit => '退出';

  @override
  String get systemProxy => '系統代理';

  @override
  String get safeMode => '安全模式';

  @override
  String safeModeAppTitle(Object appName) {
    return '$appName（安全模式）';
  }

  @override
  String get project => '項目';

  @override
  String get core => '內核';

  @override
  String get tabAnimation => '選項卡動畫';

  @override
  String get desc => '基於ClashMeta的多平台代理客户端，簡單易用，開源無廣告。';

  @override
  String get startVpn => '正在啟動VPN…';

  @override
  String get stopVpn => '正在停止VPN…';

  @override
  String get localNetworkDeniedTip => '本地網絡權限被拒絕：已改用 gvisor 棧，局域網無法訪問。';

  @override
  String get compatible => '兼容模式';

  @override
  String get notSelectedTip => '目前代理組無法選取';

  @override
  String get changeProxyFailedTip => '切換代理失敗，已恢復上一次的選擇';

  @override
  String get databaseWriteFailedTip => '儲存更改失敗，已回滾';

  @override
  String get tip => '提示';

  @override
  String get account => '賬號';

  @override
  String get backup => '備份';

  @override
  String get backupSuccess => '備份成功';

  @override
  String get noInfo => '暫無資訊';

  @override
  String get pleaseBindWebDAV => '請綁定WebDAV';

  @override
  String get bind => '綁定';

  @override
  String get connectivity => '連通性：';

  @override
  String get webDAVConfiguration => 'WebDAV配置';

  @override
  String get address => '地址';

  @override
  String get addressTip => '請輸入有效的WebDAV地址';

  @override
  String get password => '密碼';

  @override
  String get authentication => '認證';

  @override
  String get authenticationSystemProxyDesc => '認證啟用時，系統代理不生效。';

  @override
  String get checkUpdate => '檢查更新';

  @override
  String get discoverNewVersion => '發現新版本';

  @override
  String get checkUpdateError => '當前應用已經是最新版了';

  @override
  String get goDownload => '前往下載';

  @override
  String get unknown => '未知';

  @override
  String get country => '區域';

  @override
  String get search => '搜尋';

  @override
  String get allowBypass => '允許應用繞過VPN';

  @override
  String get externalController => '外部控制器';

  @override
  String get externalControllerDesc => '外部控制器監聽 9090 埠。';

  @override
  String get externalControllerSecret => '外部控制器密鑰';

  @override
  String get ipv6Desc => '開啟 IPv6 後才會接收 IPv6 流量。';

  @override
  String get app => '應用';

  @override
  String get general => '常規';

  @override
  String get startupAndBackground => '啟動與後台';

  @override
  String get logsAndDiagnostics => '日誌與診斷';

  @override
  String get userAgent => '用户代理';

  @override
  String get unifiedDelay => '統一延遲';

  @override
  String get tcpConcurrent => 'TCP併發';

  @override
  String get geodataLoader => 'Geo低記憶體模式';

  @override
  String get requests => '請求';

  @override
  String get recentRequests => '最近請求';

  @override
  String get alwaysFindProcess => '始終查找進程';

  @override
  String get init => '初始化';

  @override
  String get infiniteTime => '長期有效';

  @override
  String get connections => '連線';

  @override
  String get liveConnections => '實時連線';

  @override
  String get speed => '速度';

  @override
  String get closeActiveConnections => '關閉全部活動連線';

  @override
  String closeActiveConnectionsTip(int count) {
    return '關閉全部 $count 條活動連線？正在使用它們的應用會自行重連，進行中的下載或通話可能中斷。';
  }

  @override
  String get connectionsAll => '全部';

  @override
  String get connectionsActive => '活動';

  @override
  String get connectionsFailed => '失敗';

  @override
  String get connectionsDecrypted => '已解密';

  @override
  String get connectionRuleGlobal => '全局模式';

  @override
  String get connectionRuleNone => '未經規則';

  @override
  String get failureRefused => '連線被拒絕';

  @override
  String get failureUnreachable => '不可達';

  @override
  String get failureDns => 'DNS 解析失敗';

  @override
  String get dnsNoSuchDomain => '域名不存在';

  @override
  String get dnsServerFailure => '上游出錯';

  @override
  String get dnsRefused => '上游拒絕了查詢';

  @override
  String get dnsTimedOut => '查詢超時';

  @override
  String get dnsBlockedByRule => '被規則攔截';

  @override
  String get failureHandshake => '握手失敗';

  @override
  String get failureOther => '其他錯誤';

  @override
  String get connectionClosed => '已關閉';

  @override
  String get timeline => '時間線';

  @override
  String get connectionInfo => '資訊';

  @override
  String get decryption => '解密';

  @override
  String connectionRuleIndex(Object number) {
    return '第 $number 條';
  }

  @override
  String get handshake => '握手';

  @override
  String get now => '現在';

  @override
  String get mitmCertificateRefused => '客户端拒絕了證書';

  @override
  String get connectionEndLocal => '本地關閉';

  @override
  String get connectionEndRemote => '對端關閉';

  @override
  String get connectionEndFinished => '已結束';

  @override
  String get connectionEndReset => '被重設';

  @override
  String get connectionEndCore => '被核心關閉';

  @override
  String get fakeIpMapping => 'fake-ip 映射';

  @override
  String get dnsFromHosts => '來自 hosts';

  @override
  String get condition => '條件';

  @override
  String get addCondition => '新增條件';

  @override
  String get conditionField => '字段';

  @override
  String get conditionContains => '包含';

  @override
  String get conditionEquals => '等於';

  @override
  String get conditionTip =>
      '同一字段的條件滿足其一即可，不同字段的都要滿足。搜尋框裏也能這樣寫：host:github.com -app:slack';

  @override
  String get conditionNotContains => '不包含';

  @override
  String get conditionNotEquals => '不等於';

  @override
  String get editCondition => '編輯條件';

  @override
  String conditionValuesIn(String field) {
    return '當前連線裏的$field';
  }

  @override
  String conditionShows(String count) {
    return '將篩出 $count 條連線';
  }

  @override
  String get conditionRows => '同一行滿足其一，各行都要滿足';

  @override
  String get clearAll => '清除全部';

  @override
  String get conditionOr => '或';

  @override
  String get selectConnection => '選擇一條連線';

  @override
  String get selectConnectionHint => '這裏會顯示它的時間線、HTTP 請求和連線資訊';

  @override
  String get selectDnsQuery => '選擇一次查詢';

  @override
  String get selectDnsQueryHint => '這裏會顯示它的應答、上游，以及相關的連線';

  @override
  String get relatedConnections => '相關的連線';

  @override
  String get upstream => '上游';

  @override
  String get dnsQueryFields => '查詢';

  @override
  String dnsQueryAskedBy(String initiator) {
    return '$initiator發起';
  }

  @override
  String get dnsConditionTip => '同一字段的條件滿足其一即可，不同字段的都要滿足。';

  @override
  String dnsConditionValuesIn(String field) {
    return '當前查詢裏的$field';
  }

  @override
  String dnsConditionShows(String count) {
    return '將篩出 $count 次查詢';
  }

  @override
  String get connectionPath => '鏈路';

  @override
  String get processPath => '進程路徑';

  @override
  String get proxyNode => '節點';

  @override
  String get closingTime => '關閉時間';

  @override
  String processUid(int uid) {
    return 'UID $uid';
  }

  @override
  String get onlyThisApp => '只看此應用';

  @override
  String get onlyThisDomain => '只看此域名';

  @override
  String get hideThisHost => '隱藏此主機';

  @override
  String get copySummary => '複製摘要';

  @override
  String get copyDomain => '複製域名';

  @override
  String get copyAnswers => '複製應答';

  @override
  String get viewHttp => '查看 HTTP';

  @override
  String get inbound => '入站';

  @override
  String get intranetIP => '內網 IP';

  @override
  String get view => '查看';

  @override
  String get cut => '剪下';

  @override
  String get copy => '複製';

  @override
  String get clipboardWriteFailed => '無法複製到剪貼板，所選內容可能過大';

  @override
  String get paste => '貼上';

  @override
  String get testUrl => '測速連結';

  @override
  String get delayTestTimeout => '延遲測試超時';

  @override
  String get sync => '同步';

  @override
  String get exclude => '從最近任務中隱藏';

  @override
  String get compact => '緊湊';

  @override
  String get tab => '分頁';

  @override
  String get list => '清單';

  @override
  String get delay => '延遲';

  @override
  String get style => '風格';

  @override
  String get size => '尺寸';

  @override
  String get sort => '排序';

  @override
  String get columns => '列數';

  @override
  String get proxyGroup => '策略組';

  @override
  String get go => '前往';

  @override
  String get externalLink => '外部連結';

  @override
  String get otherContributors => '其他貢獻者';

  @override
  String get appIconDesign => '應用圖示設計';

  @override
  String get autoCloseConnections => '自動關閉連線';

  @override
  String get onlyStatisticsProxy => '僅統計代理流量';

  @override
  String get showNotificationStopAction => '通知欄顯示停止按鈕';

  @override
  String get pureBlackMode => '純黑模式';

  @override
  String get sidebar => '側邊欄';

  @override
  String get backgroundBlur => '背景模糊';

  @override
  String get liquidGlass => '液態玻璃';

  @override
  String get keepAliveIntervalDesc => 'TCP保持活動間隔';

  @override
  String get entries => '個條目';

  @override
  String get local => '本地';

  @override
  String get remote => '遠程';

  @override
  String get mode => '模式';

  @override
  String get time => '時間';

  @override
  String get source => '來源';

  @override
  String get action => '操作';

  @override
  String get intelligentSelected => '智能選擇';

  @override
  String get clipboardImport => '剪貼板匯入';

  @override
  String get clipboardNoPackageNames => '剪貼板中沒有有效的包名';

  @override
  String get clipboardExport => '匯出剪貼板';

  @override
  String get layout => '佈局';

  @override
  String get tight => '緊湊';

  @override
  String get standard => '標準';

  @override
  String get ultra => '極致';

  @override
  String get loose => '寬鬆';

  @override
  String get profilesSort => '配置排序';

  @override
  String get start => '啟動';

  @override
  String get runTime => '運行時長';

  @override
  String get stop => '暫停';

  @override
  String get key => '鍵';

  @override
  String get value => '值';

  @override
  String get options => '選項';

  @override
  String get enabled => '已開啟';

  @override
  String get disabled => '已關閉';

  @override
  String get loopback => 'UWP 迴環解鎖';

  @override
  String get providers => '外部資源';

  @override
  String get proxyProviders => '代理集';

  @override
  String get ruleProviders => '規則集';

  @override
  String get providerUrlTip => '僅支持遠程資源';

  @override
  String get ruleSetEmptyTip => '規則集中沒有可用的條目';

  @override
  String get ruleSetMixedTip => '規則集同時包含域名和 IP 段，無法判斷類型';

  @override
  String get ruleSetInvalidTip => '無法讀取該 mrs 檔案';

  @override
  String get subscriptionInfo => '訂閱資訊';

  @override
  String get server => '伺服器';

  @override
  String get ntpInterval => '同步間隔（分鐘）';

  @override
  String get dialerProxy => '撥號代理';

  @override
  String get writeToSystem => '寫入系統';

  @override
  String get writeToSystemDesc => '寫入系統在 Android 上不生效。';

  @override
  String get sniffer => '域名嗅探';

  @override
  String get overrideDestination => '覆蓋目標地址';

  @override
  String get forceDnsMapping => '強制DNS映射';

  @override
  String get parsePureIp => '解析純IP';

  @override
  String get forceDomain => '強制嗅探域名';

  @override
  String get forceDomainDesc => '強制嗅探域名中的域名同樣會被嗅探，其餘已有域名的連線不嗅探。';

  @override
  String get skipDomain => '跳過域名';

  @override
  String get skipSrcAddress => '跳過來源地址';

  @override
  String get skipDstAddress => '跳過目標地址';

  @override
  String get sniffProtocols => '協議';

  @override
  String get ports => '埠';

  @override
  String get overrideEntries => '覆寫項';

  @override
  String get addOverrideEntry => '新增覆寫項';

  @override
  String get dnsOverrideDesc => '新增的項覆寫 URL 和檔案配置的 DNS。';

  @override
  String get settingEntries => '設定項';

  @override
  String get addSettingEntry => '新增設定項';

  @override
  String get profileSettingsDesc => '僅作用於當前配置，未新增的項使用預設值。';

  @override
  String get healthCheck => '健康檢查';

  @override
  String get discardChanges => '是否放棄更改？';

  @override
  String get quickEdit => '快速編輯';

  @override
  String get status => '狀態';

  @override
  String get statusDesc => '關閉 DNS 後將使用系統 DNS。';

  @override
  String get respectRules => '遵守規則';

  @override
  String get respectRulesDesc => '遵守規則需配置 Proxy Server Nameserver。';

  @override
  String get dnsMode => 'DNS模式';

  @override
  String get fakeipRange => 'Fake-IP範圍';

  @override
  String get fakeipFilter => 'Fake-IP過濾';

  @override
  String get useHosts => '使用Hosts';

  @override
  String get useSystemHosts => '使用系統Hosts';

  @override
  String get fallbackFilter => 'Fallback過濾';

  @override
  String get domain => '域名';

  @override
  String get listenRoutingMark => '監聽路由標記';

  @override
  String get listenRoutingMarkDesc => '監聽路由標記僅在 Linux 生效。';

  @override
  String get ipv6Timeout => 'IPv6超時（毫秒）';

  @override
  String get cacheAlgorithm => '緩存算法';

  @override
  String get cacheMaxSize => '緩存大小';

  @override
  String get fakeipRange6 => 'Fake-IP範圍（IPv6）';

  @override
  String get fakeipFilterMode => 'Fake-IP過濾模式';

  @override
  String get fakeipTtl => 'Fake-IP TTL';

  @override
  String get reset => '重設';

  @override
  String get actionView => '顯示/隱藏';

  @override
  String get actionStart => '啟動/停止';

  @override
  String get actionMode => '切換模式';

  @override
  String get actionProxy => '系統代理';

  @override
  String get actionTun => '虛擬網卡';

  @override
  String get actionRuleMode => '規則模式';

  @override
  String get actionGlobalMode => '全局模式';

  @override
  String get actionDirectMode => '直連模式';

  @override
  String get actionDelayTest => '測試全部延遲';

  @override
  String get actionUpdateProfiles => '更新全部配置';

  @override
  String get disclaimer => '免責聲明';

  @override
  String get disclaimerDesc =>
      '在使用 FlClash（以下簡稱“本軟件”）前，請仔細閱讀並充分理解本聲明。點擊“同意”表示你已閱讀並理解以下內容；如不想繼續，可點擊“退出”。';

  @override
  String get disclaimerSoftwareTitle => '軟件性質';

  @override
  String get disclaimerSoftwareContent =>
      '本軟件是基於 Clash.Meta（mihomo）內核的開源網絡代理客户端，僅提供配置管理、規則分流與流量轉發等本地工具功能。';

  @override
  String get disclaimerNoServiceStatement =>
      '本軟件自身不提供任何代理伺服器、節點、訂閱、機場或網絡接入服務，也不與任何此類服務的提供者存在合作、代理或擔保關係。';

  @override
  String get disclaimerUsageTitle => '使用説明';

  @override
  String get disclaimerUsageContent =>
      '任何人基於本軟件開展的商業活動，包括付費分發、捆綁銷售或作為商業服務的組成部分，均與本軟件的開發者無關，開發者不為其提供背書、支持或擔保。\n\n你須自行遵守所在國家或地區的法律法規，因違法使用本軟件產生的後果由你自行承擔。';

  @override
  String get disclaimerResponsibilityTitle => '用户責任';

  @override
  String get disclaimerResponsibilityContent =>
      '你應自行確認使用本軟件在你所在國家或地區是合法的，並對使用本軟件的全部行為及其後果獨立承擔法律責任。\n\n你匯入的訂閱、節點與配置由你自行選擇和判斷，其來源是否合法、內容是否安全、服務是否穩定，均由你與相關提供者自行負責。';

  @override
  String get disclaimerThirdPartyTitle => '第三方內容';

  @override
  String get disclaimerThirdPartyContent =>
      '訂閱連結、配置檔案、規則集、腳本、外部資源及外部連結均由第三方提供，開發者無法也不會對其合法性、準確性、安全性和可用性進行審查或擔保。\n\n因使用第三方內容導致的資料泄露、財產損失、賬號封禁或其他任何損失，由你與第三方自行解決，開發者不承擔任何責任。';

  @override
  String get disclaimerWarrantyTitle => '無擔保聲明';

  @override
  String get disclaimerWarrantyContent =>
      '本軟件按“現狀”和“可用”的原則提供，不附帶任何明示或默示的擔保，包括但不限於適銷性、特定用途適用性、不侵權以及持續可用、無錯誤、無安全漏洞的擔保。\n\n開發者不保證本軟件能滿足你的需求，也不保證本軟件的運行不會中斷或不會出現錯誤。';

  @override
  String get disclaimerLiabilityTitle => '責任限制';

  @override
  String get disclaimerLiabilityContent =>
      '在適用法律允許的最大範圍內，開發者及所有貢獻者均不對因使用或無法使用本軟件而產生的任何直接、間接、偶然、特殊、懲罰性或後果性損害承擔責任，包括但不限於資料丟失、設備損壞、網絡異常、業務中斷、利潤損失或因此引起的任何法律糾紛，即使已被告知發生此類損害的可能性。';

  @override
  String get disclaimerPrivacyTitle => '資料收集與隱私';

  @override
  String get disclaimerPrivacyContent =>
      '本軟件不會收集或上載你的訂閱地址、節點資訊、配置內容、訪問的網站、連線記錄、流量內容和日誌，這些資料僅儲存在你的設備本地，開發者無法獲取。\n\n本軟件只會在你使用相應功能時訪問外部網絡，例如更新訂閱時訪問你提供的訂閱地址、檢查更新時訪問 GitHub。\n\n本軟件在所有平台上均未集成任何資料統計或崩潰上報服務。';

  @override
  String get disclaimerLicenseTitle => '開源協議';

  @override
  String get disclaimerLicenseContent =>
      '本軟件以 GPL-3.0 協議開源，你可以依該協議運行、研究、修改和分發本軟件；分發本軟件或其修改版本時，須同樣以 GPL-3.0 協議提供源代碼並保留原有的版權聲明。\n\n本軟件包含的第三方組件（包括 Clash.Meta 內核）分別遵循其各自的開源協議。基於本軟件修改或分發的版本所產生的任何問題，與原作者無關。';

  @override
  String get disclaimerChangesTitle => '聲明變更';

  @override
  String get disclaimerChangesContent => '本聲明可能隨版本更新而修訂，以每個版本附帶的內容為準。';

  @override
  String get disclaimerAcceptTitle => '與開源協議的關係';

  @override
  String get disclaimerAcceptContent =>
      '本聲明是對軟件性質、風險與責任的説明，不是 GPL-3.0 之外的附加條款，也不限制該協議授予你的運行、複製、修改和分發等任何權利；兩者不一致時，以 GPL-3.0 為準。';

  @override
  String get disclaimerRestateTitle => '複述聲明';

  @override
  String get disclaimerRestateTip => '為確認你已知悉，請在下方輸入框中完整複述以下聲明：';

  @override
  String get disclaimerRestateHint => '在此輸入上述聲明';

  @override
  String get disclaimerRestateMismatch => '與聲明內容不一致';

  @override
  String get disclaimerAcknowledgeTitle => '確認聲明';

  @override
  String get disclaimerAcknowledgeTip => '為確認你已知悉，請閱讀以下聲明並勾選下方選項：';

  @override
  String get disclaimerAcknowledgeLabel => '我已閱讀並理解此聲明';

  @override
  String get agree => '同意';

  @override
  String get hotkeyManagement => '快捷鍵管理';

  @override
  String get hotkeyDesc => '全局快捷鍵在視窗隱藏時依然生效，點擊操作即可錄製組合鍵。';

  @override
  String get hotkeyNotSet => '未設定';

  @override
  String get pressKeyboard => '請按下組合鍵';

  @override
  String hotkeyNeedsModifier(Object modifiers) {
    return '至少包含 $modifiers 中的一個';
  }

  @override
  String hotkeyConflictWith(Object action) {
    return '已被“$action”使用，儲存後將移到這裏';
  }

  @override
  String get hotkeyUnavailable => '未能註冊，可能已被其他應用佔用';

  @override
  String get remove => '移除';

  @override
  String get noNetwork => '無網絡';

  @override
  String get exportLogs => '匯出日誌';

  @override
  String get exportSuccess => '匯出成功';

  @override
  String get iconStyle => '圖示樣式';

  @override
  String get iconStyleFilled => '色塊';

  @override
  String get iconStylePlain => '純圖示';

  @override
  String get iconStyleHidden => '隱藏';

  @override
  String get filter => '篩選';

  @override
  String get hideTimeoutProxies => '隱藏超時代理';

  @override
  String get stackMode => '棧模式';

  @override
  String get network => '網絡';

  @override
  String get bypassDomain => '排除域名';

  @override
  String get pacMode => 'PAC 模式';

  @override
  String get pacScript => 'PAC 腳本';

  @override
  String get bypassDomainDesc => '排除域名僅在系統代理啟用時生效。';

  @override
  String get bypassLocalWindowsOnly => '僅 Windows：不帶點的內網主機名';

  @override
  String get resetTip => '確定要重設嗎？';

  @override
  String get icon => '圖示';

  @override
  String get noData => '暫無資料';

  @override
  String get fontFamily => '字體';

  @override
  String get installedFonts => '已安裝字體';

  @override
  String get toggle => '切換';

  @override
  String get system => '系統';

  @override
  String get routeAddress => '路由地址';

  @override
  String get interfaceNameMode => '出站網卡';

  @override
  String get interfaceNameModeClear => '清空';

  @override
  String get interfaceNameModeFollow => '跟隨配置';

  @override
  String get interfaceNameModeCustom => '自定義';

  @override
  String get interfaceName => '網卡名稱';

  @override
  String get copyEnvVar => '複製環境變量';

  @override
  String get memoryInfo => '記憶體資訊';

  @override
  String get total => '總計';

  @override
  String get releaseMemory => '釋放記憶體';

  @override
  String get memoryCoreHeapInuse => '堆記憶體使用中';

  @override
  String get memoryCoreHeapIdle => '堆記憶體空閒';

  @override
  String get memoryCoreStack => '協程棧';

  @override
  String get memoryCoreRuntime => '運行時開銷';

  @override
  String get memoryCoreNotRunning => '內核未運行';

  @override
  String get memoryAppResident => '常駐記憶體';

  @override
  String get memoryAppShared => '應用及共享';

  @override
  String get memoryEstimateDesc => '基於進程常駐記憶體估算，可能與系統顯示的數值不同。';

  @override
  String get memoryEstimateSharedDesc =>
      '內核與應用運行在同一進程，內核部分按運行時統計估算，其餘計入應用及共享記憶體。';

  @override
  String get memoryReleased => '記憶體已釋放';

  @override
  String memoryReleasedSize(Object size) {
    return '已釋放 $size';
  }

  @override
  String get releaseMemoryFailed => '釋放記憶體失敗';

  @override
  String get dialog => '對話框';

  @override
  String get cancel => '取消';

  @override
  String get fileIsUpdate => '檔案有修改，是否儲存修改';

  @override
  String get profileHasUpdate => '配置檔案已經修改，是否關閉自動更新？';

  @override
  String get hasCacheChange => '是否緩存修改';

  @override
  String get copySuccess => '複製成功';

  @override
  String get copyLink => '複製連結';

  @override
  String get exportFile => '匯出檔案';

  @override
  String get cacheCorrupt => '緩存已損壞，是否清空？';

  @override
  String get detectionTip => '依賴第三方api，僅供參考';

  @override
  String get listen => '監聽';

  @override
  String get undo => '撤銷';

  @override
  String get redo => '重做';

  @override
  String get lineWrap => '自動換行';

  @override
  String get none => '無';

  @override
  String get advancedConfig => '進階配置';

  @override
  String get addRule => '新增規則';

  @override
  String get content => '內容';

  @override
  String get ruleTarget => '規則目標';

  @override
  String get exitDefault => '預設';

  @override
  String get customExit => '自定義出口';

  @override
  String get inputExitName => '輸入出口名稱';

  @override
  String get scriptFailed => '腳本運行失敗';

  @override
  String get sourceIp => '源IP';

  @override
  String get noResolve => '不解析IP';

  @override
  String get saveChanges => '是否儲存更改？';

  @override
  String get applyNow => '立即應用';

  @override
  String get applied => '已應用';

  @override
  String get cannotSave => '無法儲存';

  @override
  String get navigationBarStyle => '底欄';

  @override
  String get floating => '懸浮';

  @override
  String get docked => '固定';

  @override
  String get slide => '滑動';

  @override
  String get fade => '淡入';

  @override
  String get pureBlack => '純黑';

  @override
  String get customColor => '自定義顏色';

  @override
  String get colorStyle => '配色風格';

  @override
  String get grid => '網格';

  @override
  String get spectrum => '光譜';

  @override
  String get sliders => '滑塊';

  @override
  String get hue => '色相';

  @override
  String get saturation => '飽和度';

  @override
  String get brightness => '亮度';

  @override
  String get hex => '十六進制';

  @override
  String get monochromeScheme => '單色';

  @override
  String get vividStyle => '鮮明';

  @override
  String get tintedStyle => '氛圍';

  @override
  String get softStyle => '柔和';

  @override
  String get developerMode => '開發者模式';

  @override
  String get developerModeEnableTip => '開發者模式已啟用。';

  @override
  String get messageTest => '消息測試';

  @override
  String get messageTestTip => '這是一條消息。';

  @override
  String get crashTest => '崩潰測試';

  @override
  String get crashDetected => '檢測到崩潰';

  @override
  String crashDetectedTip(Object name) {
    return '應用連續兩次未能完成啟動。為打斷崩潰循環，已取消選取配置 $name，並跳過本次自動配置，你可以隨時重新選取它。';
  }

  @override
  String get launchInterrupted => '啟動未完成';

  @override
  String get launchInterruptedTip => '應用上次在啟動過程中意外退出。已跳過本次自動配置，你可以手動啟動重試。';

  @override
  String get clearData => '清除資料';

  @override
  String get textScale => '文本縮放';

  @override
  String get textScalePreview => '應用內的文字將以這個大小顯示';

  @override
  String get followSystem => '跟隨系統';

  @override
  String get internet => '互聯網';

  @override
  String get systemApp => '系統應用';

  @override
  String get noNetworkApp => '無網絡應用';

  @override
  String get restoreStrategy => '恢復策略';

  @override
  String get restoreStrategyOverride => '覆蓋';

  @override
  String get restoreStrategyCompatible => '兼容';

  @override
  String get logsTest => '日誌測試';

  @override
  String emptyTip(Object label) {
    return '$label不能為空';
  }

  @override
  String urlTip(Object label) {
    return '$label必須為URL';
  }

  @override
  String get invalidLinkTip => '不是有效的訂閱連結或代理分享連結';

  @override
  String numberTip(Object label) {
    return '$label必須為數字';
  }

  @override
  String numberRangeTip(Object label, Object min, Object max) {
    return '$label必須在 $min 到 $max 之間';
  }

  @override
  String get interval => '間隔';

  @override
  String existsTip(Object label) {
    return '$label當前已存在';
  }

  @override
  String maxLengthTip(Object label, Object max) {
    return '$label最多$max個字符';
  }

  @override
  String get singleImport => '單條匯入';

  @override
  String get batchImport => '批量匯入';

  @override
  String get batchUrlInputTip => '每行一個URL';

  @override
  String get batchLinkInputTip => '每行一個連結';

  @override
  String batchPreviewTip(Object count, Object skipped) {
    return '將新增 $count 項，跳過 $skipped 項已存在';
  }

  @override
  String lineIssueTip(Object line, Object message) {
    return '第 $line 行：$message';
  }

  @override
  String singleValueTip(Object label) {
    return '$label只能是一項';
  }

  @override
  String deleteTip(Object label) {
    return '確定刪除當前$label嗎？';
  }

  @override
  String deleteMultipTip(Object label) {
    return '確定刪除已選取的$label嗎？';
  }

  @override
  String nullTip(Object label) {
    return '暫無$label';
  }

  @override
  String get script => '腳本';

  @override
  String get color => '顏色';

  @override
  String get unnamed => '未命名';

  @override
  String get pleaseEnterScriptName => '請輸入腳本名稱';

  @override
  String get mixedPort => '混合埠';

  @override
  String get socksPort => 'Socks埠';

  @override
  String get redirPort => 'Redir埠';

  @override
  String get tproxyPort => 'Tproxy埠';

  @override
  String portTip(Object label) {
    return '$label 必須在 1024 到 49151 之間';
  }

  @override
  String get portConflictTip => '請輸入不同的埠';

  @override
  String get import => '匯入';

  @override
  String get importFile => '通過檔案匯入';

  @override
  String get importUrl => '通過URL匯入';

  @override
  String get startFromScratch => '從零開始';

  @override
  String details(Object label) {
    return '$label詳情';
  }

  @override
  String get creationTime => '建立時間';

  @override
  String get process => '進程';

  @override
  String get host => '主機';

  @override
  String get destination => '目標地址';

  @override
  String get destinationGeoIP => '目標地理定位';

  @override
  String get destinationIPASN => '目標IP ASN';

  @override
  String get specialProxy => '特殊代理';

  @override
  String get specialRules => '特殊規則';

  @override
  String get remoteDestination => '遠程目標';

  @override
  String get networkType => '網絡類型';

  @override
  String get proxyChains => '代理鏈';

  @override
  String get log => '日誌';

  @override
  String get connection => '連線';

  @override
  String get request => '請求';

  @override
  String get connected => '已連線';

  @override
  String get disconnected => '已斷開';

  @override
  String get connecting => '連線中…';

  @override
  String get restartCoreTip => '您確定要重啟核心嗎？';

  @override
  String get forceRestartCoreTip => '您確定要強制重啟核心嗎？';

  @override
  String get dnsHijacking => 'DNS劫持';

  @override
  String get coreStatus => '核心狀態';

  @override
  String get appendSystemDns => '追加系統DNS';

  @override
  String get editRule => '編輯規則';

  @override
  String get addedRules => '附加規則';

  @override
  String get addedRulesAfterScript => '在腳本之後插入，排在配置規則前面';

  @override
  String get controlGlobalAddedRules => '控制全局附加規則';

  @override
  String get quickActions => '快捷操作';

  @override
  String get rulePresetBlockQuic => '屏蔽 QUIC';

  @override
  String get rulePresetBlockStun => '屏蔽 STUN';

  @override
  String get rulePresetBlockDot => '屏蔽 DNS over TLS';

  @override
  String get rulePresetBlockLoopback => '防止代理迴環';

  @override
  String get rulePresetSystemServicesDirect => 'Apple 與 Microsoft 直連';

  @override
  String get rulePresetBittorrentDirect => 'BT 下載直連';

  @override
  String get rulePresetLanDirect => '局域網直連';

  @override
  String get extendScript => '擴展腳本';

  @override
  String get goToConfigureScript => '前往配置腳本';

  @override
  String get goToConfigureAddedRules => '前往配置附加規則';

  @override
  String get editGlobalRules => '編輯全局規則';

  @override
  String get confirmForceCrashCore => '確定要強制崩潰核心？';

  @override
  String get confirmClearAllData => '確定要清除所有資料？';

  @override
  String get loading => '加載中…';

  @override
  String yearsAgo(num count) {
    return '$count 年前';
  }

  @override
  String monthsAgo(num count) {
    return '$count 個月前';
  }

  @override
  String daysAgo(num count) {
    return '$count 天前';
  }

  @override
  String hoursAgo(num count) {
    return '$count 小時前';
  }

  @override
  String minutesAgo(num count) {
    return '$count 分鐘前';
  }

  @override
  String get justNow => '剛剛';

  @override
  String yearsAgoShort(num count) {
    return '$count 年前';
  }

  @override
  String monthsAgoShort(num count) {
    return '$count 個月前';
  }

  @override
  String daysAgoShort(num count) {
    return '$count 天前';
  }

  @override
  String hoursAgoShort(num count) {
    return '$count 小時前';
  }

  @override
  String minutesAgoShort(num count) {
    return '$count 分鐘前';
  }

  @override
  String get noLongerRemind => '不再提示';

  @override
  String get turnOn => '開啟';

  @override
  String get turnOff => '關閉';

  @override
  String get vpnConfigChangeDetected => 'VPN 相關配置已改動，點擊重啟';

  @override
  String get restart => '重啟';

  @override
  String get speedStatistics => '網速統計';

  @override
  String get resetPageChangesTip => '當前頁面存在更改，確定重設嗎？';

  @override
  String get customProfile => '自定義';

  @override
  String get customResources => '自定義';

  @override
  String get unknownNetworkError => '未知網絡錯誤';

  @override
  String get backupFromNewerVersion => '該備份來自更高版本的應用，請先更新應用再恢復';

  @override
  String get networkTimeoutError => '請求超時，請檢查網絡或代理後重試';

  @override
  String get networkHostLookupError => '無法解析伺服器地址，請確認連結正確且 DNS 可用';

  @override
  String get monochromeIcon => '單色圖示';

  @override
  String get networkConnectionError => '無法連線到伺服器，請檢查網絡連線或代理設定';

  @override
  String get networkTlsError => '安全連線失敗，伺服器證書可能無效，或連線被攔截';

  @override
  String get networkCancelledError => '請求已取消';

  @override
  String networkAccessDeniedError(Object code) {
    return '伺服器拒絕訪問（HTTP $code），連結可能已過期或憑據有誤';
  }

  @override
  String networkNotFoundError(Object code) {
    return '該地址下沒有內容（HTTP $code），請確認連結是否正確';
  }

  @override
  String get networkRateLimitedError => '請求過於頻繁（HTTP 429），請稍後再試';

  @override
  String networkServerError(Object code) {
    return '伺服器出現問題（HTTP $code），請稍後再試';
  }

  @override
  String networkBadResponseError(Object code) {
    return '伺服器拒絕了請求（HTTP $code）';
  }

  @override
  String networkRequestFailed(Object detail) {
    return '網絡請求失敗：$detail';
  }

  @override
  String get invalidBackupFile => '無效備份檔案';

  @override
  String get pruneCache => '修剪緩存';

  @override
  String get backupAndRestore => '備份與恢復';

  @override
  String get restore => '恢復';

  @override
  String get restoreSuccess => '恢復成功';

  @override
  String get restoreOnlyConfig => '僅恢復配置檔案';

  @override
  String get restoreAllData => '恢復所有資料';

  @override
  String get addProfile => '新增配置';

  @override
  String get delayTest => '延遲測試';

  @override
  String get proxyGroupEmpty => '策略組為空';

  @override
  String get confirmExitWindow => '確定要退出當前視窗嗎？';

  @override
  String get optional => '可選';

  @override
  String get maxFailedTimes => '最大失敗次數';

  @override
  String get testInterval => '測試間隔';

  @override
  String get excludeFilter => '排除篩選';

  @override
  String get expectedStatus => '預期狀態';

  @override
  String get strategy => '策略';

  @override
  String get tolerance => '容差';

  @override
  String get inputProxyGroupName => '輸入策略組名稱';

  @override
  String get helperCorruptTip => 'Helper 服務不可用，無法啟用 TUN 模式，請重新安裝 FlClash。';

  @override
  String get tunAuthorizationFailed => '虛擬網卡授權失敗，已關閉。';

  @override
  String get sudoPasswordTitle => '輸入 sudo 密碼';

  @override
  String coreBlockedByPolicyTip(Object code) {
    return 'Windows 拒絕運行 FlClashCore.exe（錯誤 $code）。智能應用控制、AppLocker 等應用控制策略會攔截未簽名程式，請在該策略中放行 FlClash 或關閉策略後重試。';
  }

  @override
  String get coreBlockedBySmartAppControlTip =>
      'Windows 智能應用控制攔截了未簽名的 FlClashCore.exe。請開啟 Windows 安全中心 → 應用和瀏覽器控制 → 智能應用控制設定，選擇「關閉」後重新啟動 FlClash。智能應用控制關閉後無法再開啟，除非重裝 Windows。';

  @override
  String get hideFromList => '從清單中隱藏';

  @override
  String get testWhenUsed => '使用時測試';

  @override
  String get disableUDP => '停用UDP';

  @override
  String get confirmDeleteProxyGroup => '確定要刪除當前策略組嗎？';

  @override
  String get ruleEmpty => '規則為空';

  @override
  String get inputRuleContent => '輸入規則內容';

  @override
  String get ruleSet => '規則集';

  @override
  String get selectRuleSet => '請選擇規則集';

  @override
  String get splitStrategy => '分流策略';

  @override
  String get selectSplitStrategy => '請選擇分流策略';

  @override
  String get noResolveHostname => '不解析主機名';

  @override
  String get matchSourceIp => '匹配來源IP';

  @override
  String get basicInfo => '基礎資訊';

  @override
  String get additionalParameters => '附加參數';

  @override
  String get proxyType => '代理類型';

  @override
  String get basicStrategy => '基礎策略';

  @override
  String get editProxy => '編輯代理';

  @override
  String get addNodes => '新增節點';

  @override
  String get addProxyGroup => '新增策略組';

  @override
  String get editProxyGroup => '編輯策略組';

  @override
  String get iconUrl => '圖示連結';

  @override
  String get iconRecords => '圖示記錄';

  @override
  String get custom => '自定義';

  @override
  String get ruleActionDomainDesc => '匹配完整域名';

  @override
  String get ruleActionDomainSuffixDesc => '匹配域名後綴';

  @override
  String get ruleActionDomainKeywordDesc => '匹配域名關鍵字';

  @override
  String get ruleActionDomainRegexDesc => '使用域名正則表達式匹配';

  @override
  String get ruleActionDomainWildcardDesc => '通配符匹配，僅支持*和?通配符';

  @override
  String get ruleActionGeositeDesc => '匹配 Geosite 內的域名';

  @override
  String get ruleActionIpCidrDesc => '匹配 IP 地址範圍';

  @override
  String get ruleActionIpCidr6Desc => '匹配 IP 地址範圍，IP-CIDR6 只是一個別名';

  @override
  String get ruleActionIpSuffixDesc => '匹配 IP 後綴範圍';

  @override
  String get ruleActionIpAsnDesc => '匹配 IP 所屬 ASN';

  @override
  String get ruleActionGeoipDesc => '匹配 IP 所屬國家代碼';

  @override
  String get ruleActionSrcGeoipDesc => '匹配來源 IP 所屬國家代碼';

  @override
  String get ruleActionSrcIpAsnDesc => '匹配來源 IP 所屬 ASN';

  @override
  String get ruleActionSrcIpCidrDesc => '匹配來源 IP 地址範圍';

  @override
  String get ruleActionSrcIpSuffixDesc => '匹配來源 IP 後綴範圍';

  @override
  String get ruleActionDstPortDesc => '匹配請求目標埠範圍';

  @override
  String get ruleActionSrcPortDesc => '匹配請求來源埠範圍';

  @override
  String get ruleActionInPortDesc => '匹配入站埠';

  @override
  String get ruleActionInTypeDesc => '匹配入站類型';

  @override
  String get ruleActionInUserDesc => '匹配入站用户名，支持使用 / 分隔多個用户名';

  @override
  String get ruleActionInNameDesc => '匹配入站名稱';

  @override
  String get ruleActionRematchNameDesc => '匹配重匹配名稱，多個名稱用/分隔';

  @override
  String get ruleActionProcessPathDesc => '使用完整進程路徑匹配';

  @override
  String get ruleActionProcessPathRegexDesc => '使用進程路徑正則表達式匹配';

  @override
  String get ruleActionProcessPathWildcardDesc => '使用進程路徑通配符匹配，僅支持*和?通配符';

  @override
  String get ruleActionProcessNameDesc => '使用進程匹配，在Android平台可以匹配包名';

  @override
  String get ruleActionProcessNameRegexDesc => '使用進程名稱正則表達式匹配，在Android平台可以匹配包名';

  @override
  String get ruleActionProcessNameWildcardDesc => '使用進程名稱通配符匹配，僅支持*和?通配符';

  @override
  String get ruleActionUidDesc => '匹配 Linux USER ID';

  @override
  String get ruleActionNetworkDesc => '匹配TCP或者UDP';

  @override
  String get ruleActionDscpDesc => '匹配DSCP標記（僅限 tproxy udp 入站）';

  @override
  String get ruleActionRuleSetDesc => '引用規則集合，需配置rule-providers';

  @override
  String get ruleActionAndDesc => '邏輯規則 AND';

  @override
  String get ruleActionOrDesc => '邏輯規則 OR';

  @override
  String get ruleActionNotDesc => '邏輯規則 NOT';

  @override
  String get ruleActionSubRuleDesc => '匹配至子規則，需要注意括號的使用';

  @override
  String get ruleActionMatchDesc => '匹配所有請求，無需條件';

  @override
  String get contentNotEmpty => '內容不能為空';

  @override
  String get splitStrategyNotEmpty => '分流策略不能為空';

  @override
  String get timeout => '超時';

  @override
  String get delayFailed => '失敗';

  @override
  String invalidSubRule(Object subRule) {
    return '$subRule 是一個無效的SUB_RULE';
  }

  @override
  String invalidPolicy(Object target) {
    return '$target 是一個無效的策略';
  }

  @override
  String invalidProxyProvider(Object providerName) {
    return '$providerName 是一個無效的代理集';
  }

  @override
  String invalidRuleSet(Object ruleSet) {
    return '$ruleSet 不是有效的規則集';
  }

  @override
  String get invalidNetworkContent => '僅支持 tcp 或 udp';

  @override
  String get invalidRangeContent => '請輸入數字或範圍，如 80 或 8000-9000，多個用 / 分隔';

  @override
  String get invalidDscpContent => 'DSCP 標記不能超過 63';

  @override
  String get invalidCidrContent => '請輸入 CIDR 格式的 IP 段，如 192.168.0.0/16';

  @override
  String get invalidPortRangeContent => '請輸入埠或範圍，如 443 或 8000-9000';

  @override
  String get invalidHostContent => '請輸入域名或 IP 地址';

  @override
  String get invalidListenContent => '請輸入地址和埠，如 0.0.0.0:1053';

  @override
  String invalidProxy(Object proxyName) {
    return '$proxyName 是一個無效的代理';
  }

  @override
  String get locationPermissionRequired => '需要位置權限';

  @override
  String locationPermissionGuide(Object appName) {
    return '1. 開啟 系統設定 > 隱私與安全性\n2. 選擇 定位服務\n3. 在右側清單中找到並勾選 $appName\n\n完成設定後，返回應用即可正常使用。感謝您的配合。';
  }

  @override
  String get prerequisites => '前置條件';

  @override
  String get ignoreBatteryOptimization => '忽略電池優化';

  @override
  String get locationPermission => '位置權限';

  @override
  String get locationPermissionDesc =>
      '根據系統要求，獲取Wi-Fi名稱需要您授予位置權限。Android 上請選擇“始終允許”，否則應用在後台時無法獲取 Wi-Fi 名稱。';

  @override
  String get excludeSsids => '排除SSIDs';

  @override
  String get excludeSsidsDesc => '連線到被排除 SSID 的 Wi-Fi 時，將會自動切換應用運行狀態。';

  @override
  String get ssidsEmpty => 'SSIDs為空';

  @override
  String get onDemand => '按需運行';

  @override
  String get locationPermissionDeniedMessage =>
      '位置權限已被拒絕，無法獲取當前 Wi-Fi 名稱。請前往系統設定手動開啟位置權限。';

  @override
  String get addSsid => '新增SSID';

  @override
  String get editSsid => '編輯SSID';

  @override
  String get authorized => '已授權';

  @override
  String get tapToAuthorize => '點擊授權';

  @override
  String get suspended => '掛起中…';

  @override
  String get resourceUpdateInterval => '自動更新間隔';

  @override
  String get resourceUpdateIntervalTip => '自動更新間隔必須大於0';

  @override
  String get hours => '小時';

  @override
  String get minutes => '分鐘';

  @override
  String get geoResources => 'Geo';

  @override
  String geoSkipped(Object name) {
    return '$name 已是最新版本';
  }

  @override
  String geoUpdated(Object name) {
    return '$name 已更新';
  }

  @override
  String secondsCount(num count) {
    return '$count 秒';
  }

  @override
  String proxiesCount(num count, Object label) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$label 個代理',
    );
    return '$_temp0';
  }

  @override
  String rulesCount(num count, Object label) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$label 條規則',
    );
    return '$_temp0';
  }

  @override
  String proxyGroupsCount(num count, Object label) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$label 個策略組',
    );
    return '$_temp0';
  }

  @override
  String get changelogBreaking => '重大變更';

  @override
  String get changelogFeatures => '新功能';

  @override
  String get changelogFixes => '問題修復';

  @override
  String get changelogPerformance => '性能優化';

  @override
  String get changelogReverts => '已回滾';

  @override
  String get close => '關閉';

  @override
  String get back => '返回';

  @override
  String get minimize => '最小化';

  @override
  String get maximize => '最大化';

  @override
  String get unmaximize => '向下還原';

  @override
  String get pinWindow => '視窗置頂';

  @override
  String get unpinWindow => '取消置頂';

  @override
  String get exitFullScreen => '退出全屏';

  @override
  String get torch => '手電筒';

  @override
  String get pickFromAlbum => '從相冊選擇';

  @override
  String get scrollToSelected => '滾動到已選';

  @override
  String get showMore => '展開';

  @override
  String get showLess => '收起';

  @override
  String get previousMatch => '上一個匹配';

  @override
  String get nextMatch => '下一個匹配';

  @override
  String get clearSearch => '清除搜尋';

  @override
  String get noSearchResults => '沒有匹配的結果';

  @override
  String get noActiveConnections => '暫無活動連線';

  @override
  String get noFailedConnections => '暫無失敗的連線';

  @override
  String get noFailedDnsQueries => '暫無失敗的DNS查詢';

  @override
  String get noCachedDnsQueries => '暫無命中緩存的DNS查詢';

  @override
  String get noFailedHttpRequests => '暫無失敗的 HTTP 請求';

  @override
  String get noRewrittenHttpRequests => '暫無改寫過的 HTTP 請求';

  @override
  String get showPassword => '顯示密碼';

  @override
  String get hidePassword => '隱藏密碼';

  @override
  String get authorize => '授權';

  @override
  String get installedAppsPermissionRequired => '需要讀取應用清單權限';

  @override
  String get installedAppsPermissionDesc =>
      '當前系統在授權前不會提供已安裝的應用清單，授權後即可配置分應用代理。';

  @override
  String get installedAppsPermissionDeniedMessage =>
      '讀取應用清單權限已被拒絕，無法獲取已安裝的應用。請前往系統設定手動開啟。';

  @override
  String get outboundIp => '出站 IP';

  @override
  String get ipAddress => 'IP 地址';

  @override
  String get ipQualityLevel => '等級';

  @override
  String get ipQualityGood => '優';

  @override
  String get ipQualityNormal => '普通';

  @override
  String get ipQualityRisky => '風險';

  @override
  String get ipType => '類型';

  @override
  String get ipTypeResidential => '住宅';

  @override
  String get ipTypeMobile => '移動網絡';

  @override
  String get ipTypeBusiness => '商業';

  @override
  String get ipTypeHosting => '機房';

  @override
  String get ipFlags => '命中標記';

  @override
  String get ipFlagProxy => '代理';

  @override
  String get ipFlagVpn => 'VPN';

  @override
  String get ipFlagTor => 'Tor';

  @override
  String get ipFlagAbuser => '濫用記錄';

  @override
  String get ipOrganization => '組織';

  @override
  String get ipAsn => 'ASN';

  @override
  String get ipQualitySource => '採用來源';

  @override
  String get ipQualitySources => '各來源';

  @override
  String get ipQualityFailed => '類型查詢失敗';

  @override
  String get ipQualityRetry => '重新查詢';

  @override
  String get ipSourceNoType => '無法判定類型';

  @override
  String get ipSourceRateLimited => '限流';

  @override
  String get ipSourceIpMismatch => '出站 IP 不一致';

  @override
  String get hideIp => '隱藏 IP';

  @override
  String get editorUnavailable => '編輯器不可用';

  @override
  String get replace => '替換';

  @override
  String get replaceAll => '全部替換';

  @override
  String get cameraPermissionRequired => '需要相機權限';

  @override
  String get cameraPermissionDesc => '請在系統設定中允許訪問相機以掃描二維碼，或從相冊選擇二維碼圖片。';

  @override
  String get cameraUnavailable => '相機不可用';

  @override
  String get retry => '重試';

  @override
  String get invalidProfileQrcode => '該二維碼不包含配置檔案連結';

  @override
  String get dnsQueries => 'DNS 查詢';

  @override
  String get recordType => '記錄類型';

  @override
  String get answers => '應答';

  @override
  String get responseCode => '響應碼';

  @override
  String get error => '錯誤';

  @override
  String get initiator => '發起方';

  @override
  String get cache => '緩存';

  @override
  String get yes => '是';

  @override
  String get no => '否';

  @override
  String get nonTextProviderFile => '該外部資源不是文本檔案';

  @override
  String get addCustomProxy => '新增代理';

  @override
  String get definitionNotMap => '配置必須是包含 name 和 type 的 YAML 映射';

  @override
  String get ruleTextInvalid => '規則必須以受支持的類型開頭，例如 DOMAIN,example.com,DIRECT';

  @override
  String get ruleListInvalid =>
      '規則必須是 YAML 清單，每項一條規則，例如 - DOMAIN,example.com,DIRECT';

  @override
  String get shareLinksInvalid => '無法從連結中讀取代理';

  @override
  String shareLinkUnreadable(Object link) {
    return '無法從 $link 中讀取代理';
  }

  @override
  String proxiesProfileLabel(Object name, Object count) {
    return '$name 等 $count 個代理';
  }

  @override
  String get singleShareLinkOnly => '這裏只能填寫一條連結，多條請在清單的快速編輯中填寫';

  @override
  String get username => '用戶名稱';

  @override
  String get emptyFallback => '空組兜底';

  @override
  String get defaultSelected => '預設已選取';

  @override
  String get hashByInUser => '按入站用户哈希';

  @override
  String get appProxiesEmpty => '暫無本地代理';

  @override
  String get nodes => '節點';

  @override
  String get localProxies => '本地代理';

  @override
  String get customIssueEmptyName => '名稱為空';

  @override
  String customIssueReservedName(Object name) {
    return '$name 是內置策略名，不能在此使用';
  }

  @override
  String customIssueDuplicateName(Object name) {
    return '名稱 $name 已被其他代理或策略組使用';
  }

  @override
  String customIssueCoreRejected(Object message) {
    return '內核無法解析該代理：$message';
  }

  @override
  String customIssueMissingProxies(Object names) {
    return '以下代理或策略不存在：$names';
  }

  @override
  String customIssueMissingProviders(Object names) {
    return '以下代理集不存在：$names';
  }

  @override
  String get customIssueNoProxySource => '未選擇任何代理或代理集，內核會拒絕該策略組';

  @override
  String customIssueGroupLoop(Object path) {
    return '策略組之間存在循環引用：$path';
  }

  @override
  String customIssueInvalidEmptyFallback(Object name) {
    return '空組兜底只能是代理，$name 不存在或是策略組';
  }

  @override
  String customIssueInvalidFilter(Object name, Object message) {
    return '$name不是有效的正則：$message';
  }

  @override
  String customIssueMissingDialer(Object name) {
    return '撥號代理 $name 不存在';
  }

  @override
  String customIssueDialerLoop(Object proxy, Object target) {
    return '$proxy 經 $target 撥號，而 $target 又會回到 $proxy，形成環路';
  }

  @override
  String dialerProxyLoopStopped(Object name) {
    return '經 $name 撥號會繞回使用它的代理，連線已中止';
  }

  @override
  String customIssuesSummary(Object count) {
    return '$count 項存在問題，應用配置可能失敗';
  }

  @override
  String providerInUse(Object label, Object profiles) {
    return '$label 仍被 $profiles 使用，刪除後這些配置會異常。確定刪除嗎？';
  }

  @override
  String proxyGroupInUse(Object label) {
    return '$label 仍被當前配置的規則、策略組、撥號代理、DNS 或 NTP 引用，刪除後這些引用會失效。確定刪除嗎？';
  }

  @override
  String proxiesRemovedTip(Object removed) {
    return '以下代理將被刪除：$removed。改了名字的行按新代理處理，自定義配置中對被刪除代理的引用會標為缺失。確定應用嗎？';
  }

  @override
  String proxiesReplacedTip(Object removed, Object added) {
    return '以下代理將被刪除：$removed。以下代理將新增：$added。改了名字的行按新代理處理，自定義配置中對被刪除代理的引用會標為缺失。確定應用嗎？';
  }

  @override
  String get fontSize => '大小';

  @override
  String get large => '大';

  @override
  String get extraLarge => '超大';

  @override
  String get switchProfile => '切換配置';

  @override
  String get lastUpdated => '上次更新';

  @override
  String get filters => '篩選';

  @override
  String get label => '標籤';

  @override
  String get regex => '正則';

  @override
  String get matchCase => '區分大小寫';

  @override
  String get iconSets => '圖示集';

  @override
  String get invalidIconSet => '不是有效的圖示集';

  @override
  String get recommendedIcons => '推薦';

  @override
  String get localImage => '本地圖片';

  @override
  String get iconSetsEmptyTip => '暫無圖示集，可在「自定義配置資源 → 圖示集」中新增';

  @override
  String get outbound => '出站';

  @override
  String get strictRoute => '嚴格路由';

  @override
  String get congestionController => 'TCP 擁塞控制';

  @override
  String get congestionControllerDesc => 'TCP 擁塞控制僅在 mips 棧生效。';

  @override
  String get routeExcludeAddress => '排除路由地址';

  @override
  String get keepAliveIdle => 'TCP 保持活動空閒時間';

  @override
  String get disableKeepAlive => '停用 TCP 保持活動';

  @override
  String get routingMark => '路由標記';

  @override
  String get strictRouteDesc => '關閉 IPv6 時，嚴格路由會阻斷本機的 IPv6 連線。';

  @override
  String get initFailed => '啟動失敗';

  @override
  String get initFailedTip =>
      'FlClash 啟動時出錯，無法繼續運行。可以複製錯誤詳情用於反饋；如果問題反覆出現，清除資料後通常可以重新啟動。';

  @override
  String get errorDetails => '錯誤詳情';

  @override
  String get stackTrace => '堆棧資訊';

  @override
  String get clearDataAndExitTip => '將刪除所有配置、設定和本地資料，隨後關閉應用。重新開啟即可從頭開始。';

  @override
  String clearDataFailed(Object detail) {
    return '清除資料失敗：$detail';
  }

  @override
  String get bypassPrivateRoute => '繞過私有路由地址';

  @override
  String get disableIcmpForwarding => '停用ICMP轉發';

  @override
  String get disableIcmpForwardingDesc => '停用 ICMP 轉發後，ping 不再顯示真實延遲。';

  @override
  String get excludeInterface => '排除網卡';

  @override
  String get includeInterface => '包含網卡';

  @override
  String get includeInterfaceDesc => '設定後排除網卡不再生效。';

  @override
  String get includeUid => '包含用户 ID';

  @override
  String get excludeUid => '排除用户 ID';

  @override
  String get excludeSrcPort => '排除源埠';

  @override
  String get excludeDstPort => '排除目標埠';

  @override
  String get udpTimeout => 'UDP 超時';

  @override
  String get udpTimeoutDesc => 'UDP 超時以秒為單位，僅在 gvisor、system 和 mixed 棧生效。';

  @override
  String get dnsHijackDesc => '未新增時劫持所有發往 53 埠的 DNS 請求（any:53）。';

  @override
  String get tunOverrideDesc => '新增的項覆寫所有配置的設定，自定義配置自己的項優先。';

  @override
  String get generalOverrideDesc => '新增的項覆寫所有配置的對應設定。';

  @override
  String get profileTunSettingsDesc => '僅作用於當前配置，優先於網絡設定中的覆寫項。';

  @override
  String settingsCount(num count) {
    return '$count 項設定';
  }

  @override
  String sectionsInEffect(Object count) {
    return '$count 項生效';
  }

  @override
  String itemsCount(num count) {
    return '$count 項';
  }

  @override
  String get additionalPrefix => '名稱前綴';

  @override
  String get additionalSuffix => '名稱後綴';

  @override
  String get skipCertVerify => '跳過證書驗證';

  @override
  String get ipVersion => 'IP 版本';

  @override
  String get addFilters => '新增篩選';

  @override
  String failedItem(Object label, Object message) {
    return '$label：$message';
  }

  @override
  String failedCount(Object count) {
    return '$count 項失敗，點擊查看';
  }

  @override
  String get importConfigInvalid => '此檔案不是可匯入的配置';

  @override
  String get importConfigReplaceTip => '匯入會替換此配置現有的策略組、規則和設定';

  @override
  String get networkName => '網絡名稱';

  @override
  String get networkSecret => '網絡密碼';

  @override
  String get peers => '初始節點';

  @override
  String get virtualIpv4 => '虛擬 IPv4';

  @override
  String get hostname => '主機名';

  @override
  String get exitNodes => '出口節點';

  @override
  String get cipher => '加密方式';

  @override
  String get protocol => '協議';

  @override
  String get protocolParam => '協議參數';

  @override
  String get obfs => '混淆';

  @override
  String get obfsParam => '混淆參數';

  @override
  String get obfsPassword => '混淆密碼';

  @override
  String get obfsMode => '混淆模式';

  @override
  String get obfsHost => '混淆主機';

  @override
  String get plugin => '插件';

  @override
  String get pluginMode => '插件模式';

  @override
  String get pluginHost => '插件主機';

  @override
  String get pluginPath => '插件路徑';

  @override
  String get pluginUsername => '插件用户名';

  @override
  String get pluginPassword => '插件密碼';

  @override
  String get pluginCipher => '插件加密方式';

  @override
  String get privateKey => '私鑰';

  @override
  String get publicKey => '公鑰';

  @override
  String get privateKeyPassphrase => '私鑰密碼';

  @override
  String get preSharedKey => '預共享密鑰';

  @override
  String get secretKey => '密鑰';

  @override
  String get transport => '傳輸協議';

  @override
  String get uploadBandwidth => '上行帶寬';

  @override
  String get downloadBandwidth => '下行帶寬';

  @override
  String get protocolVersion => '協議版本';

  @override
  String get portHopping => '埠跳躍';

  @override
  String get hopInterval => '跳躍間隔';

  @override
  String get congestionControl => '擁塞控制';

  @override
  String get udpRelayMode => 'UDP 中繼模式';

  @override
  String get allowedIps => '允許的 IP';

  @override
  String get remoteDnsResolve => '遠程 DNS 解析';

  @override
  String get clientFingerprint => '客户端指紋';

  @override
  String get requestHeaders => '請求頭';

  @override
  String transportHeaders(Object transport) {
    return '$transport 請求頭';
  }

  @override
  String get required => '必填';

  @override
  String get ageSecretKey => 'age 私鑰';

  @override
  String get ageEncryptedProfile => '配置已加密';

  @override
  String get ageSecretKeyRequiredTip => '該配置已用 age 加密，需要 age 私鑰才能解密';

  @override
  String get currentOutboundDesc => '含啟動鍵，不可移除';

  @override
  String get running => '運行中';

  @override
  String get root => 'Root';

  @override
  String get notRunning => '未運行';

  @override
  String trafficPeak(Object value) {
    return '峯值 $value';
  }

  @override
  String trafficTotal(Object value) {
    return '累計 $value';
  }

  @override
  String get ipQualityShort => '質素';

  @override
  String get ipTypeUnknown => '類型未知';

  @override
  String get tapIconToRetry => '點擊圖示重試';

  @override
  String get networkTakeover => '網絡接管';

  @override
  String portValue(Object port) {
    return '埠 $port';
  }

  @override
  String serviceAbnormalCount(num count) {
    return '$count 項異常';
  }

  @override
  String get serviceAllAvailable => '全部可用';

  @override
  String get serviceShownOnDashboard => '顯示在儀表盤';

  @override
  String groupTimeoutCount(Object count) {
    return '$count 超時';
  }

  @override
  String get groupCountUnit => '個';

  @override
  String groupCount(num count) {
    return '$count 個';
  }

  @override
  String get proxyGroupsAfterStart => '啟動後在這裏顯示策略組';

  @override
  String get usedShort => '已用';

  @override
  String profileUpdatedAt(Object time) {
    return '更新於 $time';
  }

  @override
  String profileExpiresIn(Object date, num days) {
    return '$date 到期，剩餘 $days 天';
  }

  @override
  String profileDaysLeft(num days) {
    return '剩餘 $days 天';
  }

  @override
  String get target => '目標';

  @override
  String get outboundExit => '出口';

  @override
  String get duration => '時長';

  @override
  String get traffic => '流量';

  @override
  String get totalDownload => '下載總量';

  @override
  String get totalUpload => '上載總量';

  @override
  String get initiatorShort => '發起';

  @override
  String get result => '結果';

  @override
  String get elapsed => '耗時';

  @override
  String get connectionStats => '連線統計';

  @override
  String get connectionStatsDesc => '實時連線、最近請求、DNS查詢';

  @override
  String get memoryInfoDesc => '應用與內核佔用的記憶體';

  @override
  String get editDashboard => '編輯儀表盤';

  @override
  String get done => '完成';

  @override
  String get dashboardAddableSection => '可新增';

  @override
  String customImportDroppedSubRules(num count, Object label) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '自定義配置不支持子規則，已丟棄 $label 條 SUB-RULE 規則',
    );
    return '$_temp0';
  }

  @override
  String get autoInclude => '自動包含';

  @override
  String get allReferencedProxies => '全部被引用的代理';

  @override
  String get allReferencedProxyProviders => '全部被引用的代理集';

  @override
  String get clearDnsCache => '清除DNS緩存';

  @override
  String get dnsCacheCleared => 'DNS緩存已清除';

  @override
  String get clearDnsCacheFailed => '清除DNS緩存失敗';

  @override
  String get select => '選取';

  @override
  String get preferred => '首選';

  @override
  String get addToLocalProxies => '新增到本地代理';

  @override
  String addedToLocalProxies(Object name) {
    return '已將 $name 新增到本地代理';
  }

  @override
  String alreadyInLocalProxies(Object name) {
    return '本地代理中已有 $name';
  }

  @override
  String get mitm => 'MITM';

  @override
  String get httpsDecryption => 'HTTPS 解密';

  @override
  String get httpCapture => '抓包';

  @override
  String get httpCaptureNoHosts => '在“主機名”中新增主機後才會記錄。';

  @override
  String get httpCaptureLimit => '最多記錄條數';

  @override
  String get httpCaptureMemoryOnly => '僅儲存在記憶體中';

  @override
  String get httpRequests => 'HTTP 請求';

  @override
  String httpRequestCount(int count) {
    return '$count 個 HTTP 請求';
  }

  @override
  String latestHttpRequest(String request) {
    return '最近一次 $request';
  }

  @override
  String get httpRequestsMissing => '抓包開啟前發出或已被清除的請求不在清單中。';

  @override
  String get noHttpRequests => '還沒有請求';

  @override
  String get noHttpRequestsHint => '這條連線已經解密，上面的 HTTP 請求會出現在這裏';

  @override
  String get httpRequestCleared => '這條請求的記錄已清除';

  @override
  String get httpCaptureOff => '抓包未開啟';

  @override
  String get inProgress => '進行中';

  @override
  String get method => '方法';

  @override
  String get originalUrl => '原 URL';

  @override
  String get httpTiming => '耗時';

  @override
  String get httpWaiting => '等待響應';

  @override
  String get httpReceiving => '接收';

  @override
  String get requestBody => '請求體';

  @override
  String get response => '響應';

  @override
  String get responseBody => '響應體';

  @override
  String get responseHeaders => '響應頭';

  @override
  String get matchedRules => '命中的規則';

  @override
  String get overview => '概覽';

  @override
  String get viewAll => '查看全部';

  @override
  String get copyAsBase64 => '複製為 Base64';

  @override
  String get copyAsCurl => '複製為 cURL';

  @override
  String get closeConnection => '關閉連線';

  @override
  String get copyHost => '複製主機';

  @override
  String get copyDestination => '複製目標地址';

  @override
  String get copyRequest => '複製請求';

  @override
  String get copyResponse => '複製響應';

  @override
  String get copyResponseBody => '複製響應體';

  @override
  String get httpBodyProtobufGuess => '按 Protobuf 解析，沒有 .proto：只有字段編號，類型是推測的。';

  @override
  String get exportHar => '匯出 HAR';

  @override
  String get mitmAddRejectRule => '新增拒絕規則';

  @override
  String get mitmAddMapLocalRule => '新增本地映射規則';

  @override
  String get httpExportPrivateTitle => '包含隱私資訊';

  @override
  String get httpExportPrivate => '請求裏可能有 Cookie、令牌、密碼和表單內容，分享前請確認內容和對象。';

  @override
  String get mitmRuleCopiedForStash => '這個模塊是 Stash 覆寫，規則已複製，請手動新增。';

  @override
  String get binaryData => '二進制資料';

  @override
  String get httpBodyNotKept => '記憶體緊張時未記錄這段內容。';

  @override
  String get httpBodyTruncated => '只記錄了這段內容的開頭部分。';

  @override
  String httpBodyUndecoded(Object encoding) {
    return '無法解碼 $encoding，顯示的是傳輸時的原始資料。';
  }

  @override
  String get mitmEnableTip =>
      '開啟後，FlClash 能讀取發往被解密主機的全部內容，包括 Cookie 和密碼。請只為需要改寫的主機開啟。';

  @override
  String get generateCertificate => '生成證書';

  @override
  String get regenerateCertificate => '重新生成證書';

  @override
  String get regenerateCertificateTip =>
      '新證書會替換當前證書，FlClash 會盡量把當前證書從本機信任的根證書中移除。信任當前證書的其他設備都需要安裝新證書。';

  @override
  String get exportCertificate => '匯出證書';

  @override
  String get installCertificate => '安裝到系統';

  @override
  String get installCertificateSuccess => '證書已安裝';

  @override
  String validUntil(Object date) {
    return '有效期至 $date';
  }

  @override
  String get mitmCertificateExportTip => '匯出後在要解密的設備上信任此證書。';

  @override
  String get mitmTrustReady => '已信任';

  @override
  String get mitmTrustUntrusted => '未完全信任';

  @override
  String get mitmTrustNotInstalled => '未安裝';

  @override
  String get mitmTrustChecking => '正在檢查…';

  @override
  String get mitmCertificateAndroidReadyTip => '只有信任用户證書的應用（多為瀏覽器）會被解密。';

  @override
  String get mitmAndroidRootDesc => '未 root 時只解密信任用户證書的應用。';

  @override
  String get mitmCertificateLinuxTip => 'Flatpak 版瀏覽器需要手動匯入匯出的證書。';

  @override
  String mitmCertutilMissing(Object command) {
    return 'Chrome 和 Firefox 使用自己的證書庫，需要 certutil：$command';
  }

  @override
  String mitmMissingStores(Object stores) {
    return '尚未加入：$stores';
  }

  @override
  String get httpRequestsReadFailed => '無法讀取請求';

  @override
  String get requestBodyReadFailed => '無法讀取請求體';

  @override
  String get responseBodyReadFailed => '無法讀取響應體';

  @override
  String mitmGrpcOverLimit(Object size) {
    return '解壓後超過 $size MB，顯示壓縮資料';
  }

  @override
  String mitmUntrustedStores(Object stores) {
    return '已安裝但未信任：$stores';
  }

  @override
  String get mitmSystemStoreFailed => '無法把證書加入系統信任的根證書';

  @override
  String get mitmRootUntilReboot =>
      '未找到可保留證書的 Magisk、KernelSU 或 APatch，重啟手機後需要重新安裝。';

  @override
  String get mitmRootPendingReboot => '證書將在重啟手機後生效。';

  @override
  String get mitmInstallSystemCaTip =>
      '檢測到 root，證書將以 Magisk、KernelSU 或 APatch 模塊“FlClash MITM CA”加入系統信任的根證書。之後本機所有應用都會信任它，持有其私鑰的人可以解密本機的 HTTPS 流量。如需撤銷，可重新生成證書，或在 root 管理器中移除該模塊並重啟。若拒絕 root 授權，將改為安裝用户證書。';

  @override
  String get mitmInstallUserCaTip =>
      '未檢測到 root，證書只能安裝為用户證書。只有信任用户證書的應用（多為瀏覽器）會被解密，其他應用訪問列出的主機會失敗，請不要列出它們的主機。Android 11 起需在系統設定中手動完成安裝。';

  @override
  String mitmCertificateSavedTip(Object fileName) {
    return '已將 $fileName 儲存到“下載”。請在系統設定的“安全 › 加密與憑據 › 安裝證書 › CA 證書”中安裝。';
  }

  @override
  String get openSettings => '開啟設定';

  @override
  String mitmRemoveOldCertificateTip(Object name) {
    return '請在系統設定的“安全 › 加密與憑據 › 信任的憑據 › 用户”中移除舊證書 $name，再安裝新證書。';
  }

  @override
  String mitmOldCertificateLeftTip(Object name) {
    return '無法移除舊證書 $name，請自行從信任的根證書中移除。';
  }

  @override
  String mitmOldSystemCertificateLeftTip(Object name) {
    return '舊證書 $name 仍在系統信任的證書中。請在 root 管理器中允許 FlClash 使用 root 後重新生成，或在其中移除“FlClash MITM CA”模塊並重啟。';
  }

  @override
  String get removeCertificate => '移除證書';

  @override
  String get removeCertificateSuccess => '已移除證書';

  @override
  String get mitmSystemStoreRemoveFailed => '無法把證書從系統信任的根證書中移除';

  @override
  String get mitmRemoveInSettings => '在系統設定中移除';

  @override
  String mitmRemoveUserCertificateTip(Object name) {
    return 'Android 不允許應用移除用户證書。請在“安全 › 加密與憑據 › 信任的憑據 › 用户”中移除 $name。';
  }

  @override
  String get mitmCannotRemove => '無法移除';

  @override
  String get mitmRemoveSystemCertificateTip =>
      '證書由 root 模塊“FlClash MITM CA”加入系統。請在 root 管理器中允許 FlClash 使用 root 後再試，或在其中移除該模塊並重啟手機。';

  @override
  String get mitmDecryptHost => '解密此主機';

  @override
  String mitmDecryptHostTip(Object host) {
    return '要把 $host 加入主機名清單嗎？之後 FlClash 能讀取發往它的內容，包括 Cookie 和密碼。';
  }

  @override
  String get mitmClientRefusedCertificate => '客户端拒絕了證書。請安裝證書；如果應用固定了證書，請排除此主機。';

  @override
  String get mitmExcludeHost => '排除解密';

  @override
  String mitmExcludeHostTip(Object host) {
    return '要把 -$host 加到主機名清單頂部嗎？之後不再解密該主機。';
  }

  @override
  String get urlRewrite => 'URL 重寫';

  @override
  String get headerRewrite => 'Header 重寫';

  @override
  String get bodyRewrite => 'Body 重寫';

  @override
  String get mapLocal => '本地映射';

  @override
  String get requestBodyMock => '請求體替換';

  @override
  String get clientSourceAddress => '客户端地址';

  @override
  String get skipVerifyHostname => '不校驗證書的主機';

  @override
  String get mitmModules => '模塊';

  @override
  String get mitmModule => '模塊';

  @override
  String get mitmModuleInvalid =>
      '這不是 Surge 模塊、Loon 插件、Quantumult X 片段或 Stash 覆寫';

  @override
  String get arguments => '參數';

  @override
  String get mitmRoutingRules => '分流規則';

  @override
  String get mitmIgnoredLines => '忽略的行';

  @override
  String get mitmModuleRulesDesc => '先於配置自身的規則匹配。';

  @override
  String get mitmRequestRulesDesc =>
      'URL-REGEX 和 USER-AGENT 規則改作 URL 重寫，HTTPS 只對主機名中的主機生效。';

  @override
  String mitmModuleSystemTip(Object system) {
    return '為 $system 編寫，部分行可能不適用於本設備。';
  }

  @override
  String mitmModuleRequirementTip(Object requirement) {
    return '模塊要求 $requirement，本設備不滿足，可能無法按預期工作。';
  }

  @override
  String mitmExitModules(Object modules) {
    return '來自模塊：$modules';
  }

  @override
  String get mitmModuleRiskTitle => '啟用此模塊？';

  @override
  String get mitmNetworkRisk => '啟用時會覆蓋下列網絡設定。';

  @override
  String mitmSkipVerifyRisk(Object hosts) {
    return '開啟後，將不再校驗下列主機的伺服器證書，冒充這些伺服器的連線不會被發現：$hosts';
  }

  @override
  String mitmClientSourceRisk(Object addresses) {
    return '它只為這些客户端解密：$addresses。開啟 TUN 時，本機應用經 TUN 地址連入 FlClash，可能因此不再解密。';
  }

  @override
  String get mitmClientSourceTunTip => '開啟 TUN 時，需包含 TUN 地址才能解密本機應用。';

  @override
  String get mitmNetworkChanges => '網絡設定';

  @override
  String mitmChangeReplace(Object values) {
    return '替換為 $values';
  }

  @override
  String mitmChangeInsert(Object values) {
    return '在前面新增 $values';
  }

  @override
  String mitmChangeAppend(Object values) {
    return '新增 $values';
  }

  @override
  String get mitmChangeOverridesYours => '會蓋過你的設定';

  @override
  String mitmChangeReplacedBy(Object module) {
    return '已被模塊 $module 覆蓋';
  }

  @override
  String mitmSkipSection(Object section) {
    return '不支持 [$section] 段';
  }

  @override
  String get mitmSkipSetting => '不支持此設定';

  @override
  String get mitmSkipScriptType => '不支持此類腳本';

  @override
  String get mitmSkipRule => '不支持此規則類型';

  @override
  String get mitmSkipHttpRulePolicy =>
      'URL-REGEX 和 USER-AGENT 規則只能用 REJECT 類策略';

  @override
  String get mitmSkipFinalRule => '模塊的規則排在最前面，兜底規則會蓋住後面的所有規則';

  @override
  String get mitmSkipDeviceRule => '這類規則依賴 FlClash 讀不到的設備或網絡資訊';

  @override
  String get mitmSkipRequirement => '這一行的使用條件在本設備上不滿足';

  @override
  String get mitmSkipManagedCa => 'CA 證書由 FlClash 管理，模塊不能更改';

  @override
  String get mitmSkipProxies => '模塊不能修改節點和策略組';

  @override
  String get mitmSkipAppOnly => '這是原 App 獨有的功能，FlClash 沒有對應項';

  @override
  String get mitmSkipReflect => 'FlClash 不能把資料包原路彈回';

  @override
  String get mitmSkipConditional => '不支持條件重寫';

  @override
  String get mitmSkipSkipVerifyAll => '不會對全部主機關閉證書校驗';

  @override
  String get mitmSkipRelativeData => '此行引用的檔案不是附件，請改用 URL 或新增為附件';

  @override
  String get mitmSkipNotDownloaded => '其檔案尚未下載';

  @override
  String get mitmSkipUnreadable => '無法識別此行';

  @override
  String get mitmAddLocalFile => '新增本地檔案';

  @override
  String get mitmNewModule => '新建模塊';

  @override
  String get mitmAttachments => '附件';

  @override
  String get mitmAttachmentsDesc => '行內按檔案名引用附件，如 script-path=a.js。';

  @override
  String mitmFileTooLarge(Object size) {
    return '檔案大於 $size MB';
  }

  @override
  String get mitmSkipDisabled => '已被參數關閉';

  @override
  String get mitmSkipEvent => '不支持此事件';

  @override
  String get mitmRunScript => '立即運行';

  @override
  String get mitmScriptCron => '定時';

  @override
  String get mitmScriptEvent => '事件';

  @override
  String get mitmScriptGeneric => '通用';

  @override
  String get mitmExcluded => '排除';

  @override
  String get mitmScriptNoOutput => '腳本已運行完畢，沒有輸出';

  @override
  String get mitmScriptRiskTitle => '運行此模塊的腳本？';

  @override
  String get mitmModulesTurnedOff => '模塊已關閉';

  @override
  String mitmModuleTurnedOffDesc(Object name) {
    return '$name 的更新帶來了你未同意過的腳本或網絡改動';
  }

  @override
  String mitmModulesTurnedOffDesc(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個模塊的更新帶來了你未同意過的腳本或網絡改動',
    );
    return '$_temp0';
  }

  @override
  String get mitmScriptRisk =>
      '它的腳本能讀取並修改所匹配主機的流量，包括 Cookie 和令牌，還能自行發送請求。只在信任其來源時開啟。開啟後，它之後的更新會直接生效。';

  @override
  String get mitmModuleUnreadableRisk => '無法讀取模塊檔案，不清楚它會改動什麼。只在信任其來源時開啟。';

  @override
  String get skipServerCertVerify => '跳過伺服器證書驗證';

  @override
  String get blockQuic => '阻止 QUIC';

  @override
  String get http2 => 'HTTP/2';

  @override
  String get decryptUntrusted => '本機未信任時也解密';

  @override
  String invalidOfCount(Object invalid, Object total) {
    return '$total 條中 $invalid 條無效';
  }

  @override
  String get batchLineInputTip => '每行一項';

  @override
  String get downloadingUpdate => '正在下載更新';

  @override
  String get updateFailed => '更新失敗';

  @override
  String get updateDownloadTest => '更新下載測試';

  @override
  String get liveStatusTest => '實時狀態卡片測試';

  @override
  String get updateDownloadStarted => '已開始下載更新，可在首頁查看進度';

  @override
  String get updateReady => '更新已就緒';

  @override
  String get updateReadyTip => '更新已下載，點擊安裝';

  @override
  String get stopUpdateDownloadTip => '要停止下載更新嗎？';

  @override
  String get forceRestartCoreAsk => '強制重啟核心？';

  @override
  String get forceRestartCoreAskDesc => '進行中的連線會斷開';

  @override
  String get stopUpdateDownloadDesc => '已下載的部分會被刪除';

  @override
  String get stopDownload => '停止';

  @override
  String get updateInstallFailed => '無法安裝更新，可以前往發佈頁手動下載。';

  @override
  String get updateNotVerified => '下載的更新未通過校驗。';

  @override
  String get updateRestartTip => 'FlClash 將關閉以安裝更新，完成後自動重新開啟。';

  @override
  String get updateDownloadFailed => '無法下載更新。';

  @override
  String get updateFileMissing => '未找到更新檔案，請在發佈頁手動下載。';

  @override
  String get defaultNameserverDesc => '用於解析其他 DNS 伺服器的域名，只能填寫 IP 地址。';

  @override
  String get nameserverDesc =>
      '預設使用的 DNS 伺服器，如 223.5.5.5、tls://1.1.1.1、https://dns.google/dns-query。';

  @override
  String get fallbackDesc => 'Nameserver 的結果被 Fallback 過濾判定為污染時，改用這些伺服器的結果。';

  @override
  String get proxyServerNameserverDesc => '僅用於解析代理伺服器的域名。';

  @override
  String get proxyServerNameserverPolicyDesc =>
      '匹配的代理伺服器域名改用此處指定的 DNS 伺服器，優先於 Proxy Server Nameserver。';

  @override
  String get directNameserverDesc => '用於解析直連連線的域名。';

  @override
  String get nameserverPolicyDesc =>
      '匹配的域名改用此處指定的 DNS 伺服器，優先於 Nameserver 和 Fallback。';

  @override
  String get fakeipFilterDesc =>
      '這些域名不使用 Fake-IP，返回真實 IP；過濾模式為 whitelist 時則只有它們使用 Fake-IP。';

  @override
  String get fallbackFilterGeositeDesc => '屬於這些 GeoSite 分類的域名直接使用 Fallback 解析。';

  @override
  String get fallbackFilterIpcidrDesc =>
      'Nameserver 返回這些網段內的 IP 時，改用 Fallback 的結果。';

  @override
  String get fallbackFilterDomainDesc => '這些域名直接使用 Fallback 解析。';

  @override
  String get liveStatus => '實時狀態';

  @override
  String get coreStopped => '核心已停止';

  @override
  String get coreStoppedDesc => '應用與核心的連線已斷開';

  @override
  String coreStoppedWithReason(Object reason) {
    return '應用與核心的連線已斷開：$reason';
  }

  @override
  String mixedPortReset(Object value, Object port) {
    return '混合埠不能是 $value，已恢復為 $port';
  }

  @override
  String get restartCore => '重啟核心';

  @override
  String get installUpdate => '安裝更新';

  @override
  String liveStatusPosition(Object index, Object count) {
    return '第 $index 項，共 $count 項';
  }

  @override
  String get coreStarting => '正在啟動核心';

  @override
  String get coreStartingDesc => '正在連線核心';

  @override
  String get coreRunning => '核心運行中';

  @override
  String get coreRunningDesc => '應用已連線到核心';

  @override
  String get forceRestartCore => '強制重啟';

  @override
  String get vpnPermissionNotGranted =>
      '未獲得 VPN 權限，VPN 沒有啟動。其他應用設為始終開啟的 VPN 時也會如此。';

  @override
  String get vpnServiceStartFailed => 'VPN 服務無法啟動。';

  @override
  String get requestPath => '路徑';

  @override
  String get statusCode => '狀態碼';

  @override
  String get contentKind => '類型';

  @override
  String get httpRewritten => '已改寫';

  @override
  String get httpAnswerReject => '拒絕';

  @override
  String get httpAnswerRedirect => '重定向';

  @override
  String get httpAnswerScript => '腳本響應';

  @override
  String get httpBodyText => '文本';

  @override
  String get httpBodyImage => '圖片';

  @override
  String get regexReplace => '正則替換';

  @override
  String get owningConnection => '所屬連線';

  @override
  String get selectHttpRequest => '選擇一個請求';

  @override
  String get selectHttpRequestHint => '這裏會顯示它的請求、響應和耗時';

  @override
  String httpConditionShows(String count) {
    return '將篩出 $count 個請求';
  }

  @override
  String httpConditionValuesIn(String field) {
    return '當前請求裏的$field';
  }

  @override
  String get httpConditionTip => '同一字段的條件滿足其一即可，不同字段的都要滿足。';

  @override
  String get shadowRemarkRequired => '備註（名稱）不能為空';

  @override
  String get shadowAddressRequired => '地址不能為空';

  @override
  String get shadowPortRange => '埠必須是 1–65535';

  @override
  String get shadowUuidRequired => 'UUID 不能為空';

  @override
  String get shadowPasswordRequired => '密碼不能為空';

  @override
  String get shadowNodeNameExists => '已有同名節點';

  @override
  String shadowSaveFailed(String error) {
    return '儲存失敗：$error';
  }

  @override
  String shadowDeleteNodeConfirm(String name) {
    return '刪除節點「$name」？';
  }

  @override
  String shadowDeleteFailed(String error) {
    return '刪除失敗：$error';
  }

  @override
  String get shadowParseLinkFailed => '無法解析這條連結';

  @override
  String get shadowShareLinkUnavailable => '這個節點無法生成分享連結';

  @override
  String get shadowDialerProxy => '代理通過';

  @override
  String get shadowSubscription => '訂閱';

  @override
  String get shadowNode => '節點';

  @override
  String get shadowAddNode => '新增節點';

  @override
  String get shadowEditServer => '編輯伺服器';

  @override
  String get shadowSave => '儲存';

  @override
  String get shadowSubscriptionNodeReadonly => '訂閱節點由訂閱提供，欄位唯讀；僅可設定「代理通過」。';

  @override
  String get shadowPasteLink => '貼上連結';

  @override
  String get shadowParseLink => '解析連結';

  @override
  String get shadowType => '型別';

  @override
  String get shadowAlgorithm => '演算法';

  @override
  String get shadowPlugin => '外掛';

  @override
  String get shadowPluginOptions => '外掛選項';

  @override
  String get shadowTcpFastOpen => 'TCP 快速開啟';

  @override
  String get shadowUdpForward => 'UDP 轉發';

  @override
  String get shadowRemark => '備註';

  @override
  String get shadowOptional => '可選';

  @override
  String get shadowBelongsToSubscription => '所屬訂閱';

  @override
  String get shadowShareServer => '分享伺服器';

  @override
  String get shadowCopyUrl => '複製網址';

  @override
  String get shadowGroups => '分組';

  @override
  String get shadowNoGroupsYet => '還沒有分組。點 + 新增，或從下方匯入 app.conf。';

  @override
  String shadowMemberCount(int count) {
    return '成員 $count';
  }

  @override
  String shadowFilterHits(int count) {
    return '過濾命中 $count';
  }

  @override
  String get shadowNotActive => '未生效';

  @override
  String get shadowRules => '規則';

  @override
  String get shadowNoRulesYet => '還沒有規則。目前只有預設：GEOIP,CN 直連，其餘走總開關。';

  @override
  String get shadowMasterSwitch => '總開關';

  @override
  String get shadowMoveUp => '上移';

  @override
  String get shadowMoveDown => '下移';

  @override
  String get shadowTools => '工具';

  @override
  String get shadowTestRule => '測試規則';

  @override
  String get shadowImportAppConf => '匯入 app.conf';

  @override
  String get shadowViewGeneratedConfig => '查看生成配置';

  @override
  String get shadowCopyGeneratedConfig => '複製生成配置';

  @override
  String get shadowExportGeneratedConfig => '匯出生成配置';

  @override
  String get shadowRestoreDefaultConfig => '恢復預設配置';

  @override
  String get shadowRestoreConfirmClear => '清除所有自訂分組與規則？訂閱、節點與鏈式設定不受影響。';

  @override
  String get shadowRestoreConfirmUndo => '此操作無法撤銷，確定恢復預設？';

  @override
  String get shadowRestoredDefault => '已恢復預設配置';

  @override
  String get shadowGroupNameRequired => '分組名稱不能為空';

  @override
  String shadowReservedName(String name) {
    return '「$name」是保留名稱';
  }

  @override
  String get shadowGroupNameExists => '已有同名分組';

  @override
  String get shadowInvalidFilterRegex => '過濾正則無效';

  @override
  String shadowDeleteGroupConfirm(String name) {
    return '刪除分組「$name」？指向它的規則會改指總開關。';
  }

  @override
  String get shadowAddGroup => '新增分組';

  @override
  String get shadowEditGroup => '編輯分組';

  @override
  String get shadowName => '名稱';

  @override
  String get shadowGroupNameHint => '如 日本AI';

  @override
  String get shadowGroupType => '類型';

  @override
  String get shadowTestUrl => '測速網址';

  @override
  String get shadowTestIntervalSeconds => '測速間隔（秒）';

  @override
  String get shadowNameFilter => '名稱過濾';

  @override
  String get shadowFilterHint => '正則，如 JP|日本';

  @override
  String get shadowMembersBySelection => '成員由下方勾選決定；填名稱過濾後，命中的節點也會加入。';

  @override
  String shadowFilterHitsNodes(int count) {
    return '過濾命中 $count 個節點（另加下方勾選的成員）。';
  }

  @override
  String get shadowInvalidFilterRegexNote => '過濾正則無效。';

  @override
  String get shadowGroupMembers => '分組成員';

  @override
  String get shadowLocalServers => '本地伺服器';

  @override
  String get shadowCurrentSelection => '目前選擇';

  @override
  String get shadowRuleValueRequired => '規則值不能為空';

  @override
  String get shadowIpCidrPrefix => 'IP-CIDR 需要帶 / 前綴長度';

  @override
  String get shadowDeleteRuleConfirm => '刪除這條規則？';

  @override
  String get shadowAddRule => '新增規則';

  @override
  String get shadowEditRule => '編輯規則';

  @override
  String get shadowValue => '值';

  @override
  String get shadowValueHint => '如 example.com';

  @override
  String get shadowTarget => '目標';

  @override
  String shadowImportedSummary(int groups, int rules) {
    return '已匯入 $groups 個分組、$rules 條規則';
  }

  @override
  String get shadowImportAppConfDesc =>
      '貼上 Shadowrocket 的 app.conf 內容，或從檔案選擇。只匯入 [Proxy Group] 與 [Rule]；節點由現有訂閱提供，分組成員按節點名對應。';

  @override
  String get shadowChooseFromFile => '從檔案選擇';

  @override
  String get shadowParse => '解析';

  @override
  String shadowParseResult(int groups, int rules) {
    return '解析結果：$groups 個分組、$rules 條規則';
  }

  @override
  String shadowGroupPreviewLine(
    String name,
    String type,
    int count,
    String filterPart,
  ) {
    return '分組 $name（$type，成員 $count$filterPart）';
  }

  @override
  String shadowGroupPreviewFilter(String filter) {
    return '，過濾 $filter';
  }

  @override
  String get shadowOverwriteImport => '覆蓋匯入';

  @override
  String get shadowMergeImport => '合併匯入';

  @override
  String get shadowGeneratedConfig => '生成配置';

  @override
  String shadowReadFailed(String error) {
    return '讀取失敗：$error';
  }

  @override
  String get shadowNoLocalNodes => '暫無本地節點';

  @override
  String shadowNodeCount(int count) {
    return '$count 個節點';
  }

  @override
  String get shadowTapPlusToAddNode => '點右上角 + 新增節點';

  @override
  String get shadowNoNodesTapInfo => '暫無節點，點 i 更新或檢查訂閱';

  @override
  String shadowTrafficUsed(String used, String total) {
    return '已用 $used / $total';
  }

  @override
  String shadowExpiresOn(String date) {
    return '到期 $date';
  }

  @override
  String shadowUpdatedAt(String time) {
    return '更新於 $time';
  }

  @override
  String shadowDirectFailedTip(String name) {
    return '「$name」直連失敗。此節點未設代理通過，若它需要經前置節點撥號，請在節點頁設定代理通過。';
  }

  @override
  String get shadowGoSettings => '設定';

  @override
  String get shadowNodeListLoadFailed => '節點清單讀取失敗，請稍後再試。';

  @override
  String get shadowNoNodesYet => '還沒有節點';

  @override
  String get shadowNoNodesDesc => '新增一個本地節點，或經 Subscribe 型別新增訂閱。';

  @override
  String get shadowAddSubscription => '新增訂閱';

  @override
  String get shadowModeConfig => '配置';

  @override
  String get shadowModeDirect => '直連';

  @override
  String get shadowModeGlobal => '全局';

  @override
  String get shadowGlobalRouting => '全域路由';

  @override
  String get shadowExpandSectionFirst => '先展開分段再測速';

  @override
  String get shadowConnectivityTest => '連通性測試';

  @override
  String get shadowTimeout => '超時';

  @override
  String get shadowSortByDelay => '按延遲排序';

  @override
  String get shadowCancelSortByDelay => '取消按延遲排序';

  @override
  String shadowNodeDialerInactive(String name) {
    return '$name · 代理通過未生效';
  }

  @override
  String get shadowOnDemand => '按需求連線';

  @override
  String get shadowAlwaysOn => '始終開啟';

  @override
  String get shadowAlwaysOnDesc =>
      '由系統控制：在系統 VPN 設定中為本應用開啟「始終開啟的 VPN」後，開機自動連線，VPN 斷線時系統會阻斷流量直至恢復。';

  @override
  String get shadowSystemVpnSettings => '系統 VPN 設定';

  @override
  String get shadowOnDemandDesc =>
      '連上清單中的 Wi-Fi 時自動暫停代理（例如家中網絡），離開後自動恢復。讀取 Wi-Fi 名稱需要定位權限。';

  @override
  String get shadowWifiPauseList => 'Wi-Fi 暫停清單';

  @override
  String get shadowNotSet => '未設定';

  @override
  String shadowNetworkCount(int count) {
    return '$count 個網絡';
  }

  @override
  String shadowNetworkCountSuspended(int count) {
    return '$count 個網絡（暫停中）';
  }

  @override
  String get shadowPlatformDifferences => '平台差異';

  @override
  String get shadowOnDemandPlatformDesc =>
      'Shadowrocket 的按需求規則（按域名或應用自動連線/斷開）依賴 iOS 的 NEOnDemandRule；Android 第三方 VPN 沒有等價機制，「睡眠時斷開」「顯示斷開資訊」亦無對應開關。最接近的組合是上面的系統始終開啟加 Wi-Fi 暫停。';

  @override
  String get shadowPortNumberRange => '埠需為 1–65535 的數字';

  @override
  String shadowTestFailed(String error) {
    return '測試失敗：$error';
  }

  @override
  String get shadowRuleTestDesc =>
      '輸入域名或 IP，按生成配置的規則順序判定命中哪一條、出口是哪個節點。IP 類規則會先解析域名再判定；進程、規則集等本頁無法判定的規則會列明。';

  @override
  String get shadowDomainOrIpHint => '域名或 IP，例如 example.com';

  @override
  String get shadowTargetPortOptional => '目標埠（可選）';

  @override
  String get shadowTesting => '測試中…';

  @override
  String get shadowTest => '測試';

  @override
  String get shadowNoRuleMatched => '沒有規則命中';

  @override
  String get shadowMatchedRule => '命中規則';

  @override
  String shadowViaUdpSubRule(String rule) {
    return '經 UDP 子規則 $rule';
  }

  @override
  String shadowTargetValue(String target) {
    return '目標：$target';
  }

  @override
  String shadowExitValue(String exit) {
    return '出口：$exit';
  }

  @override
  String shadowResolvedResult(String ips) {
    return '解析結果：$ips';
  }

  @override
  String get shadowGeoNotReady => 'Geo 資料檔未就緒，GEOSITE/GEOIP 規則未能判定';

  @override
  String get shadowUnjudgedRules => '以下規則在本頁未能判定，核心實際連線時可能先命中其中一條：';

  @override
  String get shadowDelayTest => '延遲測試';

  @override
  String get shadowTestMethod => '測試方法';

  @override
  String get shadowUnifiedDelay => '統一延遲';

  @override
  String get shadowTestUrlLabel => '測試網址';

  @override
  String get shadowDelayMethodDesc =>
      '核心以 HTTP 請求經代理計時；Shadowrocket 的 CONNECT 測試方法在 mihomo 沒有對應實現，故不提供切換。統一延遲開啟時，測試會扣除握手時間，數值較接近實際體驗。';

  @override
  String get shadowInvalidTestUrl => '請輸入有效的 http:// 或 https:// 網址';

  @override
  String get shadowTcpConcurrentDial => 'TCP 並發撥號';

  @override
  String get shadowTcpConcurrentDesc =>
      '開啟時，核心會同時嘗試節點解析出的多個地址，取最快接通的一個，減少單一地址不通時的等待。TCP 保活間隔在「隧道」頁調整。';

  @override
  String get shadowUdpForwardDesc =>
      '開啟時 UDP 按配置規則轉發；關閉時全部 UDP 直連。DNS 查詢仍由核心解析，不受此開關影響。';

  @override
  String get shadowEnableForwarding => '開啟轉發';

  @override
  String get shadowBlockStunDesc =>
      '阻止 STUN 請求（UDP/TCP 3478、5349 埠與 stun 域名），防止 WebRTC 洩漏真實 IP。';

  @override
  String get shadowDisableStun => '禁用 STUN';

  @override
  String get shadowAllowedPortsDesc =>
      '留空允許全部埠；填 0 不允許任何埠轉發；多個埠以逗號分隔，可用範圍如 1000-2000。未允許的 UDP 直連，允許的按配置規則走。轉發關閉時此項不生效。';

  @override
  String get shadowUdpTimeoutDesc =>
      'UDP 會話超時（秒），對應核心 TUN 的 udp-timeout。Shadowrocket 預設 30 秒；未設定時沿用核心預設，修改後即時生效。';

  @override
  String get shadowUdpNodeSupportDesc =>
      'UDP 轉發需要節點本身支援 UDP（見節點編輯頁的「UDP 轉發」開關）；不支援 UDP 的節點會令 UDP 連線失敗，TCP 不受影響。';

  @override
  String get shadowAllowedPorts => '允許埠';

  @override
  String get shadowAll => '全部';

  @override
  String get shadowPortsFormatError =>
      '格式不正確：用逗號分隔埠或範圍，如 53,443,1000-2000；0 表示全不允許。';

  @override
  String get shadowPortsHint => '留空 = 全部允許';

  @override
  String get shadowTimeoutLabel => '超時';

  @override
  String shadowSecondsValue(int value) {
    return '$value 秒';
  }

  @override
  String get shadowCoreDefault => '核心預設';

  @override
  String get shadowTimeoutRangeError => '請輸入 1–86400 之間的秒數。';

  @override
  String get shadowSecondsUnit => '秒';

  @override
  String get shadowOff => '關閉';

  @override
  String shadowEveryHours(int count) {
    return '每 $count 小時';
  }

  @override
  String get shadowUrlRequired => 'URL 不能為空';

  @override
  String get shadowUrlInvalid => 'URL 格式不正確';

  @override
  String get shadowMaxMustPositive => '最大值必須是正整數';

  @override
  String get shadowSubscriptionFallbackName => '訂閱';

  @override
  String shadowSubscriptionAddedUpdateFailed(String error) {
    return '訂閱已新增，但首次更新失敗：$error';
  }

  @override
  String get shadowSubscriptionUpdated => '訂閱已更新';

  @override
  String shadowUpdateFailed(String error) {
    return '更新失敗：$error';
  }

  @override
  String shadowDeleteSubscriptionConfirm(String name) {
    return '刪除訂閱「$name」？其節點會一併移除。';
  }

  @override
  String get shadowTriDefault => '預設';

  @override
  String get shadowTriOn => '開啟';

  @override
  String get shadowAutoUpdate => '自動更新';

  @override
  String get shadowMaxNodes => '最大值';

  @override
  String get shadowMaxNodesHint => '最大值說明';

  @override
  String get shadowMaxNodesDesc =>
      '限制此訂閱最多保留的節點數，超出部分按訂閱順序捨棄。留空表示不限制。經 provider 提供的節點不受此限。';

  @override
  String get shadowUserAgent => '用戶代理';

  @override
  String get shadowPassword => '密碼';

  @override
  String get shadowFilter => '過濾';

  @override
  String get shadowFilterHintKeywords => '關鍵字或正則';

  @override
  String get shadowSubscriptionOptionsDesc =>
      'UDP 轉發、允許不安全與 TCP 快速開啟會覆寫此訂閱每個節點的對應參數；「預設」保留訂閱原值。過濾以關鍵字（空格分隔）或正則比對節點名，只保留命中的節點。';

  @override
  String get shadowAllowInsecure => '允許不安全';

  @override
  String get shadowNodeCountLabel => '節點數';

  @override
  String get shadowTraffic => '流量';

  @override
  String get shadowExpiry => '到期';

  @override
  String get shadowLastUpdated => '上次更新';

  @override
  String get shadowUpdateNow => '立即更新';

  @override
  String get shadowDeleteSubscription => '刪除訂閱';

  @override
  String get shadowNeverUpdated => '未更新';

  @override
  String get shadowAdvanced => '高階';

  @override
  String get shadowTunnel => '隧道';

  @override
  String shadowWarnGroupLineUnparsable(String line) {
    return '分組行無法解析：$line';
  }

  @override
  String shadowWarnGroupDuplicate(String name) {
    return '分組「$name」重複，只保留第一個';
  }

  @override
  String shadowWarnGroupTypeUnsupported(String name, String type) {
    return '分組「$name」類型「$type」不受支援，已跳過';
  }

  @override
  String shadowWarnLoadBalanceConverted(String name) {
    return '分組「$name」的 load-balance 已轉為故障轉移';
  }

  @override
  String shadowWarnRuleLineUnparsable(String line) {
    return '規則行無法解析：$line';
  }

  @override
  String shadowWarnRuleTypeUnsupported(String type) {
    return '規則類型「$type」不受支援，已跳過';
  }

  @override
  String shadowWarnRuleTargetRemapped(String name) {
    return '規則目標「$name」不是已匯入分組，已改指總開關';
  }

  @override
  String shadowWarnGroupFilterInvalid(String name) {
    return '分組「$name」的過濾正則無效，已忽略';
  }

  @override
  String shadowWarnGroupNoMembers(String name) {
    return '分組「$name」沒有成員，未生成';
  }

  @override
  String shadowWarnGroupBuiltinName(String name) {
    return '分組「$name」與內建出站同名，未生成';
  }

  @override
  String shadowWarnDialerTargetMissing(String name) {
    return '節點「$name」的代理通過目標不存在，已忽略';
  }

  @override
  String shadowWarnDialerLoop(String name) {
    return '節點「$name」的代理通過形成回環，已忽略';
  }

  @override
  String shadowWarnDialerPendingSync(String name) {
    return '節點「$name」的代理通過待節點清單同步後生效';
  }

  @override
  String get shadowWarnSubscriptionFilterConflict =>
      '訂閱過濾與 provider 自帶多重 filter 衝突，已保留 provider 的';

  @override
  String shadowWarnGroupCycle(String name, String other) {
    return '分組「$name」與「$other」互相引用，已斷開一邊';
  }

  @override
  String shadowWarnRuleTargetMissing(String type, String ruleValue) {
    return '規則「$type,$ruleValue」的目標不存在，已跳過';
  }

  @override
  String shadowWarnRuleValueMissing(String type) {
    return '規則「$type」缺少值，已跳過';
  }

  @override
  String shadowWarnUdpPortsInvalid(String ports) {
    return 'UDP 允許埠「$ports」格式不正確，已忽略';
  }

  @override
  String get shadowGroupSelect => '手動選擇';

  @override
  String get shadowGroupUrlTest => '自動測速';

  @override
  String get shadowGroupFallback => '故障轉移';

  @override
  String get shadowNodeGone => '節點已不存在，請重新整理後再試';

  @override
  String get shadowSetupFallback => '已回退至上一份可用配置';
}

/// The translations for Chinese, as used in Taiwan (`zh_TW`).
class AppLocalizationsZhTw extends AppLocalizationsZh {
  AppLocalizationsZhTw() : super('zh_TW');

  @override
  String get rule => '規則';

  @override
  String get rules => '規則';

  @override
  String get global => '全域';

  @override
  String get direct => '直連';

  @override
  String get dashboard => '首頁';

  @override
  String get proxies => '代理';

  @override
  String get profile => '配置';

  @override
  String get profiles => '配置';

  @override
  String get data => '資料';

  @override
  String get tools => '設定';

  @override
  String get logs => '日誌';

  @override
  String get resources => '資源';

  @override
  String get trafficUsage => '流量統計';

  @override
  String get networkSpeed => '網路速度';

  @override
  String get outboundMode => '出站模式';

  @override
  String get serviceStatus => '服務狀態';

  @override
  String get serviceRestricted => '訪問受限';

  @override
  String get serviceAvailable => '可用';

  @override
  String get serviceUnavailable => '不可用';

  @override
  String get serviceFailed => '檢測失敗';

  @override
  String get serviceDisallowedIsp => '不允許的 ISP';

  @override
  String get serviceBlocked => '已被封禁';

  @override
  String get serviceUnsupportedRegion => '地區不支援';

  @override
  String get serviceOriginalsOnly => '僅限自制內容';

  @override
  String get serviceComingSoon => '即將上線';

  @override
  String get servicePending => '待檢測';

  @override
  String get serviceManage => '管理服務';

  @override
  String get serviceCheckAll => '全部檢測';

  @override
  String get upload => '上傳';

  @override
  String get download => '下載';

  @override
  String get usedTraffic => '已用流量';

  @override
  String get totalTraffic => '總流量';

  @override
  String get expireTime => '到期時間';

  @override
  String get nullProfileDesc => '新增一個配置檔案後即可開始使用';

  @override
  String get settings => '設定';

  @override
  String get language => '語言';

  @override
  String get defaultText => '預設';

  @override
  String get more => '更多';

  @override
  String get other => '其他';

  @override
  String get about => '關於';

  @override
  String get en => 'English';

  @override
  String get ja => '日本語';

  @override
  String get ko => '한국어';

  @override
  String get zhHK => '繁體粵語';

  @override
  String get zhTW => '繁體中文';

  @override
  String get theme => '主題';

  @override
  String get extend => '擴充套件';

  @override
  String get runtimeConfig => '執行時配置';

  @override
  String get allowLan => '區域網代理';

  @override
  String get tun => '虛擬網路卡';

  @override
  String get tunDesc => '虛擬網路卡僅在管理員模式生效。';

  @override
  String get minimizeOnExit => '退出時最小化';

  @override
  String get autoLaunch => '自啟動';

  @override
  String get silentLaunch => '靜默啟動';

  @override
  String get autoRun => '自動執行';

  @override
  String get autoRunDesc => '自動執行會在開啟應用時啟動代理。';

  @override
  String get logcat => '日誌捕獲';

  @override
  String get logcatDesc => '關閉日誌捕獲會隱藏日誌入口。';

  @override
  String get autoCheckUpdate => '自動檢查更新';

  @override
  String get updateChannel => '更新渠道';

  @override
  String get updateChannelStable => '正式版';

  @override
  String get updateChannelPre => '預覽版';

  @override
  String get checkCertificate => '校驗 TLS 證書';

  @override
  String get checkCertificateDesc => '關閉證書校驗後，訂閱和備份可能遭中間人攻擊。';

  @override
  String get accessControl => '訪問控制';

  @override
  String get edit => '編輯';

  @override
  String get confirm => '確定';

  @override
  String get update => '更新';

  @override
  String get add => '新增';

  @override
  String get save => '儲存';

  @override
  String get delete => '刪除';

  @override
  String get seconds => '秒';

  @override
  String get qrcode => '二維碼';

  @override
  String get qrcodeDesc => '掃描二維碼獲取配置檔案';

  @override
  String get url => 'URL';

  @override
  String get link => '連結';

  @override
  String get file => '檔案';

  @override
  String get name => '名稱';

  @override
  String get profileNameNullValidationDesc => '請輸入配置名稱';

  @override
  String get rename => '重新命名';

  @override
  String get profileUrlNullValidationDesc => '請輸入配置URL';

  @override
  String get profileUrlInvalidValidationDesc => '請輸入有效配置URL';

  @override
  String get autoUpdate => '自動更新';

  @override
  String get autoUpdateInterval => '自動更新間隔';

  @override
  String get profileAutoUpdateIntervalNullValidationDesc => '請輸入自動更新間隔時間';

  @override
  String get profileAutoUpdateIntervalInvalidValidationDesc => '請輸入有效間隔時間格式';

  @override
  String get themeMode => '主題模式';

  @override
  String get themeColor => '主題色彩';

  @override
  String get preview => '預覽';

  @override
  String get auto => '自動';

  @override
  String get light => '淺色';

  @override
  String get dark => '深色';

  @override
  String get importFromLink => '從連結匯入';

  @override
  String get sendFromPhone => '從手機傳送';

  @override
  String get sendFromPhoneTip => '用手機相機掃描二維碼，在開啟的頁面裡貼上連結。兩臺裝置需要連在同一個網路。';

  @override
  String get sendFromPhoneNoNetwork => '這臺裝置沒有連線區域網';

  @override
  String get sendFromPhonePermissionDenied =>
      '從手機接收連結需要「附近的裝置」許可權，FlClash 才能訪問區域網。請在應用設定中開啟。';

  @override
  String get sendFromPhonePageTitle => '把連結傳送到 FlClash';

  @override
  String get sendFromPhonePageHint => '訂閱連結或代理分享連結';

  @override
  String get send => '傳送';

  @override
  String get sendFromPhonePageSent => '已傳送，請在另一臺裝置上確認匯入。';

  @override
  String get sendFromPhoneConfirmTitle => '匯入手機發來的連結？';

  @override
  String get shareQrcodeTip => '在另一臺裝置上用 FlClash 掃碼即可匯入此配置。';

  @override
  String get qrcodeTooLongTip => '連結過長，無法生成二維碼，請改用“複製連結”。';

  @override
  String get submit => '提交';

  @override
  String createProfileFromUrlTip(Object url) {
    return '是否要透過 $url 建立配置？';
  }

  @override
  String get create => '建立';

  @override
  String get pleaseUploadValidQrcode => '請上傳有效的二維碼';

  @override
  String get blacklistMode => '黑名單模式';

  @override
  String get whitelistMode => '白名單模式';

  @override
  String get selectAll => '全選';

  @override
  String get cancelSelectAll => '取消全選';

  @override
  String get appAccessControl => '應用訪問控制';

  @override
  String get accessControlAllowDesc => '只允許已選取的應用進入 VPN';

  @override
  String get accessControlNotAllowDesc => '已選取的應用將會被排除在 VPN 之外';

  @override
  String get accessControlDisabledDesc => '應用訪問控制已關閉';

  @override
  String accessControlSelectedCount(num count) {
    return '已選 $count';
  }

  @override
  String get port => '連接埠';

  @override
  String get logLevel => '日誌等級';

  @override
  String get show => '顯示';

  @override
  String get exit => '退出';

  @override
  String get systemProxy => '系統代理';

  @override
  String get safeMode => '安全模式';

  @override
  String safeModeAppTitle(Object appName) {
    return '$appName（安全模式）';
  }

  @override
  String get project => '專案';

  @override
  String get core => '核心';

  @override
  String get tabAnimation => '選項卡動畫';

  @override
  String get desc => '基於ClashMeta的多平臺代理客戶端，簡單易用，開源無廣告。';

  @override
  String get startVpn => '正在啟動VPN…';

  @override
  String get stopVpn => '正在停止VPN…';

  @override
  String get localNetworkDeniedTip => '本地網路許可權被拒絕：已改用 gvisor 棧，區域網無法訪問。';

  @override
  String get compatible => '相容模式';

  @override
  String get notSelectedTip => '目前代理組無法選取';

  @override
  String get changeProxyFailedTip => '切換代理失敗，已恢復上一次的選擇';

  @override
  String get databaseWriteFailedTip => '儲存更改失敗，已回滾';

  @override
  String get tip => '提示';

  @override
  String get account => '賬號';

  @override
  String get backup => '備份';

  @override
  String get backupSuccess => '備份成功';

  @override
  String get noInfo => '暫無資訊';

  @override
  String get pleaseBindWebDAV => '請繫結WebDAV';

  @override
  String get bind => '繫結';

  @override
  String get connectivity => '連通性：';

  @override
  String get webDAVConfiguration => 'WebDAV配置';

  @override
  String get address => '地址';

  @override
  String get addressTip => '請輸入有效的WebDAV地址';

  @override
  String get password => '密碼';

  @override
  String get authentication => '認證';

  @override
  String get authenticationSystemProxyDesc => '認證啟用時，系統代理不生效。';

  @override
  String get checkUpdate => '檢查更新';

  @override
  String get discoverNewVersion => '發現新版本';

  @override
  String get checkUpdateError => '當前應用已經是最新版了';

  @override
  String get goDownload => '前往下載';

  @override
  String get unknown => '未知';

  @override
  String get country => '區域';

  @override
  String get search => '搜尋';

  @override
  String get allowBypass => '允許應用繞過VPN';

  @override
  String get externalController => '外部控制器';

  @override
  String get externalControllerDesc => '外部控制器監聽 9090 埠。';

  @override
  String get externalControllerSecret => '外部控制器金鑰';

  @override
  String get ipv6Desc => '開啟 IPv6 後才會接收 IPv6 流量。';

  @override
  String get app => '應用';

  @override
  String get general => '常規';

  @override
  String get startupAndBackground => '啟動與後臺';

  @override
  String get logsAndDiagnostics => '日誌與診斷';

  @override
  String get userAgent => '使用者代理';

  @override
  String get unifiedDelay => '統一延遲';

  @override
  String get tcpConcurrent => 'TCP併發';

  @override
  String get geodataLoader => 'Geo低記憶體模式';

  @override
  String get requests => '請求';

  @override
  String get recentRequests => '最近請求';

  @override
  String get alwaysFindProcess => '始終查詢程式';

  @override
  String get init => '初始化';

  @override
  String get infiniteTime => '長期有效';

  @override
  String get connections => '連線';

  @override
  String get liveConnections => '實時連線';

  @override
  String get speed => '速度';

  @override
  String get closeActiveConnections => '關閉全部活動連線';

  @override
  String closeActiveConnectionsTip(int count) {
    return '關閉全部 $count 條活動連線？正在使用它們的應用會自行重連，進行中的下載或通話可能中斷。';
  }

  @override
  String get connectionsAll => '全部';

  @override
  String get connectionsActive => '活動';

  @override
  String get connectionsFailed => '失敗';

  @override
  String get connectionsDecrypted => '已解密';

  @override
  String get connectionRuleGlobal => '全域性模式';

  @override
  String get connectionRuleNone => '未經規則';

  @override
  String get failureRefused => '連線被拒絕';

  @override
  String get failureUnreachable => '不可達';

  @override
  String get failureDns => 'DNS 解析失敗';

  @override
  String get dnsNoSuchDomain => '域名不存在';

  @override
  String get dnsServerFailure => '上游出錯';

  @override
  String get dnsRefused => '上游拒絕了查詢';

  @override
  String get dnsTimedOut => '查詢逾時';

  @override
  String get dnsBlockedByRule => '被規則攔截';

  @override
  String get failureHandshake => '握手失敗';

  @override
  String get failureOther => '其他錯誤';

  @override
  String get connectionClosed => '已關閉';

  @override
  String get timeline => '時間線';

  @override
  String get connectionInfo => '資訊';

  @override
  String get decryption => '解密';

  @override
  String connectionRuleIndex(Object number) {
    return '第 $number 條';
  }

  @override
  String get handshake => '握手';

  @override
  String get now => '現在';

  @override
  String get mitmCertificateRefused => '客戶端拒絕了證書';

  @override
  String get connectionEndLocal => '本地關閉';

  @override
  String get connectionEndRemote => '對端關閉';

  @override
  String get connectionEndFinished => '已結束';

  @override
  String get connectionEndReset => '被重設';

  @override
  String get connectionEndCore => '被核心關閉';

  @override
  String get fakeIpMapping => 'fake-ip 對映';

  @override
  String get dnsFromHosts => '來自 hosts';

  @override
  String get condition => '條件';

  @override
  String get addCondition => '新增條件';

  @override
  String get conditionField => '欄位';

  @override
  String get conditionContains => '包含';

  @override
  String get conditionEquals => '等於';

  @override
  String get conditionTip =>
      '同一欄位的條件滿足其一即可，不同欄位的都要滿足。搜尋框裡也能這樣寫：host:github.com -app:slack';

  @override
  String get conditionNotContains => '不包含';

  @override
  String get conditionNotEquals => '不等於';

  @override
  String get editCondition => '編輯條件';

  @override
  String conditionValuesIn(String field) {
    return '當前連線裡的$field';
  }

  @override
  String conditionShows(String count) {
    return '將篩出 $count 條連線';
  }

  @override
  String get conditionRows => '同一行滿足其一，各行都要滿足';

  @override
  String get clearAll => '清除全部';

  @override
  String get conditionOr => '或';

  @override
  String get selectConnection => '選擇一條連線';

  @override
  String get selectConnectionHint => '這裡會顯示它的時間線、HTTP 請求和連線資訊';

  @override
  String get selectDnsQuery => '選擇一次查詢';

  @override
  String get selectDnsQueryHint => '這裡會顯示它的應答、上游，以及相關的連線';

  @override
  String get relatedConnections => '相關的連線';

  @override
  String get upstream => '上游';

  @override
  String get dnsQueryFields => '查詢';

  @override
  String dnsQueryAskedBy(String initiator) {
    return '$initiator發起';
  }

  @override
  String get dnsConditionTip => '同一欄位的條件滿足其一即可，不同欄位的都要滿足。';

  @override
  String dnsConditionValuesIn(String field) {
    return '當前查詢裡的$field';
  }

  @override
  String dnsConditionShows(String count) {
    return '將篩出 $count 次查詢';
  }

  @override
  String get connectionPath => '鏈路';

  @override
  String get processPath => '程式路徑';

  @override
  String get proxyNode => '節點';

  @override
  String get closingTime => '關閉時間';

  @override
  String processUid(int uid) {
    return 'UID $uid';
  }

  @override
  String get onlyThisApp => '只看此應用';

  @override
  String get onlyThisDomain => '只看此域名';

  @override
  String get hideThisHost => '隱藏此主機';

  @override
  String get copySummary => '複製摘要';

  @override
  String get copyDomain => '複製域名';

  @override
  String get copyAnswers => '複製應答';

  @override
  String get viewHttp => '檢視 HTTP';

  @override
  String get inbound => '入站';

  @override
  String get intranetIP => '內網 IP';

  @override
  String get view => '檢視';

  @override
  String get cut => '剪下';

  @override
  String get copy => '複製';

  @override
  String get clipboardWriteFailed => '無法複製到剪貼簿，所選內容可能過大';

  @override
  String get paste => '貼上';

  @override
  String get testUrl => '測速連結';

  @override
  String get delayTestTimeout => '延遲測試逾時';

  @override
  String get sync => '同步';

  @override
  String get exclude => '從最近任務中隱藏';

  @override
  String get compact => '緊湊';

  @override
  String get tab => '分頁';

  @override
  String get list => '清單';

  @override
  String get delay => '延遲';

  @override
  String get style => '風格';

  @override
  String get size => '尺寸';

  @override
  String get sort => '排序';

  @override
  String get columns => '列數';

  @override
  String get proxyGroup => '策略組';

  @override
  String get go => '前往';

  @override
  String get externalLink => '外部連結';

  @override
  String get otherContributors => '其他貢獻者';

  @override
  String get appIconDesign => '應用圖示設計';

  @override
  String get autoCloseConnections => '自動關閉連線';

  @override
  String get onlyStatisticsProxy => '僅統計代理流量';

  @override
  String get showNotificationStopAction => '通知欄顯示停止按鈕';

  @override
  String get pureBlackMode => '純黑模式';

  @override
  String get sidebar => '側邊欄';

  @override
  String get backgroundBlur => '背景模糊';

  @override
  String get liquidGlass => '液態玻璃';

  @override
  String get keepAliveIntervalDesc => 'TCP保持活動間隔';

  @override
  String get entries => '個條目';

  @override
  String get local => '本地';

  @override
  String get remote => '遠端';

  @override
  String get mode => '模式';

  @override
  String get time => '時間';

  @override
  String get source => '來源';

  @override
  String get action => '操作';

  @override
  String get intelligentSelected => '智慧選擇';

  @override
  String get clipboardImport => '剪貼簿匯入';

  @override
  String get clipboardNoPackageNames => '剪貼簿中沒有有效的包名';

  @override
  String get clipboardExport => '匯出剪貼簿';

  @override
  String get layout => '佈局';

  @override
  String get tight => '緊湊';

  @override
  String get standard => '標準';

  @override
  String get ultra => '極致';

  @override
  String get loose => '寬鬆';

  @override
  String get profilesSort => '配置排序';

  @override
  String get start => '啟動';

  @override
  String get runTime => '執行時長';

  @override
  String get stop => '暫停';

  @override
  String get key => '鍵';

  @override
  String get value => '值';

  @override
  String get options => '選項';

  @override
  String get enabled => '已開啟';

  @override
  String get disabled => '已關閉';

  @override
  String get loopback => 'UWP 迴環解鎖';

  @override
  String get providers => '外部資源';

  @override
  String get proxyProviders => '代理集';

  @override
  String get ruleProviders => '規則集';

  @override
  String get providerUrlTip => '僅支援遠端資源';

  @override
  String get ruleSetEmptyTip => '規則集中沒有可用的條目';

  @override
  String get ruleSetMixedTip => '規則集同時包含域名和 IP 段，無法判斷型別';

  @override
  String get ruleSetInvalidTip => '無法讀取該 mrs 檔案';

  @override
  String get subscriptionInfo => '訂閱資訊';

  @override
  String get server => '伺服器';

  @override
  String get ntpInterval => '同步間隔（分鐘）';

  @override
  String get dialerProxy => '撥號代理';

  @override
  String get writeToSystem => '寫入系統';

  @override
  String get writeToSystemDesc => '寫入系統在 Android 上不生效。';

  @override
  String get sniffer => '域名嗅探';

  @override
  String get overrideDestination => '覆蓋目標地址';

  @override
  String get forceDnsMapping => '強制DNS對映';

  @override
  String get parsePureIp => '解析純IP';

  @override
  String get forceDomain => '強制嗅探域名';

  @override
  String get forceDomainDesc => '強制嗅探域名中的域名同樣會被嗅探，其餘已有域名的連線不嗅探。';

  @override
  String get skipDomain => '跳過域名';

  @override
  String get skipSrcAddress => '跳過來源地址';

  @override
  String get skipDstAddress => '跳過目標地址';

  @override
  String get sniffProtocols => '協議';

  @override
  String get ports => '埠';

  @override
  String get overrideEntries => '覆寫項';

  @override
  String get addOverrideEntry => '新增覆寫項';

  @override
  String get dnsOverrideDesc => '新增的項覆寫 URL 和檔案配置的 DNS。';

  @override
  String get settingEntries => '設定項';

  @override
  String get addSettingEntry => '新增設定項';

  @override
  String get profileSettingsDesc => '僅作用於當前配置，未新增的項使用預設值。';

  @override
  String get healthCheck => '健康檢查';

  @override
  String get discardChanges => '是否放棄更改？';

  @override
  String get quickEdit => '快速編輯';

  @override
  String get status => '狀態';

  @override
  String get statusDesc => '關閉 DNS 後將使用系統 DNS。';

  @override
  String get respectRules => '遵守規則';

  @override
  String get respectRulesDesc => '遵守規則需配置 Proxy Server Nameserver。';

  @override
  String get dnsMode => 'DNS模式';

  @override
  String get fakeipRange => 'Fake-IP範圍';

  @override
  String get fakeipFilter => 'Fake-IP過濾';

  @override
  String get useHosts => '使用Hosts';

  @override
  String get useSystemHosts => '使用系統Hosts';

  @override
  String get fallbackFilter => 'Fallback過濾';

  @override
  String get domain => '域名';

  @override
  String get listenRoutingMark => '監聽路由標記';

  @override
  String get listenRoutingMarkDesc => '監聽路由標記僅在 Linux 生效。';

  @override
  String get ipv6Timeout => 'IPv6逾時（毫秒）';

  @override
  String get cacheAlgorithm => '快取演算法';

  @override
  String get cacheMaxSize => '快取大小';

  @override
  String get fakeipRange6 => 'Fake-IP範圍（IPv6）';

  @override
  String get fakeipFilterMode => 'Fake-IP過濾模式';

  @override
  String get fakeipTtl => 'Fake-IP TTL';

  @override
  String get reset => '重設';

  @override
  String get actionView => '顯示/隱藏';

  @override
  String get actionStart => '啟動/停止';

  @override
  String get actionMode => '切換模式';

  @override
  String get actionProxy => '系統代理';

  @override
  String get actionTun => '虛擬網路卡';

  @override
  String get actionRuleMode => '規則模式';

  @override
  String get actionGlobalMode => '全域性模式';

  @override
  String get actionDirectMode => '直連模式';

  @override
  String get actionDelayTest => '測試全部延遲';

  @override
  String get actionUpdateProfiles => '更新全部配置';

  @override
  String get disclaimer => '免責宣告';

  @override
  String get disclaimerDesc =>
      '在使用 FlClash（以下簡稱“本軟體”）前，請仔細閱讀並充分理解本宣告。點選“同意”表示你已閱讀並理解以下內容；如不想繼續，可點選“退出”。';

  @override
  String get disclaimerSoftwareTitle => '軟體性質';

  @override
  String get disclaimerSoftwareContent =>
      '本軟體是基於 Clash.Meta（mihomo）核心的開源網路代理客戶端，僅提供配置管理、規則分流與流量轉發等本地工具功能。';

  @override
  String get disclaimerNoServiceStatement =>
      '本軟體自身不提供任何代理伺服器、節點、訂閱、機場或網路接入服務，也不與任何此類服務的提供者存在合作、代理或擔保關係。';

  @override
  String get disclaimerUsageTitle => '使用說明';

  @override
  String get disclaimerUsageContent =>
      '任何人基於本軟體開展的商業活動，包括付費分發、捆綁銷售或作為商業服務的組成部分，均與本軟體的開發者無關，開發者不為其提供背書、支援或擔保。\n\n你須自行遵守所在國家或地區的法律法規，因違法使用本軟體產生的後果由你自行承擔。';

  @override
  String get disclaimerResponsibilityTitle => '使用者責任';

  @override
  String get disclaimerResponsibilityContent =>
      '你應自行確認使用本軟體在你所在國家或地區是合法的，並對使用本軟體的全部行為及其後果獨立承擔法律責任。\n\n你匯入的訂閱、節點與配置由你自行選擇和判斷，其來源是否合法、內容是否安全、服務是否穩定，均由你與相關提供者自行負責。';

  @override
  String get disclaimerThirdPartyTitle => '第三方內容';

  @override
  String get disclaimerThirdPartyContent =>
      '訂閱連結、配置檔案、規則集、指令碼、外部資源及外部連結均由第三方提供，開發者無法也不會對其合法性、準確性、安全性和可用性進行審查或擔保。\n\n因使用第三方內容導致的資料洩露、財產損失、賬號封禁或其他任何損失，由你與第三方自行解決，開發者不承擔任何責任。';

  @override
  String get disclaimerWarrantyTitle => '無擔保宣告';

  @override
  String get disclaimerWarrantyContent =>
      '本軟體按“現狀”和“可用”的原則提供，不附帶任何明示或默示的擔保，包括但不限於適銷性、特定用途適用性、不侵權以及持續可用、無錯誤、無安全漏洞的擔保。\n\n開發者不保證本軟體能滿足你的需求，也不保證本軟體的執行不會中斷或不會出現錯誤。';

  @override
  String get disclaimerLiabilityTitle => '責任限制';

  @override
  String get disclaimerLiabilityContent =>
      '在適用法律允許的最大範圍內，開發者及所有貢獻者均不對因使用或無法使用本軟體而產生的任何直接、間接、偶然、特殊、懲罰性或後果性損害承擔責任，包括但不限於資料丟失、裝置損壞、網路異常、業務中斷、利潤損失或因此引起的任何法律糾紛，即使已被告知發生此類損害的可能性。';

  @override
  String get disclaimerPrivacyTitle => '資料收集與隱私';

  @override
  String get disclaimerPrivacyContent =>
      '本軟體不會收集或上傳你的訂閱地址、節點資訊、配置內容、訪問的網站、連線記錄、流量內容和日誌，這些資料僅儲存在你的裝置本地，開發者無法獲取。\n\n本軟體只會在你使用相應功能時訪問外部網路，例如更新訂閱時訪問你提供的訂閱地址、檢查更新時訪問 GitHub。\n\n本軟體在所有平臺上均未整合任何資料統計或崩潰上報服務。';

  @override
  String get disclaimerLicenseTitle => '開源協議';

  @override
  String get disclaimerLicenseContent =>
      '本軟體以 GPL-3.0 協議開源，你可以依該協議執行、研究、修改和分發本軟體；分發本軟體或其修改版本時，須同樣以 GPL-3.0 協議提供原始碼並保留原有的版權宣告。\n\n本軟體包含的第三方元件（包括 Clash.Meta 核心）分別遵循其各自的開源協議。基於本軟體修改或分發的版本所產生的任何問題，與原作者無關。';

  @override
  String get disclaimerChangesTitle => '宣告變更';

  @override
  String get disclaimerChangesContent => '本宣告可能隨版本更新而修訂，以每個版本附帶的內容為準。';

  @override
  String get disclaimerAcceptTitle => '與開源協議的關係';

  @override
  String get disclaimerAcceptContent =>
      '本宣告是對軟體性質、風險與責任的說明，不是 GPL-3.0 之外的附加條款，也不限制該協議授予你的執行、複製、修改和分發等任何權利；兩者不一致時，以 GPL-3.0 為準。';

  @override
  String get disclaimerRestateTitle => '複述宣告';

  @override
  String get disclaimerRestateTip => '為確認你已知悉，請在下方輸入框中完整複述以下宣告：';

  @override
  String get disclaimerRestateHint => '在此輸入上述宣告';

  @override
  String get disclaimerRestateMismatch => '與宣告內容不一致';

  @override
  String get disclaimerAcknowledgeTitle => '確認宣告';

  @override
  String get disclaimerAcknowledgeTip => '為確認你已知悉，請閱讀以下宣告並勾選下方選項：';

  @override
  String get disclaimerAcknowledgeLabel => '我已閱讀並理解此宣告';

  @override
  String get agree => '同意';

  @override
  String get hotkeyManagement => '快捷鍵管理';

  @override
  String get hotkeyDesc => '全域性快捷鍵在視窗隱藏時依然生效，點選操作即可錄製組合鍵。';

  @override
  String get hotkeyNotSet => '未設定';

  @override
  String get pressKeyboard => '請按下組合鍵';

  @override
  String hotkeyNeedsModifier(Object modifiers) {
    return '至少包含 $modifiers 中的一個';
  }

  @override
  String hotkeyConflictWith(Object action) {
    return '已被“$action”使用，儲存後將移到這裡';
  }

  @override
  String get hotkeyUnavailable => '未能註冊，可能已被其他應用佔用';

  @override
  String get remove => '移除';

  @override
  String get noNetwork => '無網路';

  @override
  String get exportLogs => '匯出日誌';

  @override
  String get exportSuccess => '匯出成功';

  @override
  String get iconStyle => '圖示樣式';

  @override
  String get iconStyleFilled => '色塊';

  @override
  String get iconStylePlain => '純圖示';

  @override
  String get iconStyleHidden => '隱藏';

  @override
  String get filter => '篩選';

  @override
  String get hideTimeoutProxies => '隱藏逾時代理';

  @override
  String get stackMode => '棧模式';

  @override
  String get network => '網路';

  @override
  String get bypassDomain => '排除域名';

  @override
  String get pacMode => 'PAC 模式';

  @override
  String get pacScript => 'PAC 指令碼';

  @override
  String get bypassDomainDesc => '排除域名僅在系統代理啟用時生效。';

  @override
  String get bypassLocalWindowsOnly => '僅 Windows：不帶點的內網主機名';

  @override
  String get resetTip => '確定要重設嗎？';

  @override
  String get icon => '圖示';

  @override
  String get noData => '暫無資料';

  @override
  String get fontFamily => '字型';

  @override
  String get installedFonts => '已安裝字型';

  @override
  String get toggle => '切換';

  @override
  String get system => '系統';

  @override
  String get routeAddress => '路由地址';

  @override
  String get interfaceNameMode => '出站網路卡';

  @override
  String get interfaceNameModeClear => '清空';

  @override
  String get interfaceNameModeFollow => '跟隨配置';

  @override
  String get interfaceNameModeCustom => '自定義';

  @override
  String get interfaceName => '網路卡名稱';

  @override
  String get copyEnvVar => '複製環境變數';

  @override
  String get memoryInfo => '記憶體資訊';

  @override
  String get total => '總計';

  @override
  String get releaseMemory => '釋放記憶體';

  @override
  String get memoryCoreHeapInuse => '堆記憶體使用中';

  @override
  String get memoryCoreHeapIdle => '堆記憶體空閒';

  @override
  String get memoryCoreStack => '協程棧';

  @override
  String get memoryCoreRuntime => '執行時開銷';

  @override
  String get memoryCoreNotRunning => '核心未執行';

  @override
  String get memoryAppResident => '常駐記憶體';

  @override
  String get memoryAppShared => '應用及共享';

  @override
  String get memoryEstimateDesc => '基於程式常駐記憶體估算，可能與系統顯示的數值不同。';

  @override
  String get memoryEstimateSharedDesc =>
      '核心與應用執行在同一程式，核心部分按執行時統計估算，其餘計入應用及共享記憶體。';

  @override
  String get memoryReleased => '記憶體已釋放';

  @override
  String memoryReleasedSize(Object size) {
    return '已釋放 $size';
  }

  @override
  String get releaseMemoryFailed => '釋放記憶體失敗';

  @override
  String get dialog => '對話框';

  @override
  String get cancel => '取消';

  @override
  String get fileIsUpdate => '檔案有修改，是否儲存修改';

  @override
  String get profileHasUpdate => '配置檔案已經修改，是否關閉自動更新？';

  @override
  String get hasCacheChange => '是否快取修改';

  @override
  String get copySuccess => '複製成功';

  @override
  String get copyLink => '複製連結';

  @override
  String get exportFile => '匯出檔案';

  @override
  String get cacheCorrupt => '快取已損壞，是否清空？';

  @override
  String get detectionTip => '依賴第三方api，僅供參考';

  @override
  String get listen => '監聽';

  @override
  String get undo => '撤銷';

  @override
  String get redo => '重做';

  @override
  String get lineWrap => '自動換行';

  @override
  String get none => '無';

  @override
  String get advancedConfig => '進階配置';

  @override
  String get addRule => '新增規則';

  @override
  String get content => '內容';

  @override
  String get ruleTarget => '規則目標';

  @override
  String get exitDefault => '預設';

  @override
  String get customExit => '自定義出口';

  @override
  String get inputExitName => '輸入出口名稱';

  @override
  String get scriptFailed => '指令碼執行失敗';

  @override
  String get sourceIp => '源IP';

  @override
  String get noResolve => '不解析IP';

  @override
  String get saveChanges => '是否儲存更改？';

  @override
  String get applyNow => '立即應用';

  @override
  String get applied => '已應用';

  @override
  String get cannotSave => '無法儲存';

  @override
  String get navigationBarStyle => '底欄';

  @override
  String get floating => '懸浮';

  @override
  String get docked => '固定';

  @override
  String get slide => '滑動';

  @override
  String get fade => '淡入';

  @override
  String get pureBlack => '純黑';

  @override
  String get customColor => '自定義顏色';

  @override
  String get colorStyle => '配色風格';

  @override
  String get grid => '網格';

  @override
  String get spectrum => '光譜';

  @override
  String get sliders => '滑塊';

  @override
  String get hue => '色相';

  @override
  String get saturation => '飽和度';

  @override
  String get brightness => '亮度';

  @override
  String get hex => '十六進位制';

  @override
  String get monochromeScheme => '單色';

  @override
  String get vividStyle => '鮮明';

  @override
  String get tintedStyle => '氛圍';

  @override
  String get softStyle => '柔和';

  @override
  String get developerMode => '開發者模式';

  @override
  String get developerModeEnableTip => '開發者模式已啟用。';

  @override
  String get messageTest => '訊息測試';

  @override
  String get messageTestTip => '這是一條訊息。';

  @override
  String get crashTest => '崩潰測試';

  @override
  String get crashDetected => '檢測到崩潰';

  @override
  String crashDetectedTip(Object name) {
    return '應用連續兩次未能完成啟動。為打斷崩潰迴圈，已取消選取配置 $name，並跳過本次自動配置，你可以隨時重新選取它。';
  }

  @override
  String get launchInterrupted => '啟動未完成';

  @override
  String get launchInterruptedTip => '應用上次在啟動過程中意外退出。已跳過本次自動配置，你可以手動啟動重試。';

  @override
  String get clearData => '清除資料';

  @override
  String get textScale => '文字縮放';

  @override
  String get textScalePreview => '應用內的文字將以這個大小顯示';

  @override
  String get followSystem => '跟隨系統';

  @override
  String get internet => '網際網路';

  @override
  String get systemApp => '系統應用';

  @override
  String get noNetworkApp => '無網路應用';

  @override
  String get restoreStrategy => '恢復策略';

  @override
  String get restoreStrategyOverride => '覆蓋';

  @override
  String get restoreStrategyCompatible => '相容';

  @override
  String get logsTest => '日誌測試';

  @override
  String emptyTip(Object label) {
    return '$label不能為空';
  }

  @override
  String urlTip(Object label) {
    return '$label必須為URL';
  }

  @override
  String get invalidLinkTip => '不是有效的訂閱連結或代理分享連結';

  @override
  String numberTip(Object label) {
    return '$label必須為數字';
  }

  @override
  String numberRangeTip(Object label, Object min, Object max) {
    return '$label必須在 $min 到 $max 之間';
  }

  @override
  String get interval => '間隔';

  @override
  String existsTip(Object label) {
    return '$label當前已存在';
  }

  @override
  String maxLengthTip(Object label, Object max) {
    return '$label最多$max個字元';
  }

  @override
  String get singleImport => '單條匯入';

  @override
  String get batchImport => '批次匯入';

  @override
  String get batchUrlInputTip => '每行一個URL';

  @override
  String get batchLinkInputTip => '每行一個連結';

  @override
  String batchPreviewTip(Object count, Object skipped) {
    return '將新增 $count 項，跳過 $skipped 項已存在';
  }

  @override
  String lineIssueTip(Object line, Object message) {
    return '第 $line 行：$message';
  }

  @override
  String singleValueTip(Object label) {
    return '$label只能是一項';
  }

  @override
  String deleteTip(Object label) {
    return '確定刪除當前$label嗎？';
  }

  @override
  String deleteMultipTip(Object label) {
    return '確定刪除已選取的$label嗎？';
  }

  @override
  String nullTip(Object label) {
    return '暫無$label';
  }

  @override
  String get script => '指令碼';

  @override
  String get color => '顏色';

  @override
  String get unnamed => '未命名';

  @override
  String get pleaseEnterScriptName => '請輸入指令碼名稱';

  @override
  String get mixedPort => '混合埠';

  @override
  String get socksPort => 'Socks埠';

  @override
  String get redirPort => 'Redir埠';

  @override
  String get tproxyPort => 'Tproxy埠';

  @override
  String portTip(Object label) {
    return '$label 必須在 1024 到 49151 之間';
  }

  @override
  String get portConflictTip => '請輸入不同的埠';

  @override
  String get import => '匯入';

  @override
  String get importFile => '透過檔案匯入';

  @override
  String get importUrl => '透過URL匯入';

  @override
  String get startFromScratch => '從零開始';

  @override
  String details(Object label) {
    return '$label詳情';
  }

  @override
  String get creationTime => '建立時間';

  @override
  String get process => '程式';

  @override
  String get host => '主機';

  @override
  String get destination => '目標地址';

  @override
  String get destinationGeoIP => '目標地理定位';

  @override
  String get destinationIPASN => '目標IP ASN';

  @override
  String get specialProxy => '特殊代理';

  @override
  String get specialRules => '特殊規則';

  @override
  String get remoteDestination => '遠端目標';

  @override
  String get networkType => '網路型別';

  @override
  String get proxyChains => '代理鏈';

  @override
  String get log => '日誌';

  @override
  String get connection => '連線';

  @override
  String get request => '請求';

  @override
  String get connected => '已連線';

  @override
  String get disconnected => '已斷開';

  @override
  String get connecting => '連線中…';

  @override
  String get restartCoreTip => '您確定要重啟核心嗎？';

  @override
  String get forceRestartCoreTip => '您確定要強制重啟核心嗎？';

  @override
  String get dnsHijacking => 'DNS劫持';

  @override
  String get coreStatus => '核心狀態';

  @override
  String get appendSystemDns => '追加系統DNS';

  @override
  String get editRule => '編輯規則';

  @override
  String get addedRules => '附加規則';

  @override
  String get addedRulesAfterScript => '在指令碼之後插入，排在配置規則前面';

  @override
  String get controlGlobalAddedRules => '控制全域性附加規則';

  @override
  String get quickActions => '快捷操作';

  @override
  String get rulePresetBlockQuic => '遮蔽 QUIC';

  @override
  String get rulePresetBlockStun => '遮蔽 STUN';

  @override
  String get rulePresetBlockDot => '遮蔽 DNS over TLS';

  @override
  String get rulePresetBlockLoopback => '防止代理迴環';

  @override
  String get rulePresetSystemServicesDirect => 'Apple 與 Microsoft 直連';

  @override
  String get rulePresetBittorrentDirect => 'BT 下載直連';

  @override
  String get rulePresetLanDirect => '區域網直連';

  @override
  String get extendScript => '擴充套件指令碼';

  @override
  String get goToConfigureScript => '前往配置指令碼';

  @override
  String get goToConfigureAddedRules => '前往配置附加規則';

  @override
  String get editGlobalRules => '編輯全域性規則';

  @override
  String get confirmForceCrashCore => '確定要強制崩潰核心？';

  @override
  String get confirmClearAllData => '確定要清除所有資料？';

  @override
  String get loading => '載入中…';

  @override
  String yearsAgo(num count) {
    return '$count 年前';
  }

  @override
  String monthsAgo(num count) {
    return '$count 個月前';
  }

  @override
  String daysAgo(num count) {
    return '$count 天前';
  }

  @override
  String hoursAgo(num count) {
    return '$count 小時前';
  }

  @override
  String minutesAgo(num count) {
    return '$count 分鐘前';
  }

  @override
  String get justNow => '剛剛';

  @override
  String yearsAgoShort(num count) {
    return '$count 年前';
  }

  @override
  String monthsAgoShort(num count) {
    return '$count 個月前';
  }

  @override
  String daysAgoShort(num count) {
    return '$count 天前';
  }

  @override
  String hoursAgoShort(num count) {
    return '$count 小時前';
  }

  @override
  String minutesAgoShort(num count) {
    return '$count 分鐘前';
  }

  @override
  String get noLongerRemind => '不再提示';

  @override
  String get turnOn => '開啟';

  @override
  String get turnOff => '關閉';

  @override
  String get vpnConfigChangeDetected => 'VPN 相關配置已改動，點選重啟';

  @override
  String get restart => '重啟';

  @override
  String get speedStatistics => '網速統計';

  @override
  String get resetPageChangesTip => '當前頁面存在更改，確定重設嗎？';

  @override
  String get customProfile => '自定義';

  @override
  String get customResources => '自定義';

  @override
  String get unknownNetworkError => '未知網路錯誤';

  @override
  String get backupFromNewerVersion => '該備份來自更高版本的應用，請先更新應用再恢復';

  @override
  String get networkTimeoutError => '請求逾時，請檢查網路或代理後重試';

  @override
  String get networkHostLookupError => '無法解析伺服器地址，請確認連結正確且 DNS 可用';

  @override
  String get monochromeIcon => '單色圖示';

  @override
  String get networkConnectionError => '無法連線到伺服器，請檢查網路連線或代理設定';

  @override
  String get networkTlsError => '安全連線失敗，伺服器證書可能無效，或連線被攔截';

  @override
  String get networkCancelledError => '請求已取消';

  @override
  String networkAccessDeniedError(Object code) {
    return '伺服器拒絕訪問（HTTP $code），連結可能已過期或憑據有誤';
  }

  @override
  String networkNotFoundError(Object code) {
    return '該地址下沒有內容（HTTP $code），請確認連結是否正確';
  }

  @override
  String get networkRateLimitedError => '請求過於頻繁（HTTP 429），請稍後再試';

  @override
  String networkServerError(Object code) {
    return '伺服器出現問題（HTTP $code），請稍後再試';
  }

  @override
  String networkBadResponseError(Object code) {
    return '伺服器拒絕了請求（HTTP $code）';
  }

  @override
  String networkRequestFailed(Object detail) {
    return '網路請求失敗：$detail';
  }

  @override
  String get invalidBackupFile => '無效備份檔案';

  @override
  String get pruneCache => '修剪快取';

  @override
  String get backupAndRestore => '備份與恢復';

  @override
  String get restore => '恢復';

  @override
  String get restoreSuccess => '恢復成功';

  @override
  String get restoreOnlyConfig => '僅恢復配置檔案';

  @override
  String get restoreAllData => '恢復所有資料';

  @override
  String get addProfile => '新增配置';

  @override
  String get delayTest => '延遲測試';

  @override
  String get proxyGroupEmpty => '策略組為空';

  @override
  String get confirmExitWindow => '確定要退出當前視窗嗎？';

  @override
  String get optional => '可選';

  @override
  String get maxFailedTimes => '最大失敗次數';

  @override
  String get testInterval => '測試間隔';

  @override
  String get excludeFilter => '排除篩選';

  @override
  String get expectedStatus => '預期狀態';

  @override
  String get strategy => '策略';

  @override
  String get tolerance => '容差';

  @override
  String get inputProxyGroupName => '輸入策略組名稱';

  @override
  String get helperCorruptTip => 'Helper 服務不可用，無法啟用 TUN 模式，請重新安裝 FlClash。';

  @override
  String get tunAuthorizationFailed => '虛擬網路卡授權失敗，已關閉。';

  @override
  String get sudoPasswordTitle => '輸入 sudo 密碼';

  @override
  String coreBlockedByPolicyTip(Object code) {
    return 'Windows 拒絕執行 FlClashCore.exe（錯誤 $code）。智慧應用控制、AppLocker 等應用控制策略會攔截未簽名程式，請在該策略中放行 FlClash 或關閉策略後重試。';
  }

  @override
  String get coreBlockedBySmartAppControlTip =>
      'Windows 智慧應用控制攔截了未簽名的 FlClashCore.exe。請開啟 Windows 安全中心 → 應用和瀏覽器控制 → 智慧應用控制設定，選擇「關閉」後重新啟動 FlClash。智慧應用控制關閉後無法再開啟，除非重灌 Windows。';

  @override
  String get hideFromList => '從清單中隱藏';

  @override
  String get testWhenUsed => '使用時測試';

  @override
  String get disableUDP => '停用UDP';

  @override
  String get confirmDeleteProxyGroup => '確定要刪除當前策略組嗎？';

  @override
  String get ruleEmpty => '規則為空';

  @override
  String get inputRuleContent => '輸入規則內容';

  @override
  String get ruleSet => '規則集';

  @override
  String get selectRuleSet => '請選擇規則集';

  @override
  String get splitStrategy => '分流策略';

  @override
  String get selectSplitStrategy => '請選擇分流策略';

  @override
  String get noResolveHostname => '不解析主機名';

  @override
  String get matchSourceIp => '匹配來源IP';

  @override
  String get basicInfo => '基礎資訊';

  @override
  String get additionalParameters => '附加引數';

  @override
  String get proxyType => '代理型別';

  @override
  String get basicStrategy => '基礎策略';

  @override
  String get editProxy => '編輯代理';

  @override
  String get addNodes => '新增節點';

  @override
  String get addProxyGroup => '新增策略組';

  @override
  String get editProxyGroup => '編輯策略組';

  @override
  String get iconUrl => '圖示連結';

  @override
  String get iconRecords => '圖示記錄';

  @override
  String get custom => '自定義';

  @override
  String get ruleActionDomainDesc => '匹配完整域名';

  @override
  String get ruleActionDomainSuffixDesc => '匹配域名字尾';

  @override
  String get ruleActionDomainKeywordDesc => '匹配域名關鍵字';

  @override
  String get ruleActionDomainRegexDesc => '使用域名正規表示式匹配';

  @override
  String get ruleActionDomainWildcardDesc => '萬用字元匹配，僅支援*和?萬用字元';

  @override
  String get ruleActionGeositeDesc => '匹配 Geosite 內的域名';

  @override
  String get ruleActionIpCidrDesc => '匹配 IP 地址範圍';

  @override
  String get ruleActionIpCidr6Desc => '匹配 IP 地址範圍，IP-CIDR6 只是一個別名';

  @override
  String get ruleActionIpSuffixDesc => '匹配 IP 字尾範圍';

  @override
  String get ruleActionIpAsnDesc => '匹配 IP 所屬 ASN';

  @override
  String get ruleActionGeoipDesc => '匹配 IP 所屬國家程式碼';

  @override
  String get ruleActionSrcGeoipDesc => '匹配來源 IP 所屬國家程式碼';

  @override
  String get ruleActionSrcIpAsnDesc => '匹配來源 IP 所屬 ASN';

  @override
  String get ruleActionSrcIpCidrDesc => '匹配來源 IP 地址範圍';

  @override
  String get ruleActionSrcIpSuffixDesc => '匹配來源 IP 字尾範圍';

  @override
  String get ruleActionDstPortDesc => '匹配請求目標埠範圍';

  @override
  String get ruleActionSrcPortDesc => '匹配請求來源埠範圍';

  @override
  String get ruleActionInPortDesc => '匹配入站埠';

  @override
  String get ruleActionInTypeDesc => '匹配入站型別';

  @override
  String get ruleActionInUserDesc => '匹配入站使用者名稱，支援使用 / 分隔多個使用者名稱';

  @override
  String get ruleActionInNameDesc => '匹配入站名稱';

  @override
  String get ruleActionRematchNameDesc => '匹配重匹配名稱，多個名稱用/分隔';

  @override
  String get ruleActionProcessPathDesc => '使用完整程式路徑匹配';

  @override
  String get ruleActionProcessPathRegexDesc => '使用程式路徑正規表示式匹配';

  @override
  String get ruleActionProcessPathWildcardDesc => '使用程式路徑萬用字元匹配，僅支援*和?萬用字元';

  @override
  String get ruleActionProcessNameDesc => '使用程式匹配，在Android平臺可以匹配包名';

  @override
  String get ruleActionProcessNameRegexDesc => '使用程式名稱正規表示式匹配，在Android平臺可以匹配包名';

  @override
  String get ruleActionProcessNameWildcardDesc => '使用程式名稱萬用字元匹配，僅支援*和?萬用字元';

  @override
  String get ruleActionUidDesc => '匹配 Linux USER ID';

  @override
  String get ruleActionNetworkDesc => '匹配TCP或者UDP';

  @override
  String get ruleActionDscpDesc => '匹配DSCP標記（僅限 tproxy udp 入站）';

  @override
  String get ruleActionRuleSetDesc => '引用規則集合，需配置rule-providers';

  @override
  String get ruleActionAndDesc => '邏輯規則 AND';

  @override
  String get ruleActionOrDesc => '邏輯規則 OR';

  @override
  String get ruleActionNotDesc => '邏輯規則 NOT';

  @override
  String get ruleActionSubRuleDesc => '匹配至子規則，需要注意括號的使用';

  @override
  String get ruleActionMatchDesc => '匹配所有請求，無需條件';

  @override
  String get contentNotEmpty => '內容不能為空';

  @override
  String get splitStrategyNotEmpty => '分流策略不能為空';

  @override
  String get timeout => '逾時';

  @override
  String get delayFailed => '失敗';

  @override
  String invalidSubRule(Object subRule) {
    return '$subRule 是一個無效的SUB_RULE';
  }

  @override
  String invalidPolicy(Object target) {
    return '$target 是一個無效的策略';
  }

  @override
  String invalidProxyProvider(Object providerName) {
    return '$providerName 是一個無效的代理集';
  }

  @override
  String invalidRuleSet(Object ruleSet) {
    return '$ruleSet 不是有效的規則集';
  }

  @override
  String get invalidNetworkContent => '僅支援 tcp 或 udp';

  @override
  String get invalidRangeContent => '請輸入數字或範圍，如 80 或 8000-9000，多個用 / 分隔';

  @override
  String get invalidDscpContent => 'DSCP 標記不能超過 63';

  @override
  String get invalidCidrContent => '請輸入 CIDR 格式的 IP 段，如 192.168.0.0/16';

  @override
  String get invalidPortRangeContent => '請輸入埠或範圍，如 443 或 8000-9000';

  @override
  String get invalidHostContent => '請輸入域名或 IP 地址';

  @override
  String get invalidListenContent => '請輸入地址和埠，如 0.0.0.0:1053';

  @override
  String invalidProxy(Object proxyName) {
    return '$proxyName 是一個無效的代理';
  }

  @override
  String get locationPermissionRequired => '需要位置許可權';

  @override
  String locationPermissionGuide(Object appName) {
    return '1. 開啟 系統設定 > 隱私與安全性\n2. 選擇 定位服務\n3. 在右側清單中找到並勾選 $appName\n\n完成設定後，返回應用即可正常使用。感謝您的配合。';
  }

  @override
  String get prerequisites => '前置條件';

  @override
  String get ignoreBatteryOptimization => '忽略電池最佳化';

  @override
  String get locationPermission => '位置許可權';

  @override
  String get locationPermissionDesc =>
      '根據系統要求，獲取Wi-Fi名稱需要您授予位置許可權。Android 上請選擇“始終允許”，否則應用在後臺時無法獲取 Wi-Fi 名稱。';

  @override
  String get excludeSsids => '排除SSIDs';

  @override
  String get excludeSsidsDesc => '連線到被排除 SSID 的 Wi-Fi 時，將會自動切換應用執行狀態。';

  @override
  String get ssidsEmpty => 'SSIDs為空';

  @override
  String get onDemand => '按需執行';

  @override
  String get locationPermissionDeniedMessage =>
      '位置許可權已被拒絕，無法獲取當前 Wi-Fi 名稱。請前往系統設定手動開啟位置許可權。';

  @override
  String get addSsid => '新增SSID';

  @override
  String get editSsid => '編輯SSID';

  @override
  String get authorized => '已授權';

  @override
  String get tapToAuthorize => '點選授權';

  @override
  String get suspended => '掛起中…';

  @override
  String get resourceUpdateInterval => '自動更新間隔';

  @override
  String get resourceUpdateIntervalTip => '自動更新間隔必須大於0';

  @override
  String get hours => '小時';

  @override
  String get minutes => '分鐘';

  @override
  String get geoResources => 'Geo';

  @override
  String geoSkipped(Object name) {
    return '$name 已是最新版本';
  }

  @override
  String geoUpdated(Object name) {
    return '$name 已更新';
  }

  @override
  String secondsCount(num count) {
    return '$count 秒';
  }

  @override
  String proxiesCount(num count, Object label) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$label 個代理',
    );
    return '$_temp0';
  }

  @override
  String rulesCount(num count, Object label) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$label 條規則',
    );
    return '$_temp0';
  }

  @override
  String proxyGroupsCount(num count, Object label) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$label 個策略組',
    );
    return '$_temp0';
  }

  @override
  String get changelogBreaking => '重大變更';

  @override
  String get changelogFeatures => '新功能';

  @override
  String get changelogFixes => '問題修復';

  @override
  String get changelogPerformance => '效能最佳化';

  @override
  String get changelogReverts => '已回滾';

  @override
  String get close => '關閉';

  @override
  String get back => '返回';

  @override
  String get minimize => '最小化';

  @override
  String get maximize => '最大化';

  @override
  String get unmaximize => '向下還原';

  @override
  String get pinWindow => '視窗置頂';

  @override
  String get unpinWindow => '取消置頂';

  @override
  String get exitFullScreen => '退出全屏';

  @override
  String get torch => '手電筒';

  @override
  String get pickFromAlbum => '從相簿選擇';

  @override
  String get scrollToSelected => '滾動到已選';

  @override
  String get showMore => '展開';

  @override
  String get showLess => '收起';

  @override
  String get previousMatch => '上一個匹配';

  @override
  String get nextMatch => '下一個匹配';

  @override
  String get clearSearch => '清除搜尋';

  @override
  String get noSearchResults => '沒有匹配的結果';

  @override
  String get noActiveConnections => '暫無活動連線';

  @override
  String get noFailedConnections => '暫無失敗的連線';

  @override
  String get noFailedDnsQueries => '暫無失敗的DNS查詢';

  @override
  String get noCachedDnsQueries => '暫無命中快取的DNS查詢';

  @override
  String get noFailedHttpRequests => '暫無失敗的 HTTP 請求';

  @override
  String get noRewrittenHttpRequests => '暫無改寫過的 HTTP 請求';

  @override
  String get showPassword => '顯示密碼';

  @override
  String get hidePassword => '隱藏密碼';

  @override
  String get authorize => '授權';

  @override
  String get installedAppsPermissionRequired => '需要讀取應用清單許可權';

  @override
  String get installedAppsPermissionDesc =>
      '當前系統在授權前不會提供已安裝的應用清單，授權後即可配置分應用代理。';

  @override
  String get installedAppsPermissionDeniedMessage =>
      '讀取應用清單許可權已被拒絕，無法獲取已安裝的應用。請前往系統設定手動開啟。';

  @override
  String get outboundIp => '出站 IP';

  @override
  String get ipAddress => 'IP 地址';

  @override
  String get ipQualityLevel => '等級';

  @override
  String get ipQualityGood => '優';

  @override
  String get ipQualityNormal => '普通';

  @override
  String get ipQualityRisky => '風險';

  @override
  String get ipType => '型別';

  @override
  String get ipTypeResidential => '住宅';

  @override
  String get ipTypeMobile => '行動網路';

  @override
  String get ipTypeBusiness => '商業';

  @override
  String get ipTypeHosting => '機房';

  @override
  String get ipFlags => '命中標記';

  @override
  String get ipFlagProxy => '代理';

  @override
  String get ipFlagVpn => 'VPN';

  @override
  String get ipFlagTor => 'Tor';

  @override
  String get ipFlagAbuser => '濫用記錄';

  @override
  String get ipOrganization => '組織';

  @override
  String get ipAsn => 'ASN';

  @override
  String get ipQualitySource => '採用來源';

  @override
  String get ipQualitySources => '各來源';

  @override
  String get ipQualityFailed => '型別查詢失敗';

  @override
  String get ipQualityRetry => '重新查詢';

  @override
  String get ipSourceNoType => '無法判定型別';

  @override
  String get ipSourceRateLimited => '限流';

  @override
  String get ipSourceIpMismatch => '出站 IP 不一致';

  @override
  String get hideIp => '隱藏 IP';

  @override
  String get editorUnavailable => '編輯器不可用';

  @override
  String get replace => '替換';

  @override
  String get replaceAll => '全部替換';

  @override
  String get cameraPermissionRequired => '需要相機許可權';

  @override
  String get cameraPermissionDesc => '請在系統設定中允許訪問相機以掃描二維碼，或從相簿選擇二維碼圖片。';

  @override
  String get cameraUnavailable => '相機不可用';

  @override
  String get retry => '重試';

  @override
  String get invalidProfileQrcode => '該二維碼不包含配置檔案連結';

  @override
  String get dnsQueries => 'DNS 查詢';

  @override
  String get recordType => '記錄型別';

  @override
  String get answers => '應答';

  @override
  String get responseCode => '響應碼';

  @override
  String get error => '錯誤';

  @override
  String get initiator => '發起方';

  @override
  String get cache => '快取';

  @override
  String get yes => '是';

  @override
  String get no => '否';

  @override
  String get nonTextProviderFile => '該外部資源不是文字檔案';

  @override
  String get addCustomProxy => '新增代理';

  @override
  String get definitionNotMap => '配置必須是包含 name 和 type 的 YAML 對映';

  @override
  String get ruleTextInvalid => '規則必須以受支援的型別開頭，例如 DOMAIN,example.com,DIRECT';

  @override
  String get ruleListInvalid =>
      '規則必須是 YAML 清單，每項一條規則，例如 - DOMAIN,example.com,DIRECT';

  @override
  String get shareLinksInvalid => '無法從連結中讀取代理';

  @override
  String shareLinkUnreadable(Object link) {
    return '無法從 $link 中讀取代理';
  }

  @override
  String proxiesProfileLabel(Object name, Object count) {
    return '$name 等 $count 個代理';
  }

  @override
  String get singleShareLinkOnly => '這裡只能填寫一條連結，多條請在清單的快速編輯中填寫';

  @override
  String get username => '使用者名稱';

  @override
  String get emptyFallback => '空組兜底';

  @override
  String get defaultSelected => '預設已選取';

  @override
  String get hashByInUser => '按入站使用者雜湊';

  @override
  String get appProxiesEmpty => '暫無本地代理';

  @override
  String get nodes => '節點';

  @override
  String get localProxies => '本地代理';

  @override
  String get customIssueEmptyName => '名稱為空';

  @override
  String customIssueReservedName(Object name) {
    return '$name 是內建策略名，不能在此使用';
  }

  @override
  String customIssueDuplicateName(Object name) {
    return '名稱 $name 已被其他代理或策略組使用';
  }

  @override
  String customIssueCoreRejected(Object message) {
    return '核心無法解析該代理：$message';
  }

  @override
  String customIssueMissingProxies(Object names) {
    return '以下代理或策略不存在：$names';
  }

  @override
  String customIssueMissingProviders(Object names) {
    return '以下代理集不存在：$names';
  }

  @override
  String get customIssueNoProxySource => '未選擇任何代理或代理集，核心會拒絕該策略組';

  @override
  String customIssueGroupLoop(Object path) {
    return '策略組之間存在迴圈引用：$path';
  }

  @override
  String customIssueInvalidEmptyFallback(Object name) {
    return '空組兜底只能是代理，$name 不存在或是策略組';
  }

  @override
  String customIssueInvalidFilter(Object name, Object message) {
    return '$name不是有效的正則：$message';
  }

  @override
  String customIssueMissingDialer(Object name) {
    return '撥號代理 $name 不存在';
  }

  @override
  String customIssueDialerLoop(Object proxy, Object target) {
    return '$proxy 經 $target 撥號，而 $target 又會回到 $proxy，形成環路';
  }

  @override
  String dialerProxyLoopStopped(Object name) {
    return '經 $name 撥號會繞回使用它的代理，連線已中止';
  }

  @override
  String customIssuesSummary(Object count) {
    return '$count 項存在問題，應用配置可能失敗';
  }

  @override
  String providerInUse(Object label, Object profiles) {
    return '$label 仍被 $profiles 使用，刪除後這些配置會異常。確定刪除嗎？';
  }

  @override
  String proxyGroupInUse(Object label) {
    return '$label 仍被當前配置的規則、策略組、撥號代理、DNS 或 NTP 引用，刪除後這些引用會失效。確定刪除嗎？';
  }

  @override
  String proxiesRemovedTip(Object removed) {
    return '以下代理將被刪除：$removed。改了名字的行按新代理處理，自定義配置中對被刪除代理的引用會標為缺失。確定應用嗎？';
  }

  @override
  String proxiesReplacedTip(Object removed, Object added) {
    return '以下代理將被刪除：$removed。以下代理將新增：$added。改了名字的行按新代理處理，自定義配置中對被刪除代理的引用會標為缺失。確定應用嗎？';
  }

  @override
  String get fontSize => '大小';

  @override
  String get large => '大';

  @override
  String get extraLarge => '超大';

  @override
  String get switchProfile => '切換配置';

  @override
  String get lastUpdated => '上次更新';

  @override
  String get filters => '篩選';

  @override
  String get label => '標籤';

  @override
  String get regex => '正則';

  @override
  String get matchCase => '區分大小寫';

  @override
  String get iconSets => '圖示集';

  @override
  String get invalidIconSet => '不是有效的圖示集';

  @override
  String get recommendedIcons => '推薦';

  @override
  String get localImage => '本地圖片';

  @override
  String get iconSetsEmptyTip => '暫無圖示集，可在「自定義配置資源 → 圖示集」中新增';

  @override
  String get outbound => '出站';

  @override
  String get strictRoute => '嚴格路由';

  @override
  String get congestionController => 'TCP 擁塞控制';

  @override
  String get congestionControllerDesc => 'TCP 擁塞控制僅在 mips 棧生效。';

  @override
  String get routeExcludeAddress => '排除路由地址';

  @override
  String get keepAliveIdle => 'TCP 保持活動空閒時間';

  @override
  String get disableKeepAlive => '停用 TCP 保持活動';

  @override
  String get routingMark => '路由標記';

  @override
  String get strictRouteDesc => '關閉 IPv6 時，嚴格路由會阻斷本機的 IPv6 連線。';

  @override
  String get initFailed => '啟動失敗';

  @override
  String get initFailedTip =>
      'FlClash 啟動時出錯，無法繼續執行。可以複製錯誤詳情用於反饋；如果問題反覆出現，清除資料後通常可以重新啟動。';

  @override
  String get errorDetails => '錯誤詳情';

  @override
  String get stackTrace => '堆疊資訊';

  @override
  String get clearDataAndExitTip => '將刪除所有配置、設定和本地資料，隨後關閉應用。重新開啟即可從頭開始。';

  @override
  String clearDataFailed(Object detail) {
    return '清除資料失敗：$detail';
  }

  @override
  String get bypassPrivateRoute => '繞過私有路由地址';

  @override
  String get disableIcmpForwarding => '停用ICMP轉發';

  @override
  String get disableIcmpForwardingDesc => '停用 ICMP 轉發後，ping 不再顯示真實延遲。';

  @override
  String get excludeInterface => '排除網路卡';

  @override
  String get includeInterface => '包含網路卡';

  @override
  String get includeInterfaceDesc => '設定後排除網路卡不再生效。';

  @override
  String get includeUid => '包含使用者 ID';

  @override
  String get excludeUid => '排除使用者 ID';

  @override
  String get excludeSrcPort => '排除源埠';

  @override
  String get excludeDstPort => '排除目標埠';

  @override
  String get udpTimeout => 'UDP 逾時';

  @override
  String get udpTimeoutDesc => 'UDP 逾時以秒為單位，僅在 gvisor、system 和 mixed 棧生效。';

  @override
  String get dnsHijackDesc => '未新增時劫持所有發往 53 埠的 DNS 請求（any:53）。';

  @override
  String get tunOverrideDesc => '新增的項覆寫所有配置的設定，自定義配置自己的項優先。';

  @override
  String get generalOverrideDesc => '新增的項覆寫所有配置的對應設定。';

  @override
  String get profileTunSettingsDesc => '僅作用於當前配置，優先於網路設定中的覆寫項。';

  @override
  String settingsCount(num count) {
    return '$count 項設定';
  }

  @override
  String sectionsInEffect(Object count) {
    return '$count 項生效';
  }

  @override
  String itemsCount(num count) {
    return '$count 項';
  }

  @override
  String get additionalPrefix => '名稱字首';

  @override
  String get additionalSuffix => '名稱字尾';

  @override
  String get skipCertVerify => '跳過證書驗證';

  @override
  String get ipVersion => 'IP 版本';

  @override
  String get addFilters => '新增篩選';

  @override
  String failedItem(Object label, Object message) {
    return '$label：$message';
  }

  @override
  String failedCount(Object count) {
    return '$count 項失敗，點選檢視';
  }

  @override
  String get importConfigInvalid => '此檔案不是可匯入的配置';

  @override
  String get importConfigReplaceTip => '匯入會替換此配置現有的策略組、規則和設定';

  @override
  String get networkName => '網路名稱';

  @override
  String get networkSecret => '網路密碼';

  @override
  String get peers => '初始節點';

  @override
  String get virtualIpv4 => '虛擬 IPv4';

  @override
  String get hostname => '主機名';

  @override
  String get exitNodes => '出口節點';

  @override
  String get cipher => '加密方式';

  @override
  String get protocol => '協議';

  @override
  String get protocolParam => '協議引數';

  @override
  String get obfs => '混淆';

  @override
  String get obfsParam => '混淆引數';

  @override
  String get obfsPassword => '混淆密碼';

  @override
  String get obfsMode => '混淆模式';

  @override
  String get obfsHost => '混淆主機';

  @override
  String get plugin => '外掛';

  @override
  String get pluginMode => '外掛模式';

  @override
  String get pluginHost => '外掛主機';

  @override
  String get pluginPath => '外掛路徑';

  @override
  String get pluginUsername => '外掛使用者名稱';

  @override
  String get pluginPassword => '外掛密碼';

  @override
  String get pluginCipher => '外掛加密方式';

  @override
  String get privateKey => '私鑰';

  @override
  String get publicKey => '公鑰';

  @override
  String get privateKeyPassphrase => '私鑰密碼';

  @override
  String get preSharedKey => '預共享金鑰';

  @override
  String get secretKey => '金鑰';

  @override
  String get transport => '傳輸協議';

  @override
  String get uploadBandwidth => '上行頻寬';

  @override
  String get downloadBandwidth => '下行頻寬';

  @override
  String get protocolVersion => '協議版本';

  @override
  String get portHopping => '埠跳躍';

  @override
  String get hopInterval => '跳躍間隔';

  @override
  String get congestionControl => '擁塞控制';

  @override
  String get udpRelayMode => 'UDP 中繼模式';

  @override
  String get allowedIps => '允許的 IP';

  @override
  String get remoteDnsResolve => '遠端 DNS 解析';

  @override
  String get clientFingerprint => '客戶端指紋';

  @override
  String get requestHeaders => '請求頭';

  @override
  String transportHeaders(Object transport) {
    return '$transport 請求頭';
  }

  @override
  String get required => '必填';

  @override
  String get ageSecretKey => 'age 私鑰';

  @override
  String get ageEncryptedProfile => '配置已加密';

  @override
  String get ageSecretKeyRequiredTip => '該配置已用 age 加密，需要 age 私鑰才能解密';

  @override
  String get currentOutboundDesc => '含啟動鍵，不可移除';

  @override
  String get running => '執行中';

  @override
  String get root => 'Root';

  @override
  String get notRunning => '未執行';

  @override
  String trafficPeak(Object value) {
    return '峰值 $value';
  }

  @override
  String trafficTotal(Object value) {
    return '累計 $value';
  }

  @override
  String get ipQualityShort => '品質';

  @override
  String get ipTypeUnknown => '型別未知';

  @override
  String get tapIconToRetry => '點選圖示重試';

  @override
  String get networkTakeover => '網路接管';

  @override
  String portValue(Object port) {
    return '埠 $port';
  }

  @override
  String serviceAbnormalCount(num count) {
    return '$count 項異常';
  }

  @override
  String get serviceAllAvailable => '全部可用';

  @override
  String get serviceShownOnDashboard => '顯示在儀表盤';

  @override
  String groupTimeoutCount(Object count) {
    return '$count 逾時';
  }

  @override
  String get groupCountUnit => '個';

  @override
  String groupCount(num count) {
    return '$count 個';
  }

  @override
  String get proxyGroupsAfterStart => '啟動後在這裡顯示策略組';

  @override
  String get usedShort => '已用';

  @override
  String profileUpdatedAt(Object time) {
    return '更新於 $time';
  }

  @override
  String profileExpiresIn(Object date, num days) {
    return '$date 到期，剩餘 $days 天';
  }

  @override
  String profileDaysLeft(num days) {
    return '剩餘 $days 天';
  }

  @override
  String get target => '目標';

  @override
  String get outboundExit => '出口';

  @override
  String get duration => '時長';

  @override
  String get traffic => '流量';

  @override
  String get totalDownload => '下載總量';

  @override
  String get totalUpload => '上傳總量';

  @override
  String get initiatorShort => '發起';

  @override
  String get result => '結果';

  @override
  String get elapsed => '耗時';

  @override
  String get connectionStats => '連線統計';

  @override
  String get connectionStatsDesc => '實時連線、最近請求、DNS查詢';

  @override
  String get memoryInfoDesc => '應用與核心佔用的記憶體';

  @override
  String get editDashboard => '編輯儀表盤';

  @override
  String get done => '完成';

  @override
  String get dashboardAddableSection => '可新增';

  @override
  String customImportDroppedSubRules(num count, Object label) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '自定義配置不支援子規則，已丟棄 $label 條 SUB-RULE 規則',
    );
    return '$_temp0';
  }

  @override
  String get autoInclude => '自動包含';

  @override
  String get allReferencedProxies => '全部被引用的代理';

  @override
  String get allReferencedProxyProviders => '全部被引用的代理集';

  @override
  String get clearDnsCache => '清除DNS快取';

  @override
  String get dnsCacheCleared => 'DNS快取已清除';

  @override
  String get clearDnsCacheFailed => '清除DNS快取失敗';

  @override
  String get select => '選取';

  @override
  String get preferred => '首選';

  @override
  String get addToLocalProxies => '新增到本地代理';

  @override
  String addedToLocalProxies(Object name) {
    return '已將 $name 新增到本地代理';
  }

  @override
  String alreadyInLocalProxies(Object name) {
    return '本地代理中已有 $name';
  }

  @override
  String get mitm => 'MITM';

  @override
  String get httpsDecryption => 'HTTPS 解密';

  @override
  String get httpCapture => '抓包';

  @override
  String get httpCaptureNoHosts => '在“主機名”中新增主機後才會記錄。';

  @override
  String get httpCaptureLimit => '最多記錄條數';

  @override
  String get httpCaptureMemoryOnly => '僅儲存在記憶體中';

  @override
  String get httpRequests => 'HTTP 請求';

  @override
  String httpRequestCount(int count) {
    return '$count 個 HTTP 請求';
  }

  @override
  String latestHttpRequest(String request) {
    return '最近一次 $request';
  }

  @override
  String get httpRequestsMissing => '抓包開啟前發出或已被清除的請求不在清單中。';

  @override
  String get noHttpRequests => '還沒有請求';

  @override
  String get noHttpRequestsHint => '這條連線已經解密，上面的 HTTP 請求會出現在這裡';

  @override
  String get httpRequestCleared => '這條請求的記錄已清除';

  @override
  String get httpCaptureOff => '抓包未開啟';

  @override
  String get inProgress => '進行中';

  @override
  String get method => '方法';

  @override
  String get originalUrl => '原 URL';

  @override
  String get httpTiming => '耗時';

  @override
  String get httpWaiting => '等待響應';

  @override
  String get httpReceiving => '接收';

  @override
  String get requestBody => '請求體';

  @override
  String get response => '響應';

  @override
  String get responseBody => '響應體';

  @override
  String get responseHeaders => '響應頭';

  @override
  String get matchedRules => '命中的規則';

  @override
  String get overview => '概覽';

  @override
  String get viewAll => '檢視全部';

  @override
  String get copyAsBase64 => '複製為 Base64';

  @override
  String get copyAsCurl => '複製為 cURL';

  @override
  String get closeConnection => '關閉連線';

  @override
  String get copyHost => '複製主機';

  @override
  String get copyDestination => '複製目標地址';

  @override
  String get copyRequest => '複製請求';

  @override
  String get copyResponse => '複製響應';

  @override
  String get copyResponseBody => '複製響應體';

  @override
  String get httpBodyProtobufGuess => '按 Protobuf 解析，沒有 .proto：只有欄位編號，型別是推測的。';

  @override
  String get exportHar => '匯出 HAR';

  @override
  String get mitmAddRejectRule => '新增拒絕規則';

  @override
  String get mitmAddMapLocalRule => '新增本地對映規則';

  @override
  String get httpExportPrivateTitle => '包含隱私資訊';

  @override
  String get httpExportPrivate => '請求裡可能有 Cookie、令牌、密碼和表單內容，分享前請確認內容和物件。';

  @override
  String get mitmRuleCopiedForStash => '這個模組是 Stash 覆寫，規則已複製，請手動新增。';

  @override
  String get binaryData => '二進位制資料';

  @override
  String get httpBodyNotKept => '記憶體緊張時未記錄這段內容。';

  @override
  String get httpBodyTruncated => '只記錄了這段內容的開頭部分。';

  @override
  String httpBodyUndecoded(Object encoding) {
    return '無法解碼 $encoding，顯示的是傳輸時的原始資料。';
  }

  @override
  String get mitmEnableTip =>
      '開啟後，FlClash 能讀取發往被解密主機的全部內容，包括 Cookie 和密碼。請只為需要改寫的主機開啟。';

  @override
  String get generateCertificate => '生成證書';

  @override
  String get regenerateCertificate => '重新生成證書';

  @override
  String get regenerateCertificateTip =>
      '新證書會替換當前證書，FlClash 會盡量把當前證書從本機信任的根證書中移除。信任當前證書的其他裝置都需要安裝新證書。';

  @override
  String get exportCertificate => '匯出證書';

  @override
  String get installCertificate => '安裝到系統';

  @override
  String get installCertificateSuccess => '證書已安裝';

  @override
  String validUntil(Object date) {
    return '有效期至 $date';
  }

  @override
  String get mitmCertificateExportTip => '匯出後在要解密的裝置上信任此證書。';

  @override
  String get mitmTrustReady => '已信任';

  @override
  String get mitmTrustUntrusted => '未完全信任';

  @override
  String get mitmTrustNotInstalled => '未安裝';

  @override
  String get mitmTrustChecking => '正在檢查…';

  @override
  String get mitmCertificateAndroidReadyTip => '只有信任使用者證書的應用（多為瀏覽器）會被解密。';

  @override
  String get mitmAndroidRootDesc => '未 root 時只解密信任使用者證書的應用。';

  @override
  String get mitmCertificateLinuxTip => 'Flatpak 版瀏覽器需要手動匯入匯出的證書。';

  @override
  String mitmCertutilMissing(Object command) {
    return 'Chrome 和 Firefox 使用自己的證書庫，需要 certutil：$command';
  }

  @override
  String mitmMissingStores(Object stores) {
    return '尚未加入：$stores';
  }

  @override
  String get httpRequestsReadFailed => '無法讀取請求';

  @override
  String get requestBodyReadFailed => '無法讀取請求體';

  @override
  String get responseBodyReadFailed => '無法讀取響應體';

  @override
  String mitmGrpcOverLimit(Object size) {
    return '解壓後超過 $size MB，顯示壓縮資料';
  }

  @override
  String mitmUntrustedStores(Object stores) {
    return '已安裝但未信任：$stores';
  }

  @override
  String get mitmSystemStoreFailed => '無法把證書加入系統信任的根證書';

  @override
  String get mitmRootUntilReboot =>
      '未找到可保留證書的 Magisk、KernelSU 或 APatch，重啟手機後需要重新安裝。';

  @override
  String get mitmRootPendingReboot => '證書將在重啟手機後生效。';

  @override
  String get mitmInstallSystemCaTip =>
      '檢測到 root，證書將以 Magisk、KernelSU 或 APatch 模組“FlClash MITM CA”加入系統信任的根證書。之後本機所有應用都會信任它，持有其私鑰的人可以解密本機的 HTTPS 流量。如需撤銷，可重新生成證書，或在 root 管理器中移除該模組並重啟。若拒絕 root 授權，將改為安裝使用者證書。';

  @override
  String get mitmInstallUserCaTip =>
      '未檢測到 root，證書只能安裝為使用者證書。只有信任使用者證書的應用（多為瀏覽器）會被解密，其他應用訪問列出的主機會失敗，請不要列出它們的主機。Android 11 起需在系統設定中手動完成安裝。';

  @override
  String mitmCertificateSavedTip(Object fileName) {
    return '已將 $fileName 儲存到“下載”。請在系統設定的“安全 › 加密與憑據 › 安裝證書 › CA 證書”中安裝。';
  }

  @override
  String get openSettings => '開啟設定';

  @override
  String mitmRemoveOldCertificateTip(Object name) {
    return '請在系統設定的“安全 › 加密與憑據 › 信任的憑據 › 使用者”中移除舊證書 $name，再安裝新證書。';
  }

  @override
  String mitmOldCertificateLeftTip(Object name) {
    return '無法移除舊證書 $name，請自行從信任的根證書中移除。';
  }

  @override
  String mitmOldSystemCertificateLeftTip(Object name) {
    return '舊證書 $name 仍在系統信任的證書中。請在 root 管理器中允許 FlClash 使用 root 後重新生成，或在其中移除“FlClash MITM CA”模組並重啟。';
  }

  @override
  String get removeCertificate => '移除證書';

  @override
  String get removeCertificateSuccess => '已移除證書';

  @override
  String get mitmSystemStoreRemoveFailed => '無法把證書從系統信任的根證書中移除';

  @override
  String get mitmRemoveInSettings => '在系統設定中移除';

  @override
  String mitmRemoveUserCertificateTip(Object name) {
    return 'Android 不允許應用移除使用者證書。請在“安全 › 加密與憑據 › 信任的憑據 › 使用者”中移除 $name。';
  }

  @override
  String get mitmCannotRemove => '無法移除';

  @override
  String get mitmRemoveSystemCertificateTip =>
      '證書由 root 模組“FlClash MITM CA”加入系統。請在 root 管理器中允許 FlClash 使用 root 後再試，或在其中移除該模組並重啟手機。';

  @override
  String get mitmDecryptHost => '解密此主機';

  @override
  String mitmDecryptHostTip(Object host) {
    return '要把 $host 加入主機名清單嗎？之後 FlClash 能讀取發往它的內容，包括 Cookie 和密碼。';
  }

  @override
  String get mitmClientRefusedCertificate => '客戶端拒絕了證書。請安裝證書；如果應用固定了證書，請排除此主機。';

  @override
  String get mitmExcludeHost => '排除解密';

  @override
  String mitmExcludeHostTip(Object host) {
    return '要把 -$host 加到主機名清單頂部嗎？之後不再解密該主機。';
  }

  @override
  String get urlRewrite => 'URL 重寫';

  @override
  String get headerRewrite => 'Header 重寫';

  @override
  String get bodyRewrite => 'Body 重寫';

  @override
  String get mapLocal => '本地對映';

  @override
  String get requestBodyMock => '請求體替換';

  @override
  String get clientSourceAddress => '客戶端地址';

  @override
  String get skipVerifyHostname => '不校驗證書的主機';

  @override
  String get mitmModules => '模組';

  @override
  String get mitmModule => '模組';

  @override
  String get mitmModuleInvalid =>
      '這不是 Surge 模組、Loon 外掛、Quantumult X 片段或 Stash 覆寫';

  @override
  String get arguments => '引數';

  @override
  String get mitmRoutingRules => '分流規則';

  @override
  String get mitmIgnoredLines => '忽略的行';

  @override
  String get mitmModuleRulesDesc => '先於配置自身的規則匹配。';

  @override
  String get mitmRequestRulesDesc =>
      'URL-REGEX 和 USER-AGENT 規則改作 URL 重寫，HTTPS 只對主機名中的主機生效。';

  @override
  String mitmModuleSystemTip(Object system) {
    return '為 $system 編寫，部分行可能不適用於本裝置。';
  }

  @override
  String mitmModuleRequirementTip(Object requirement) {
    return '模組要求 $requirement，本裝置不滿足，可能無法按預期工作。';
  }

  @override
  String mitmExitModules(Object modules) {
    return '來自模組：$modules';
  }

  @override
  String get mitmModuleRiskTitle => '啟用此模組？';

  @override
  String get mitmNetworkRisk => '啟用時會覆蓋下列網路設定。';

  @override
  String mitmSkipVerifyRisk(Object hosts) {
    return '開啟後，將不再校驗下列主機的伺服器證書，冒充這些伺服器的連線不會被發現：$hosts';
  }

  @override
  String mitmClientSourceRisk(Object addresses) {
    return '它只為這些客戶端解密：$addresses。開啟 TUN 時，本機應用經 TUN 地址連入 FlClash，可能因此不再解密。';
  }

  @override
  String get mitmClientSourceTunTip => '開啟 TUN 時，需包含 TUN 地址才能解密本機應用。';

  @override
  String get mitmNetworkChanges => '網路設定';

  @override
  String mitmChangeReplace(Object values) {
    return '替換為 $values';
  }

  @override
  String mitmChangeInsert(Object values) {
    return '在前面新增 $values';
  }

  @override
  String mitmChangeAppend(Object values) {
    return '新增 $values';
  }

  @override
  String get mitmChangeOverridesYours => '會蓋過你的設定';

  @override
  String mitmChangeReplacedBy(Object module) {
    return '已被模組 $module 覆蓋';
  }

  @override
  String mitmSkipSection(Object section) {
    return '不支援 [$section] 段';
  }

  @override
  String get mitmSkipSetting => '不支援此設定';

  @override
  String get mitmSkipScriptType => '不支援此類指令碼';

  @override
  String get mitmSkipRule => '不支援此規則型別';

  @override
  String get mitmSkipHttpRulePolicy =>
      'URL-REGEX 和 USER-AGENT 規則只能用 REJECT 類策略';

  @override
  String get mitmSkipFinalRule => '模組的規則排在最前面，兜底規則會蓋住後面的所有規則';

  @override
  String get mitmSkipDeviceRule => '這類規則依賴 FlClash 讀不到的裝置或網路資訊';

  @override
  String get mitmSkipRequirement => '這一行的使用條件在本裝置上不滿足';

  @override
  String get mitmSkipManagedCa => 'CA 證書由 FlClash 管理，模組不能更改';

  @override
  String get mitmSkipProxies => '模組不能修改節點和策略組';

  @override
  String get mitmSkipAppOnly => '這是原 App 獨有的功能，FlClash 沒有對應項';

  @override
  String get mitmSkipReflect => 'FlClash 不能把資料包原路彈回';

  @override
  String get mitmSkipConditional => '不支援條件重寫';

  @override
  String get mitmSkipSkipVerifyAll => '不會對全部主機關閉證書校驗';

  @override
  String get mitmSkipRelativeData => '此行引用的檔案不是附件，請改用 URL 或新增為附件';

  @override
  String get mitmSkipNotDownloaded => '其檔案尚未下載';

  @override
  String get mitmSkipUnreadable => '無法識別此行';

  @override
  String get mitmAddLocalFile => '新增本地檔案';

  @override
  String get mitmNewModule => '新建模組';

  @override
  String get mitmAttachments => '附件';

  @override
  String get mitmAttachmentsDesc => '行內按檔名引用附件，如 script-path=a.js。';

  @override
  String mitmFileTooLarge(Object size) {
    return '檔案大於 $size MB';
  }

  @override
  String get mitmSkipDisabled => '已被引數關閉';

  @override
  String get mitmSkipEvent => '不支援此事件';

  @override
  String get mitmRunScript => '立即執行';

  @override
  String get mitmScriptCron => '定時';

  @override
  String get mitmScriptEvent => '事件';

  @override
  String get mitmScriptGeneric => '通用';

  @override
  String get mitmExcluded => '排除';

  @override
  String get mitmScriptNoOutput => '指令碼已執行完畢，沒有輸出';

  @override
  String get mitmScriptRiskTitle => '執行此模組的指令碼？';

  @override
  String get mitmModulesTurnedOff => '模組已關閉';

  @override
  String mitmModuleTurnedOffDesc(Object name) {
    return '$name 的更新帶來了你未同意過的指令碼或網路改動';
  }

  @override
  String mitmModulesTurnedOffDesc(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個模組的更新帶來了你未同意過的指令碼或網路改動',
    );
    return '$_temp0';
  }

  @override
  String get mitmScriptRisk =>
      '它的指令碼能讀取並修改所匹配主機的流量，包括 Cookie 和令牌，還能自行傳送請求。只在信任其來源時開啟。開啟後，它之後的更新會直接生效。';

  @override
  String get mitmModuleUnreadableRisk => '無法讀取模組檔案，不清楚它會改動什麼。只在信任其來源時開啟。';

  @override
  String get skipServerCertVerify => '跳過伺服器證書驗證';

  @override
  String get blockQuic => '阻止 QUIC';

  @override
  String get http2 => 'HTTP/2';

  @override
  String get decryptUntrusted => '本機未信任時也解密';

  @override
  String invalidOfCount(Object invalid, Object total) {
    return '$total 條中 $invalid 條無效';
  }

  @override
  String get batchLineInputTip => '每行一項';

  @override
  String get downloadingUpdate => '正在下載更新';

  @override
  String get updateFailed => '更新失敗';

  @override
  String get updateDownloadTest => '更新下載測試';

  @override
  String get liveStatusTest => '實時狀態卡片測試';

  @override
  String get updateDownloadStarted => '已開始下載更新，可在首頁檢視進度';

  @override
  String get updateReady => '更新已就緒';

  @override
  String get updateReadyTip => '更新已下載，點選安裝';

  @override
  String get stopUpdateDownloadTip => '要停止下載更新嗎？';

  @override
  String get forceRestartCoreAsk => '強制重啟核心？';

  @override
  String get forceRestartCoreAskDesc => '進行中的連線會斷開';

  @override
  String get stopUpdateDownloadDesc => '已下載的部分會被刪除';

  @override
  String get stopDownload => '停止';

  @override
  String get updateInstallFailed => '無法安裝更新，可以前往釋出頁手動下載。';

  @override
  String get updateNotVerified => '下載的更新未透過校驗。';

  @override
  String get updateRestartTip => 'FlClash 將關閉以安裝更新，完成後自動重新開啟。';

  @override
  String get updateDownloadFailed => '無法下載更新。';

  @override
  String get updateFileMissing => '未找到更新檔案，請在釋出頁手動下載。';

  @override
  String get defaultNameserverDesc => '用於解析其他 DNS 伺服器的域名，只能填寫 IP 地址。';

  @override
  String get nameserverDesc =>
      '預設使用的 DNS 伺服器，如 223.5.5.5、tls://1.1.1.1、https://dns.google/dns-query。';

  @override
  String get fallbackDesc => 'Nameserver 的結果被 Fallback 過濾判定為汙染時，改用這些伺服器的結果。';

  @override
  String get proxyServerNameserverDesc => '僅用於解析代理伺服器的域名。';

  @override
  String get proxyServerNameserverPolicyDesc =>
      '匹配的代理伺服器域名改用此處指定的 DNS 伺服器，優先於 Proxy Server Nameserver。';

  @override
  String get directNameserverDesc => '用於解析直連連線的域名。';

  @override
  String get nameserverPolicyDesc =>
      '匹配的域名改用此處指定的 DNS 伺服器，優先於 Nameserver 和 Fallback。';

  @override
  String get fakeipFilterDesc =>
      '這些域名不使用 Fake-IP，返回真實 IP；過濾模式為 whitelist 時則只有它們使用 Fake-IP。';

  @override
  String get fallbackFilterGeositeDesc => '屬於這些 GeoSite 分類的域名直接使用 Fallback 解析。';

  @override
  String get fallbackFilterIpcidrDesc =>
      'Nameserver 返回這些網段內的 IP 時，改用 Fallback 的結果。';

  @override
  String get fallbackFilterDomainDesc => '這些域名直接使用 Fallback 解析。';

  @override
  String get liveStatus => '實時狀態';

  @override
  String get coreStopped => '核心已停止';

  @override
  String get coreStoppedDesc => '應用與核心的連線已斷開';

  @override
  String coreStoppedWithReason(Object reason) {
    return '應用與核心的連線已斷開：$reason';
  }

  @override
  String mixedPortReset(Object value, Object port) {
    return '混合埠不能是 $value，已恢復為 $port';
  }

  @override
  String get restartCore => '重啟核心';

  @override
  String get installUpdate => '安裝更新';

  @override
  String liveStatusPosition(Object index, Object count) {
    return '第 $index 項，共 $count 項';
  }

  @override
  String get coreStarting => '正在啟動核心';

  @override
  String get coreStartingDesc => '正在連線核心';

  @override
  String get coreRunning => '核心執行中';

  @override
  String get coreRunningDesc => '應用已連線到核心';

  @override
  String get forceRestartCore => '強制重啟';

  @override
  String get vpnPermissionNotGranted =>
      '未獲得 VPN 許可權，VPN 沒有啟動。其他應用設為始終開啟的 VPN 時也會如此。';

  @override
  String get vpnServiceStartFailed => 'VPN 服務無法啟動。';

  @override
  String get requestPath => '路徑';

  @override
  String get statusCode => '狀態碼';

  @override
  String get contentKind => '型別';

  @override
  String get httpRewritten => '已改寫';

  @override
  String get httpAnswerReject => '拒絕';

  @override
  String get httpAnswerRedirect => '重定向';

  @override
  String get httpAnswerScript => '指令碼響應';

  @override
  String get httpBodyText => '文字';

  @override
  String get httpBodyImage => '圖片';

  @override
  String get regexReplace => '正則替換';

  @override
  String get owningConnection => '所屬連線';

  @override
  String get selectHttpRequest => '選擇一個請求';

  @override
  String get selectHttpRequestHint => '這裡會顯示它的請求、響應和耗時';

  @override
  String httpConditionShows(String count) {
    return '將篩出 $count 個請求';
  }

  @override
  String httpConditionValuesIn(String field) {
    return '當前請求裡的$field';
  }

  @override
  String get httpConditionTip => '同一欄位的條件滿足其一即可，不同欄位的都要滿足。';

  @override
  String get shadowRemarkRequired => '備註（名稱）不可為空';

  @override
  String get shadowAddressRequired => '位址不可為空';

  @override
  String get shadowPortRange => '連接埠必須是 1–65535';

  @override
  String get shadowUuidRequired => 'UUID 不可為空';

  @override
  String get shadowPasswordRequired => '密碼不可為空';

  @override
  String get shadowNodeNameExists => '已有同名節點';

  @override
  String shadowSaveFailed(String error) {
    return '儲存失敗：$error';
  }

  @override
  String shadowDeleteNodeConfirm(String name) {
    return '刪除節點「$name」？';
  }

  @override
  String shadowDeleteFailed(String error) {
    return '刪除失敗：$error';
  }

  @override
  String get shadowParseLinkFailed => '無法解析這條連結';

  @override
  String get shadowShareLinkUnavailable => '這個節點無法生成分享連結';

  @override
  String get shadowDialerProxy => '代理通過';

  @override
  String get shadowSubscription => '訂閱';

  @override
  String get shadowNode => '節點';

  @override
  String get shadowAddNode => '新增節點';

  @override
  String get shadowEditServer => '編輯伺服器';

  @override
  String get shadowSave => '儲存';

  @override
  String get shadowSubscriptionNodeReadonly => '訂閱節點由訂閱提供，欄位唯讀；僅可設定「代理通過」。';

  @override
  String get shadowPasteLink => '貼上連結';

  @override
  String get shadowParseLink => '解析連結';

  @override
  String get shadowType => '類型';

  @override
  String get shadowAlgorithm => '演算法';

  @override
  String get shadowPlugin => '外掛程式';

  @override
  String get shadowPluginOptions => '外掛程式選項';

  @override
  String get shadowTcpFastOpen => 'TCP 快速開啟';

  @override
  String get shadowUdpForward => 'UDP 轉發';

  @override
  String get shadowRemark => '備註';

  @override
  String get shadowOptional => '選填';

  @override
  String get shadowBelongsToSubscription => '所屬訂閱';

  @override
  String get shadowShareServer => '分享伺服器';

  @override
  String get shadowCopyUrl => '複製網址';

  @override
  String get shadowGroups => '分組';

  @override
  String get shadowNoGroupsYet => '還沒有分組。點 + 新增，或從下方匯入 app.conf。';

  @override
  String shadowMemberCount(int count) {
    return '成員 $count';
  }

  @override
  String shadowFilterHits(int count) {
    return '篩選命中 $count';
  }

  @override
  String get shadowNotActive => '未生效';

  @override
  String get shadowRules => '規則';

  @override
  String get shadowNoRulesYet => '還沒有規則。目前只有預設：GEOIP,CN 直連，其餘走總開關。';

  @override
  String get shadowMasterSwitch => '總開關';

  @override
  String get shadowMoveUp => '上移';

  @override
  String get shadowMoveDown => '下移';

  @override
  String get shadowTools => '工具';

  @override
  String get shadowTestRule => '測試規則';

  @override
  String get shadowImportAppConf => '匯入 app.conf';

  @override
  String get shadowViewGeneratedConfig => '查看生成配置';

  @override
  String get shadowCopyGeneratedConfig => '複製生成配置';

  @override
  String get shadowExportGeneratedConfig => '匯出生成配置';

  @override
  String get shadowRestoreDefaultConfig => '還原預設配置';

  @override
  String get shadowRestoreConfirmClear => '清除所有自訂分組與規則？訂閱、節點與鏈式設定不受影響。';

  @override
  String get shadowRestoreConfirmUndo => '此操作無法復原，確定還原預設？';

  @override
  String get shadowRestoredDefault => '已還原預設配置';

  @override
  String get shadowGroupNameRequired => '分組名稱不可為空';

  @override
  String shadowReservedName(String name) {
    return '「$name」是保留名稱';
  }

  @override
  String get shadowGroupNameExists => '已有同名分組';

  @override
  String get shadowInvalidFilterRegex => '篩選正規表示式無效';

  @override
  String shadowDeleteGroupConfirm(String name) {
    return '刪除分組「$name」？指向它的規則會改指總開關。';
  }

  @override
  String get shadowAddGroup => '新增分組';

  @override
  String get shadowEditGroup => '編輯分組';

  @override
  String get shadowName => '名稱';

  @override
  String get shadowGroupNameHint => '如 日本AI';

  @override
  String get shadowGroupType => '類型';

  @override
  String get shadowTestUrl => '測速網址';

  @override
  String get shadowTestIntervalSeconds => '測速間隔（秒）';

  @override
  String get shadowNameFilter => '名稱篩選';

  @override
  String get shadowFilterHint => '正規表示式，如 JP|日本';

  @override
  String get shadowMembersBySelection => '成員由下方勾選決定；填名稱篩選後，命中的節點也會加入。';

  @override
  String shadowFilterHitsNodes(int count) {
    return '篩選命中 $count 個節點（另加下方勾選的成員）。';
  }

  @override
  String get shadowInvalidFilterRegexNote => '篩選正規表示式無效。';

  @override
  String get shadowGroupMembers => '分組成員';

  @override
  String get shadowLocalServers => '本地伺服器';

  @override
  String get shadowCurrentSelection => '目前選擇';

  @override
  String get shadowRuleValueRequired => '規則值不可為空';

  @override
  String get shadowIpCidrPrefix => 'IP-CIDR 需要帶 / 前綴長度';

  @override
  String get shadowDeleteRuleConfirm => '刪除這條規則？';

  @override
  String get shadowAddRule => '新增規則';

  @override
  String get shadowEditRule => '編輯規則';

  @override
  String get shadowValue => '值';

  @override
  String get shadowValueHint => '如 example.com';

  @override
  String get shadowTarget => '目標';

  @override
  String shadowImportedSummary(int groups, int rules) {
    return '已匯入 $groups 個分組、$rules 條規則';
  }

  @override
  String get shadowImportAppConfDesc =>
      '貼上 Shadowrocket 的 app.conf 內容，或從檔案選擇。只匯入 [Proxy Group] 與 [Rule]；節點由現有訂閱提供，分組成員按節點名對應。';

  @override
  String get shadowChooseFromFile => '從檔案選擇';

  @override
  String get shadowParse => '解析';

  @override
  String shadowParseResult(int groups, int rules) {
    return '解析結果：$groups 個分組、$rules 條規則';
  }

  @override
  String shadowGroupPreviewLine(
    String name,
    String type,
    int count,
    String filterPart,
  ) {
    return '分組 $name（$type，成員 $count$filterPart）';
  }

  @override
  String shadowGroupPreviewFilter(String filter) {
    return '，篩選 $filter';
  }

  @override
  String get shadowOverwriteImport => '覆蓋匯入';

  @override
  String get shadowMergeImport => '合併匯入';

  @override
  String get shadowGeneratedConfig => '生成配置';

  @override
  String shadowReadFailed(String error) {
    return '讀取失敗：$error';
  }

  @override
  String get shadowNoLocalNodes => '暫無本地節點';

  @override
  String shadowNodeCount(int count) {
    return '$count 個節點';
  }

  @override
  String get shadowTapPlusToAddNode => '點右上角 + 新增節點';

  @override
  String get shadowNoNodesTapInfo => '暫無節點，點 i 更新或檢查訂閱';

  @override
  String shadowTrafficUsed(String used, String total) {
    return '已用 $used / $total';
  }

  @override
  String shadowExpiresOn(String date) {
    return '到期 $date';
  }

  @override
  String shadowUpdatedAt(String time) {
    return '更新於 $time';
  }

  @override
  String shadowDirectFailedTip(String name) {
    return '「$name」直連失敗。此節點未設代理通過，若它需要經前置節點撥號，請在節點頁設定代理通過。';
  }

  @override
  String get shadowGoSettings => '設定';

  @override
  String get shadowNodeListLoadFailed => '節點清單讀取失敗，請稍後再試。';

  @override
  String get shadowNoNodesYet => '還沒有節點';

  @override
  String get shadowNoNodesDesc => '新增一個本地節點，或經 Subscribe 型別新增訂閱。';

  @override
  String get shadowAddSubscription => '新增訂閱';

  @override
  String get shadowModeConfig => '配置';

  @override
  String get shadowModeDirect => '直連';

  @override
  String get shadowModeGlobal => '全域';

  @override
  String get shadowGlobalRouting => '全域路由';

  @override
  String get shadowExpandSectionFirst => '先展開分段再測速';

  @override
  String get shadowConnectivityTest => '連通性測試';

  @override
  String get shadowTimeout => '逾時';

  @override
  String get shadowSortByDelay => '按延遲排序';

  @override
  String get shadowCancelSortByDelay => '取消按延遲排序';

  @override
  String shadowNodeDialerInactive(String name) {
    return '$name · 代理通過未生效';
  }

  @override
  String get shadowOnDemand => '按需求連線';

  @override
  String get shadowAlwaysOn => '始終開啟';

  @override
  String get shadowAlwaysOnDesc =>
      '由系統控制：在系統 VPN 設定中為本應用開啟「始終開啟的 VPN」後，開機自動連線，VPN 斷線時系統會阻斷流量直至恢復。';

  @override
  String get shadowSystemVpnSettings => '系統 VPN 設定';

  @override
  String get shadowOnDemandDesc =>
      '連上清單中的 Wi-Fi 時自動暫停代理（例如家中網路），離開後自動恢復。讀取 Wi-Fi 名稱需要定位權限。';

  @override
  String get shadowWifiPauseList => 'Wi-Fi 暫停清單';

  @override
  String get shadowNotSet => '未設定';

  @override
  String shadowNetworkCount(int count) {
    return '$count 個網路';
  }

  @override
  String shadowNetworkCountSuspended(int count) {
    return '$count 個網路（暫停中）';
  }

  @override
  String get shadowPlatformDifferences => '平台差異';

  @override
  String get shadowOnDemandPlatformDesc =>
      'Shadowrocket 的按需求規則（按域名或應用自動連線/斷開）依賴 iOS 的 NEOnDemandRule；Android 第三方 VPN 沒有等價機制，「睡眠時斷開」「顯示斷開資訊」亦無對應開關。最接近的組合是上面的系統始終開啟加 Wi-Fi 暫停。';

  @override
  String get shadowPortNumberRange => '連接埠須為 1–65535 的數字';

  @override
  String shadowTestFailed(String error) {
    return '測試失敗：$error';
  }

  @override
  String get shadowRuleTestDesc =>
      '輸入域名或 IP，按生成配置的規則順序判定命中哪一條、出口是哪個節點。IP 類規則會先解析域名再判定；程序、規則集等本頁無法判定的規則會列明。';

  @override
  String get shadowDomainOrIpHint => '域名或 IP，例如 example.com';

  @override
  String get shadowTargetPortOptional => '目標連接埠（選填）';

  @override
  String get shadowTesting => '測試中…';

  @override
  String get shadowTest => '測試';

  @override
  String get shadowNoRuleMatched => '沒有規則命中';

  @override
  String get shadowMatchedRule => '命中規則';

  @override
  String shadowViaUdpSubRule(String rule) {
    return '經 UDP 子規則 $rule';
  }

  @override
  String shadowTargetValue(String target) {
    return '目標：$target';
  }

  @override
  String shadowExitValue(String exit) {
    return '出口：$exit';
  }

  @override
  String shadowResolvedResult(String ips) {
    return '解析結果：$ips';
  }

  @override
  String get shadowGeoNotReady => 'Geo 資料檔未就緒，GEOSITE/GEOIP 規則未能判定';

  @override
  String get shadowUnjudgedRules => '以下規則在本頁未能判定，核心實際連線時可能先命中其中一條：';

  @override
  String get shadowDelayTest => '延遲測試';

  @override
  String get shadowTestMethod => '測試方法';

  @override
  String get shadowUnifiedDelay => '統一延遲';

  @override
  String get shadowTestUrlLabel => '測試網址';

  @override
  String get shadowDelayMethodDesc =>
      '核心以 HTTP 請求經代理計時；Shadowrocket 的 CONNECT 測試方法在 mihomo 沒有對應實現，故不提供切換。統一延遲開啟時，測試會扣除握手時間，數值較接近實際體驗。';

  @override
  String get shadowInvalidTestUrl => '請輸入有效的 http:// 或 https:// 網址';

  @override
  String get shadowTcpConcurrentDial => 'TCP 並行撥號';

  @override
  String get shadowTcpConcurrentDesc =>
      '開啟時，核心會同時嘗試節點解析出的多個地址，取最快接通的一個，減少單一地址不通時的等待。TCP 保活間隔在「隧道」頁調整。';

  @override
  String get shadowUdpForwardDesc =>
      '開啟時 UDP 按配置規則轉發；關閉時全部 UDP 直連。DNS 查詢仍由核心解析，不受此開關影響。';

  @override
  String get shadowEnableForwarding => '開啟轉發';

  @override
  String get shadowBlockStunDesc =>
      '阻止 STUN 請求（UDP/TCP 3478、5349 連接埠與 stun 域名），防止 WebRTC 洩漏真實 IP。';

  @override
  String get shadowDisableStun => '停用 STUN';

  @override
  String get shadowAllowedPortsDesc =>
      '留空允許全部連接埠；填 0 不允許任何連接埠轉發；多個連接埠以逗號分隔，可用範圍如 1000-2000。未允許的 UDP 直連，允許的按配置規則走。轉發關閉時此項不生效。';

  @override
  String get shadowUdpTimeoutDesc =>
      'UDP 工作階段逾時（秒），對應核心 TUN 的 udp-timeout。Shadowrocket 預設 30 秒；未設定時沿用核心預設，修改後即時生效。';

  @override
  String get shadowUdpNodeSupportDesc =>
      'UDP 轉發需要節點本身支援 UDP（見節點編輯頁的「UDP 轉發」開關）；不支援 UDP 的節點會令 UDP 連線失敗，TCP 不受影響。';

  @override
  String get shadowAllowedPorts => '允許連接埠';

  @override
  String get shadowAll => '全部';

  @override
  String get shadowPortsFormatError =>
      '格式不正確：用逗號分隔連接埠或範圍，如 53,443,1000-2000；0 表示全不允許。';

  @override
  String get shadowPortsHint => '留空 = 全部允許';

  @override
  String get shadowTimeoutLabel => '逾時';

  @override
  String shadowSecondsValue(int value) {
    return '$value 秒';
  }

  @override
  String get shadowCoreDefault => '核心預設';

  @override
  String get shadowTimeoutRangeError => '請輸入 1–86400 之間的秒數。';

  @override
  String get shadowSecondsUnit => '秒';

  @override
  String get shadowOff => '關閉';

  @override
  String shadowEveryHours(int count) {
    return '每 $count 小時';
  }

  @override
  String get shadowUrlRequired => 'URL 不可為空';

  @override
  String get shadowUrlInvalid => 'URL 格式不正確';

  @override
  String get shadowMaxMustPositive => '最大值必須是正整數';

  @override
  String get shadowSubscriptionFallbackName => '訂閱';

  @override
  String shadowSubscriptionAddedUpdateFailed(String error) {
    return '訂閱已新增，但首次更新失敗：$error';
  }

  @override
  String get shadowSubscriptionUpdated => '訂閱已更新';

  @override
  String shadowUpdateFailed(String error) {
    return '更新失敗：$error';
  }

  @override
  String shadowDeleteSubscriptionConfirm(String name) {
    return '刪除訂閱「$name」？其節點會一併移除。';
  }

  @override
  String get shadowTriDefault => '預設';

  @override
  String get shadowTriOn => '開啟';

  @override
  String get shadowAutoUpdate => '自動更新';

  @override
  String get shadowMaxNodes => '最大值';

  @override
  String get shadowMaxNodesHint => '最大值說明';

  @override
  String get shadowMaxNodesDesc =>
      '限制此訂閱最多保留的節點數，超出部分按訂閱順序捨棄。留空表示不限制。經 provider 提供的節點不受此限。';

  @override
  String get shadowUserAgent => '使用者代理';

  @override
  String get shadowPassword => '密碼';

  @override
  String get shadowFilter => '篩選';

  @override
  String get shadowFilterHintKeywords => '關鍵字或正規表示式';

  @override
  String get shadowSubscriptionOptionsDesc =>
      'UDP 轉發、允許不安全與 TCP 快速開啟會覆寫此訂閱每個節點的對應參數；「預設」保留訂閱原值。篩選以關鍵字（空格分隔）或正規表示式比對節點名，只保留命中的節點。';

  @override
  String get shadowAllowInsecure => '允許不安全';

  @override
  String get shadowNodeCountLabel => '節點數';

  @override
  String get shadowTraffic => '流量';

  @override
  String get shadowExpiry => '到期';

  @override
  String get shadowLastUpdated => '上次更新';

  @override
  String get shadowUpdateNow => '立即更新';

  @override
  String get shadowDeleteSubscription => '刪除訂閱';

  @override
  String get shadowNeverUpdated => '未更新';

  @override
  String get shadowAdvanced => '進階';

  @override
  String get shadowTunnel => '隧道';

  @override
  String shadowWarnGroupLineUnparsable(String line) {
    return '分組行無法解析：$line';
  }

  @override
  String shadowWarnGroupDuplicate(String name) {
    return '分組「$name」重複，只保留第一個';
  }

  @override
  String shadowWarnGroupTypeUnsupported(String name, String type) {
    return '分組「$name」類型「$type」不受支援，已跳過';
  }

  @override
  String shadowWarnLoadBalanceConverted(String name) {
    return '分組「$name」的 load-balance 已轉為故障轉移';
  }

  @override
  String shadowWarnRuleLineUnparsable(String line) {
    return '規則行無法解析：$line';
  }

  @override
  String shadowWarnRuleTypeUnsupported(String type) {
    return '規則類型「$type」不受支援，已跳過';
  }

  @override
  String shadowWarnRuleTargetRemapped(String name) {
    return '規則目標「$name」不是已匯入分組，已改指總開關';
  }

  @override
  String shadowWarnGroupFilterInvalid(String name) {
    return '分組「$name」的篩選正規表示式無效，已忽略';
  }

  @override
  String shadowWarnGroupNoMembers(String name) {
    return '分組「$name」沒有成員，未生成';
  }

  @override
  String shadowWarnGroupBuiltinName(String name) {
    return '分組「$name」與內建出站同名，未生成';
  }

  @override
  String shadowWarnDialerTargetMissing(String name) {
    return '節點「$name」的代理通過目標不存在，已忽略';
  }

  @override
  String shadowWarnDialerLoop(String name) {
    return '節點「$name」的代理通過形成回環，已忽略';
  }

  @override
  String shadowWarnDialerPendingSync(String name) {
    return '節點「$name」的代理通過待節點清單同步後生效';
  }

  @override
  String get shadowWarnSubscriptionFilterConflict =>
      '訂閱篩選與 provider 自帶多重 filter 衝突，已保留 provider 的';

  @override
  String shadowWarnGroupCycle(String name, String other) {
    return '分組「$name」與「$other」互相引用，已斷開一邊';
  }

  @override
  String shadowWarnRuleTargetMissing(String type, String ruleValue) {
    return '規則「$type,$ruleValue」的目標不存在，已跳過';
  }

  @override
  String shadowWarnRuleValueMissing(String type) {
    return '規則「$type」缺少值，已跳過';
  }

  @override
  String shadowWarnUdpPortsInvalid(String ports) {
    return 'UDP 允許連接埠「$ports」格式不正確，已忽略';
  }

  @override
  String get shadowGroupSelect => '手動選擇';

  @override
  String get shadowGroupUrlTest => '自動測速';

  @override
  String get shadowGroupFallback => '故障轉移';

  @override
  String get shadowNodeGone => '節點已不存在，請重新整理後再試';

  @override
  String get shadowSetupFallback => '已回退至上一份可用配置';
}
