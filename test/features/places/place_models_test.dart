import 'package:flutter_test/flutter_test.dart';
import 'package:localgo/features/places/data/place_models.dart';

/// Shape copied from a real `GET /api/v1/places/:id` response (backend PlaceDetailDto).
const _json = {
  'id': '7d0c6a3e-0000-4000-8000-000000000001',
  'name': 'Quán Thử Nghiệm',
  'category': {
    'id': 'c1',
    'slug': 'cafe',
    'name': 'Quán cà phê',
    'icon': 'cafe',
  },
  'address': '1 Đường Test',
  'district': null,
  'city': 'Đà Nẵng',
  'latitude': 16.06,
  'longitude': 108,
  'priceLevel': null,
  'coverImage': {'id': 'm1', 'url': '/api/v1/media/m1/file'},
  'description': null,
  'phone': null,
  'website': null,
  'status': 'pending',
  'images': [
    {'id': 'm1', 'url': '/api/v1/media/m1/file'},
  ],
  'hours': [
    {'dayOfWeek': 6, 'opensAt': '18:00', 'closesAt': '02:00'},
  ],
  'createdAt': '2026-11-27T11:52:00.000Z',
  'updatedAt': '2026-11-27T11:52:00.000Z',
};

void main() {
  test(
    'parses PlaceDetailDto (nulls, int coordinates, relative media URL)',
    () {
      final p = PlaceDetail.fromJson(_json);
      expect(p.summary.name, 'Quán Thử Nghiệm');
      expect(p.summary.longitude, 108.0);
      expect(p.summary.district, isNull);
      expect(p.summary.area, 'Đà Nẵng');
      expect(p.summary.coverImage?.url, '/api/v1/media/m1/file');
      expect(p.status, 'pending');
      expect(p.hours.single.closesAt, '02:00');
    },
  );
}
