import 'dart:io';
import 'dart:typed_data';

/// Minimal readers for the Core's `GeoSite.dat` / `GeoIP.dat`
/// (protobuf `GeoSiteList` / `GeoIPList`), enough for the rule
/// tester to answer GEOSITE and GEOIP rules the way the Core does.

class GeoDomainEntry {
  const GeoDomainEntry(this.type, this.value, this.attributes);

  /// 0 plain (substring), 1 regex, 2 domain (suffix), 3 full.
  final int type;
  final String value;
  final Set<String> attributes;

  bool matches(String domain) {
    return switch (type) {
      3 => domain == value,
      2 => domain == value || domain.endsWith('.$value'),
      0 => domain.contains(value),
      1 => _regexMatches(value, domain),
      _ => false,
    };
  }

  static bool _regexMatches(String pattern, String domain) {
    try {
      return RegExp(pattern).hasMatch(domain);
    } on FormatException {
      return false;
    }
  }
}

class GeoCidr {
  const GeoCidr(this.bytes, this.prefix);

  final Uint8List bytes;
  final int prefix;

  bool contains(Uint8List ip) {
    if (ip.length != bytes.length) {
      return false;
    }
    var remaining = prefix;
    for (var i = 0; i < bytes.length && remaining > 0; i++) {
      final bits = remaining >= 8 ? 8 : remaining;
      final mask = (0xFF << (8 - bits)) & 0xFF;
      if ((ip[i] & mask) != (bytes[i] & mask)) {
        return false;
      }
      remaining -= bits;
    }
    return true;
  }
}

class GeoData {
  const GeoData({
    this.sites = const {},
    this.ips = const {},
    this.reverseIps = const {},
  });

  final Map<String, List<GeoDomainEntry>> sites;
  final Map<String, List<GeoCidr>> ips;

  /// Countries whose GeoIP entry carries `reverse_match`.
  final Set<String> reverseIps;

  bool get isEmpty => sites.isEmpty && ips.isEmpty;

  /// GEOSITE payload semantics: a leading `!` negates, `@attr`
  /// parts filter to entries carrying every named attribute.
  /// Returns null when the category was not loaded.
  bool? geositeMatch(String payload, String domain) {
    var text = payload.trim().toLowerCase();
    var negate = false;
    if (text.startsWith('!')) {
      negate = true;
      text = text.substring(1);
    }
    final parts = text.split('@');
    final entries = sites[parts.first.trim()];
    if (entries == null) {
      return null;
    }
    final attrs = parts.skip(1).map((part) => part.trim()).toSet();
    final host = domain.toLowerCase();
    var matched = false;
    for (final entry in entries) {
      if (!entry.attributes.containsAll(attrs)) {
        continue;
      }
      if (entry.matches(host)) {
        matched = true;
        break;
      }
    }
    return negate ? !matched : matched;
  }

  /// GEOIP payload semantics, `lan` included. Returns null when the
  /// country was not loaded.
  bool? geoipMatch(String payload, Uint8List ip) {
    final country = payload.trim().toLowerCase();
    if (country == 'lan') {
      return _isLan(ip);
    }
    final cidrs = ips[country];
    if (cidrs == null) {
      return null;
    }
    final inside = cidrs.any((cidr) => cidr.contains(ip));
    return reverseIps.contains(country) ? !inside : inside;
  }

  static bool _isLan(Uint8List ip) {
    if (ip.length == 4) {
      final a = ip[0];
      final b = ip[1];
      return a == 10 ||
          a == 127 ||
          (a == 172 && b >= 16 && b <= 31) ||
          (a == 192 && b == 168) ||
          (a == 169 && b == 254) ||
          (a >= 224 && a <= 239) ||
          (a == 0 && b == 0 && ip[2] == 0 && ip[3] == 0);
    }
    if (ip.length == 16) {
      final loopback =
          ip.every((byte) => byte == 0) ||
          (ip[15] == 1 && ip.sublist(0, 15).every((byte) => byte == 0));
      final linkLocal = ip[0] == 0xFE && (ip[1] & 0xC0) == 0x80;
      final uniqueLocal = (ip[0] & 0xFE) == 0xFC;
      final multicast = ip[0] == 0xFF;
      return loopback || linkLocal || uniqueLocal || multicast;
    }
    return false;
  }
}

class _Reader {
  _Reader(this.bytes);

  final Uint8List bytes;
  var _pos = 0;

  bool get done => _pos >= bytes.length;

  int varint() {
    var result = 0;
    var shift = 0;
    while (true) {
      final byte = bytes[_pos++];
      result |= (byte & 0x7F) << shift;
      if (byte & 0x80 == 0) {
        return result;
      }
      shift += 7;
    }
  }

  Uint8List take(int length) {
    final slice = Uint8List.sublistView(bytes, _pos, _pos + length);
    _pos += length;
    return slice;
  }

  void skip(int wireType) {
    switch (wireType) {
      case 0:
        varint();
      case 1:
        _pos += 8;
      case 2:
        _pos += varint();
      case 5:
        _pos += 4;
      default:
        throw const FormatException('unsupported wire type');
    }
  }
}

Iterable<({int field, int wire, _Reader body})> _fields(Uint8List bytes) sync* {
  final reader = _Reader(bytes);
  while (!reader.done) {
    final tag = reader.varint();
    yield (field: tag >> 3, wire: tag & 7, body: reader);
  }
}

GeoDomainEntry? _parseDomain(Uint8List bytes) {
  var type = 0;
  var value = '';
  final attributes = <String>{};
  for (final field in _fields(bytes)) {
    switch ((field.field, field.wire)) {
      case (1, 0):
        type = field.body.varint();
      case (2, 2):
        value = String.fromCharCodes(field.body.take(field.body.varint()));
      case (3, 2):
        final attribute = field.body.take(field.body.varint());
        for (final part in _fields(attribute)) {
          if (part.field == 1 && part.wire == 2) {
            attributes.add(
              String.fromCharCodes(part.body.take(part.body.varint())),
            );
          } else {
            part.body.skip(part.wire);
          }
        }
      default:
        field.body.skip(field.wire);
    }
  }
  if (value.isEmpty) {
    return null;
  }
  return GeoDomainEntry(type, value.toLowerCase(), attributes);
}

/// Parses a GeoSiteList, keeping only [categories] (lowercased).
Map<String, List<GeoDomainEntry>> parseGeoSite(
  Uint8List bytes,
  Set<String> categories,
) {
  final sites = <String, List<GeoDomainEntry>>{};
  for (final field in _fields(bytes)) {
    if (field.field != 1 || field.wire != 2) {
      field.body.skip(field.wire);
      continue;
    }
    final entry = field.body.take(field.body.varint());
    String? code;
    final domains = <GeoDomainEntry>[];
    for (final part in _fields(entry)) {
      switch ((part.field, part.wire)) {
        case (1, 2):
          code = String.fromCharCodes(
            part.body.take(part.body.varint()),
          ).toLowerCase();
        case (2, 2):
          final domain = _parseDomain(part.body.take(part.body.varint()));
          if (domain != null) {
            domains.add(domain);
          }
        default:
          part.body.skip(part.wire);
      }
    }
    if (code != null && categories.contains(code)) {
      sites[code] = domains;
    }
  }
  return sites;
}

Map<String, ({List<GeoCidr> cidrs, bool reverse})> _geoIpEntries(
  Uint8List bytes,
) {
  final entries = <String, ({List<GeoCidr> cidrs, bool reverse})>{};
  for (final field in _fields(bytes)) {
    if (field.field != 1 || field.wire != 2) {
      field.body.skip(field.wire);
      continue;
    }
    final entry = field.body.take(field.body.varint());
    String? code;
    var reverseMatch = false;
    final cidrs = <GeoCidr>[];
    for (final part in _fields(entry)) {
      switch ((part.field, part.wire)) {
        case (1, 2):
          code = String.fromCharCodes(
            part.body.take(part.body.varint()),
          ).toLowerCase();
        case (2, 2):
          final cidrBytes = part.body.take(part.body.varint());
          Uint8List? ip;
          var prefix = 0;
          for (final cidrField in _fields(cidrBytes)) {
            switch ((cidrField.field, cidrField.wire)) {
              case (1, 2):
                ip = cidrField.body.take(cidrField.body.varint());
              case (2, 0):
                prefix = cidrField.body.varint();
              default:
                cidrField.body.skip(cidrField.wire);
            }
          }
          if (ip != null && (ip.length == 4 || ip.length == 16)) {
            cidrs.add(GeoCidr(Uint8List.fromList(ip), prefix));
          }
        case (3, 0):
          reverseMatch = part.body.varint() != 0;
        default:
          part.body.skip(part.wire);
      }
    }
    if (code != null) {
      entries[code] = (cidrs: cidrs, reverse: reverseMatch);
    }
  }
  return entries;
}

/// Parses a GeoIPList, keeping only [countries] (lowercased).
({Map<String, List<GeoCidr>> ips, Set<String> reverse}) parseGeoIp(
  Uint8List bytes,
  Set<String> countries,
) {
  final ips = <String, List<GeoCidr>>{};
  final reverse = <String>{};
  for (final entry in _geoIpEntries(bytes).entries) {
    if (!countries.contains(entry.key)) {
      continue;
    }
    ips[entry.key] = entry.value.cidrs;
    if (entry.value.reverse) {
      reverse.add(entry.key);
    }
  }
  return (ips: ips, reverse: reverse);
}

/// Every country's ranges from a GeoIPList, for IP → country
/// lookups (the edit page's address flag). Ranges are kept sorted
/// per address family and binary-searched.
class GeoCountryIndex {
  GeoCountryIndex(this._v4, this._v6);

  final List<({int start, int end, String country})> _v4;
  final List<({BigInt start, BigInt end, String country})> _v6;

  bool get isEmpty => _v4.isEmpty && _v6.isEmpty;

  String? countryOf(Uint8List ip) {
    if (ip.length == 4) {
      final value = (ip[0] << 24) | (ip[1] << 16) | (ip[2] << 8) | ip[3];
      var low = 0;
      var high = _v4.length - 1;
      while (low <= high) {
        final mid = (low + high) >> 1;
        final range = _v4[mid];
        if (value < range.start) {
          high = mid - 1;
        } else if (value > range.end) {
          low = mid + 1;
        } else {
          return range.country;
        }
      }
      return null;
    }
    if (ip.length == 16) {
      var value = BigInt.zero;
      for (final byte in ip) {
        value = (value << 8) | BigInt.from(byte);
      }
      var low = 0;
      var high = _v6.length - 1;
      while (low <= high) {
        final mid = (low + high) >> 1;
        final range = _v6[mid];
        if (value < range.start) {
          high = mid - 1;
        } else if (value > range.end) {
          low = mid + 1;
        } else {
          return range.country;
        }
      }
    }
    return null;
  }
}

GeoCountryIndex parseGeoCountryIndex(Uint8List bytes) {
  final v4 = <({int start, int end, String country})>[];
  final v6 = <({BigInt start, BigInt end, String country})>[];
  for (final entry in _geoIpEntries(bytes).entries) {
    final code = entry.key;
    if (code.length != 2) {
      continue;
    }
    for (final cidr in entry.value.cidrs) {
      if (cidr.bytes.length == 4) {
        final start =
            (cidr.bytes[0] << 24) |
            (cidr.bytes[1] << 16) |
            (cidr.bytes[2] << 8) |
            cidr.bytes[3];
        final size = cidr.prefix >= 32 ? 1 : 1 << (32 - cidr.prefix);
        v4.add((start: start, end: start + size - 1, country: code));
      } else {
        var start = BigInt.zero;
        for (final byte in cidr.bytes) {
          start = (start << 8) | BigInt.from(byte);
        }
        final size = BigInt.one << (128 - cidr.prefix);
        v6.add((start: start, end: start + size - BigInt.one, country: code));
      }
    }
  }
  v4.sort((a, b) => a.start.compareTo(b.start));
  v6.sort((a, b) => a.start.compareTo(b.start));
  return GeoCountryIndex(v4, v6);
}

/// The flag emoji for a two-letter country code, or null.
String? flagEmojiOf(String countryCode) {
  final code = countryCode.toUpperCase() == 'UK'
      ? 'GB'
      : countryCode.toUpperCase();
  if (code.length != 2) {
    return null;
  }
  final first = code.codeUnitAt(0);
  final second = code.codeUnitAt(1);
  if (first < 0x41 || first > 0x5A || second < 0x41 || second > 0x5A) {
    return null;
  }
  return String.fromCharCodes([
    0x1F1E6 + first - 0x41,
    0x1F1E6 + second - 0x41,
  ]);
}

Future<GeoCountryIndex?>? _countryIndexFuture;

/// Loads (once) the country index from `<homeDir>/GeoIP.dat`.
Future<GeoCountryIndex?> geoCountryIndex(String homeDir) {
  return _countryIndexFuture ??= () async {
    final file = await _geoFile(homeDir, 'GeoIP.dat');
    if (file == null) {
      return null;
    }
    try {
      final index = parseGeoCountryIndex(await file.readAsBytes());
      return index.isEmpty ? null : index;
    } on FormatException {
      return null;
    }
  }();
}

/// Finds a geo file in [homeDir] the way the Core does: the first
/// entry whose name matches case-insensitively.
Future<File?> _geoFile(String homeDir, String name) async {
  final dir = Directory(homeDir);
  if (!await dir.exists()) {
    return null;
  }
  await for (final entity in dir.list()) {
    if (entity is File &&
        entity.uri.pathSegments.last.toLowerCase() == name.toLowerCase()) {
      return entity;
    }
  }
  return null;
}

/// Loads the wanted categories and countries from the Core's geo
/// files under [homeDir]. Missing files yield empty maps; the
/// tester reports those rules as undecidable instead of guessing.
Future<GeoData> loadGeoData({
  required String homeDir,
  required Set<String> categories,
  required Set<String> countries,
}) async {
  var sites = const <String, List<GeoDomainEntry>>{};
  var ips = const <String, List<GeoCidr>>{};
  var reverse = const <String>{};
  if (categories.isNotEmpty) {
    final file = await _geoFile(homeDir, 'GeoSite.dat');
    if (file != null) {
      try {
        sites = parseGeoSite(await file.readAsBytes(), categories);
      } on FormatException {
        sites = const {};
      }
    }
  }
  if (countries.isNotEmpty) {
    final file = await _geoFile(homeDir, 'GeoIP.dat');
    if (file != null) {
      try {
        final parsed = parseGeoIp(await file.readAsBytes(), countries);
        ips = parsed.ips;
        reverse = parsed.reverse;
      } on FormatException {
        ips = const {};
      }
    }
  }
  return GeoData(sites: sites, ips: ips, reverseIps: reverse);
}
