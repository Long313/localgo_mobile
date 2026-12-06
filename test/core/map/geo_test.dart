import 'package:flutter_test/flutter_test.dart';
import 'package:localgo/core/map/geo.dart';
import 'package:localgo/core/utils/validators.dart';

void main() {
  test('distance matches the backend formula', () {
    const hoanKiem = GeoPoint(21.0287, 105.8523);
    const dragonBridge = GeoPoint(16.0611, 108.2277);
    expect(distanceMeters(hoanKiem, dragonBridge) / 1000, closeTo(607, 2));
    expect(distanceMeters(dragonBridge, dragonBridge), 0);
  });

  test('formats distances for Vietnamese UI', () {
    expect(formatDistance(347), '350 m');
    expect(formatDistance(1240), '1,2 km');
    expect(formatDistance(12400), '12 km');
  });

  test('bounds centre and radius', () {
    const b = GeoBounds(north: 16.1, south: 16.0, east: 108.3, west: 108.2);
    expect(b.center, const GeoPoint(16.05, 108.25));
    expect(b.radiusMeters, greaterThan(5000));
  });

  test('foldAccents matches the backend normalisation', () {
    expect(foldAccents('Đà Nẵng'), 'da nang');
    expect(foldAccents('  Thành phố   Hồ Chí Minh '), 'thanh pho ho chi minh');
    expect(foldAccents('Huế'), 'hue');
    expect(foldAccents('Bà Rịa – Vũng Tàu'), 'ba ria – vung tau');
  });
}
