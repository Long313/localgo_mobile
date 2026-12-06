import 'package:flutter_test/flutter_test.dart';
import 'package:localgo/core/utils/format.dart';
import 'package:localgo/features/reviews/data/review_models.dart';

/// Shape of a real `GET /api/v1/reviews/:id` response (backend ReviewDto).
const _json = {
  'id': 'r1',
  'rating': 5,
  'title': null,
  'content': 'Cà phê trứng ngon tuyệt, không gian ấm cúng.',
  'visitedOn': '2026-11-20',
  'status': 'published',
  'likeCount': 2,
  'commentCount': 1,
  'likedByMe': true,
  'isEdited': false,
  'author': {
    'id': 'u1',
    'displayName': 'Lan',
    'avatar': null,
    'isLocalExpert': true,
  },
  'place': {
    'id': 'p1',
    'name': 'Cộng Cà Phê',
    'city': 'Hà Nội',
    'coverImage': {'id': 'm1', 'url': '/api/v1/media/m1/file'},
  },
  'images': [
    {'id': 'm2', 'url': '/api/v1/media/m2/file'},
  ],
  'tags': [
    {
      'id': 't1',
      'slug': 'date',
      'name': 'Hẹn hò',
      'group': 'companion',
      'icon': 'date',
    },
  ],
  'createdAt': '2026-11-28T08:00:00.000Z',
  'updatedAt': '2026-11-28T08:00:00.000Z',
};

void main() {
  test('parses ReviewDto', () {
    final r = Review.fromJson(_json);
    expect(r.author.isLocalExpert, isTrue);
    expect(r.place.coverImage?.id, 'm1');
    expect(r.images.single.id, 'm2');
    expect(r.tags.single.name, 'Hẹn hò');
    expect(r.likedByMe, isTrue);
    expect(r.copyWith(likeCount: 3, likedByMe: false).likeCount, 3);
  });

  test('draft omits empty title; time formatting', () {
    final d = ReviewDraft(rating: 4, content: 'x' * 20, title: '');
    expect(d.toJson()['title'], isNull);
    final now = DateTime(2026, 11, 28, 12);
    expect(
      timeAgo(now.subtract(const Duration(minutes: 5)), now: now),
      '5 phút trước',
    );
    expect(
      timeAgo(now.subtract(const Duration(days: 30)), now: now),
      '29/10/2026',
    );
    expect(formatIsoDate('2026-11-20'), '20/11/2026');
  });
}
