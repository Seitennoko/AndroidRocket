import 'dart:typed_data';

import 'package:fl_clash/common/geo_data.dart';
import 'package:flutter_test/flutter_test.dart';

Uint8List _varint(int value) {
  final bytes = <int>[];
  var rest = value;
  do {
    var byte = rest & 0x7F;
    rest >>= 7;
    if (rest > 0) {
      byte |= 0x80;
    }
    bytes.add(byte);
  } while (rest > 0);
  return Uint8List.fromList(bytes);
}

Uint8List _field(int number, Uint8List payload) {
  return Uint8List.fromList([
    ..._varint((number << 3) | 2),
    ..._varint(payload.length),
    ...payload,
  ]);
}

Uint8List _text(int number, String value) {
  return _field(number, Uint8List.fromList(value.codeUnits));
}

Uint8List _enum(int number, int value) {
  return Uint8List.fromList([..._varint(number << 3), ..._varint(value)]);
}

Uint8List _domain(int type, String value, [List<String> attrs = const []]) {
  return Uint8List.fromList([
    ..._enum(1, type),
    ..._text(2, value),
    for (final attr in attrs) ..._field(3, _text(1, attr)),
  ]);
}

Uint8List _site(String code, List<Uint8List> domains) {
  return _field(
    1,
    Uint8List.fromList([
      ..._text(1, code),
      for (final domain in domains) ..._field(2, domain),
    ]),
  );
}

Uint8List _cidr(List<int> ip, int prefix) {
  return _field(
    2,
    Uint8List.fromList([
      ..._field(1, Uint8List.fromList(ip)),
      ..._enum(2, prefix),
    ]),
  );
}

Uint8List _ipEntry(String code, List<Uint8List> cidrs, {bool reverse = false}) {
  return _field(
    1,
    Uint8List.fromList([
      ..._text(1, code),
      for (final cidr in cidrs) ...cidr,
      if (reverse) ..._enum(3, 1),
    ]),
  );
}

void main() {
  group('parseGeoSite', () {
    final bytes = Uint8List.fromList([
      ..._site('cn', [
        _domain(2, 'example.cn'),
        _domain(3, 'exact.example.com'),
        _domain(0, 'keyword'),
        _domain(1, r'^ads\d+\.example\.net$'),
        _domain(2, 'attr.example.org', ['cn']),
      ]),
      ..._site('geolocation-!cn', [_domain(2, 'foreign.example.com')]),
      ..._site('unwanted', [_domain(2, 'skip.example.com')]),
    ]);

    test('keeps only requested categories', () {
      final sites = parseGeoSite(bytes, {'cn', 'geolocation-!cn'});
      expect(sites.keys, containsAll(['cn', 'geolocation-!cn']));
      expect(sites.containsKey('unwanted'), isFalse);
      expect(sites['cn'], hasLength(5));
    });

    test('match semantics follow domain types', () {
      final geo = GeoData(
        sites: parseGeoSite(bytes, {'cn', 'geolocation-!cn'}),
      );
      expect(geo.geositeMatch('cn', 'www.example.cn'), isTrue);
      expect(geo.geositeMatch('cn', 'example.cn'), isTrue);
      expect(geo.geositeMatch('cn', 'badexample.cn'), isFalse);
      expect(geo.geositeMatch('cn', 'exact.example.com'), isTrue);
      expect(geo.geositeMatch('cn', 'www.exact.example.com'), isFalse);
      expect(geo.geositeMatch('cn', 'mykeywordhost.com'), isTrue);
      expect(geo.geositeMatch('cn', 'ads12.example.net'), isTrue);
      expect(
        geo.geositeMatch('geolocation-!cn', 'a.foreign.example.com'),
        isTrue,
      );
    });

    test('negation, attributes and unknown categories', () {
      final geo = GeoData(sites: parseGeoSite(bytes, {'cn'}));
      expect(geo.geositeMatch('!cn', 'www.example.cn'), isFalse);
      expect(geo.geositeMatch('!cn', 'www.other.com'), isTrue);
      expect(geo.geositeMatch('cn@cn', 'x.attr.example.org'), isTrue);
      expect(geo.geositeMatch('cn@cn', 'www.example.cn'), isFalse);
      expect(geo.geositeMatch('missing', 'www.example.cn'), isNull);
    });
  });

  group('parseGeoIp', () {
    final bytes = Uint8List.fromList([
      ..._ipEntry('cn', [
        _cidr([203, 0, 113, 0], 24),
        _cidr([0x20, 0x01, 0x0D, 0xB8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], 32),
      ]),
      ..._ipEntry('rev', [
        _cidr([198, 51, 100, 0], 24),
      ], reverse: true),
    ]);

    test('cidr containment and reverse match', () {
      final parsed = parseGeoIp(bytes, {'cn', 'rev'});
      final geo = GeoData(ips: parsed.ips, reverseIps: parsed.reverse);
      expect(
        geo.geoipMatch('cn', Uint8List.fromList([203, 0, 113, 9])),
        isTrue,
      );
      expect(
        geo.geoipMatch('cn', Uint8List.fromList([203, 0, 114, 9])),
        isFalse,
      );
      expect(
        geo.geoipMatch(
          'cn',
          Uint8List.fromList([
            0x20,
            0x01,
            0x0D,
            0xB8,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            1,
          ]),
        ),
        isTrue,
      );
      expect(
        geo.geoipMatch('rev', Uint8List.fromList([198, 51, 100, 7])),
        isFalse,
      );
      expect(geo.geoipMatch('rev', Uint8List.fromList([192, 0, 2, 7])), isTrue);
      expect(
        geo.geoipMatch('missing', Uint8List.fromList([192, 0, 2, 7])),
        isNull,
      );
    });

    test('country index resolves ips and flags', () {
      final bytes = Uint8List.fromList([
        ..._ipEntry('hk', [
          _cidr([203, 0, 113, 0], 24),
        ]),
        ..._ipEntry('jp', [
          _cidr([198, 51, 100, 0], 24),
        ]),
        ..._ipEntry('toolong', [
          _cidr([192, 0, 2, 0], 24),
        ]),
      ]);
      final index = parseGeoCountryIndex(bytes);
      expect(index.countryOf(Uint8List.fromList([203, 0, 113, 8])), 'hk');
      expect(index.countryOf(Uint8List.fromList([198, 51, 100, 8])), 'jp');
      expect(index.countryOf(Uint8List.fromList([192, 0, 2, 8])), isNull);
      expect(index.countryOf(Uint8List.fromList([8, 8, 8, 8])), isNull);
      expect(flagEmojiOf('hk'), '🇭🇰');
      expect(flagEmojiOf('UK'), '🇬🇧');
      expect(flagEmojiOf('h1'), isNull);
    });

    test('lan covers private ranges only', () {
      const geo = GeoData();
      expect(
        geo.geoipMatch('lan', Uint8List.fromList([192, 168, 1, 1])),
        isTrue,
      );
      expect(geo.geoipMatch('lan', Uint8List.fromList([10, 0, 0, 5])), isTrue);
      expect(
        geo.geoipMatch('lan', Uint8List.fromList([172, 16, 0, 1])),
        isTrue,
      );
      expect(
        geo.geoipMatch('lan', Uint8List.fromList([172, 32, 0, 1])),
        isFalse,
      );
      expect(geo.geoipMatch('lan', Uint8List.fromList([8, 8, 8, 8])), isFalse);
    });
  });
}
