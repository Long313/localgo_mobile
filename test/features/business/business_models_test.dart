import 'package:flutter_test/flutter_test.dart';
import 'package:localgo/features/business/data/business_models.dart';
import 'package:localgo/features/places/data/place_models.dart';
import 'package:localgo/features/reviews/data/review_models.dart';

Map<String, dynamic> _placeJson(String id) => {
  'id': id,
  'name': 'Cộng Cà Phê',
  'category': {'id': 'c1', 'slug': 'cafe', 'name': 'Cà phê', 'icon': 'cafe'},
  'address': '1 Lê Lợi',
  'district': null,
  'city': 'Đà Nẵng',
  'latitude': 16.06,
  'longitude': 108.22,
  'priceLevel': null,
  'coverImage': null,
  'ratingAvg': 4.5,
  'reviewCount': 2,
  'topTags': <Object>[],
};

void main() {
  test('parses managed places, claims and sponsored slots', () {
    final m = ManagedPlace.listFrom([
      {
        'place': _placeJson('p1'),
        'status': 'published',
        'managedSince': '2026-11-01T00:00:00.000Z',
        'unrepliedReviewCount': 3,
        'sponsoredUntil': '2026-12-07',
      },
    ]).single;
    expect(m.place.id, 'p1');
    expect(m.unrepliedReviewCount, 3);
    expect(m.sponsoredUntil, '2026-12-07');

    final c = BusinessClaim.fromJson({
      'id': 'k1',
      'placeId': 'p1',
      'place': null,
      'claimant': {'id': 'u1'},
      'businessName': 'Cộng',
      'position': 'Chủ quán',
      'contactPhone': '0905',
      'note': null,
      'status': 'rejected',
      'decisionNote': 'Không liên lạc được',
      'createdAt': '2026-11-28T00:00:00.000Z',
      'decidedAt': '2026-11-29T00:00:00.000Z',
    });
    expect(c.place, isNull);
    expect(c.isPending, isFalse);
    expect(c.decisionNote, 'Không liên lạc được');

    final s = SponsoredPlace.listFrom([
      {
        'campaignId': 'x',
        'place': _placeJson('p2'),
        'sponsoredUntil': '2026-12-01',
      },
    ]).single;
    expect(s.place.id, 'p2');
  });

  test('parses analytics with rating distribution', () {
    final a = PlaceAnalytics.fromJson({
      'placeId': 'p1',
      'days': 7,
      'from': '2026-11-24',
      'to': '2026-11-30',
      'views': 5,
      'saves': 1,
      'reviews': 2,
      'ratingAvg': 4,
      'reviewCount': 2,
      'saveCount': 1,
      'unrepliedReviewCount': 1,
      'ratingDistribution': [
        {'rating': 5, 'count': 1},
        {'rating': 3, 'count': 1},
      ],
      'daily': [
        {'date': '2026-11-30', 'views': 5, 'saves': 1, 'reviews': 2},
      ],
    });
    expect(a.ratingAvg, 4.0);
    expect(a.ratingDistribution, {5: 1, 3: 1});
    expect(a.daily.single.views, 5);
  });

  test('promotion cancellable while pending or approved and not ended', () {
    Promotion p(String status, String end) => Promotion.fromJson({
      'id': 'x',
      'placeId': 'p1',
      'placeName': 'Cộng',
      'package': {'code': 'spotlight_7d', 'name': '7 ngày', 'durationDays': 7},
      'startDate': '2026-11-24',
      'endDate': end,
      'status': status,
      'isRunning': false,
      'decisionNote': null,
      'createdAt': '2026-11-20T00:00:00.000Z',
      'decidedAt': null,
    });
    const today = '2026-11-30';
    expect(p('pending', '2026-11-30').canCancel(today), isTrue);
    expect(p('approved', '2026-11-30').canCancel(today), isTrue);
    expect(p('approved', '2026-11-29').canCancel(today), isFalse);
    expect(p('rejected', '2026-12-30').canCancel(today), isFalse);
    expect(p('cancelled', '2026-12-30').canCancel(today), isFalse);
  });

  test(
    'place edit draft sends null for cleared text and hours only when set',
    () {
      const draft = PlaceEditDraft(
        description: '  ',
        phone: ' 0905 123 456 ',
        website: '',
        priceLevel: null,
      );
      expect(draft.toJson(), {
        'description': null,
        'phone': '0905 123 456',
        'website': null,
        'priceLevel': null,
      });
      const withHours = PlaceEditDraft(
        description: 'x',
        phone: '',
        website: '',
        priceLevel: 2,
        hours: [
          OpeningHours(dayOfWeek: 1, opensAt: '07:00', closesAt: '22:00'),
        ],
      );
      expect(withHours.toJson()['hours'], [
        {'dayOfWeek': 1, 'opensAt': '07:00', 'closesAt': '22:00'},
      ]);
    },
  );

  test('review owner reply is optional', () {
    expect(OwnerReply.fromJsonOrNull(null), isNull);
    final r = OwnerReply.fromJsonOrNull({
      'content': 'Cảm ơn bạn!',
      'createdAt': '2026-11-30T01:00:00.000Z',
      'updatedAt': '2026-11-30T02:00:00.000Z',
    })!;
    expect(r.content, 'Cảm ơn bạn!');
    expect(r.updatedAt.isAfter(r.createdAt), isTrue);
  });

  test('place detail reads business flags', () {
    final d = PlaceDetail.fromJson({
      ..._placeJson('p1'),
      'description': null,
      'phone': null,
      'website': null,
      'status': 'published',
      'images': <Object>[],
      'hours': <Object>[],
      'tags': <Object>[],
      'savedByMe': false,
      'isVerifiedBusiness': true,
      'managedByMe': true,
    });
    expect(d.isVerifiedBusiness, isTrue);
    expect(d.managedByMe, isTrue);
    expect(d.copyWith(savedByMe: true).managedByMe, isTrue);
  });
}
