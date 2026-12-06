import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localgo/core/models/tag.dart';
import 'package:localgo/core/storage/token_store.dart';
import 'package:localgo/features/places/data/place_models.dart';
import 'package:localgo/features/places/presentation/place_detail_screen.dart';

import '../../helpers/fakes.dart';

Future<void> pump(WidgetTester tester, FakePlacesRepository repo) async {
  usePhoneScreen(tester);
  final overrides = await testOverrides(places: repo);
  await tester.pumpWidget(
    ProviderScope(
      overrides: overrides,
      child: const MaterialApp(home: PlaceDetailScreen(placeId: 'p1')),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('renders details, contact and opening hours', (tester) async {
    await pump(
      tester,
      FakePlacesRepository(
        detailResult: PlaceDetail(
          summary: place('p1', 'Cộng Cà Phê'),
          description: 'Không gian hoài cổ.',
          phone: '+84 24 1234 5678',
          website: 'https://example.com',
          status: 'published',
          images: const [],
          hours: const [
            OpeningHours(dayOfWeek: 1, opensAt: '07:00', closesAt: '22:00'),
            OpeningHours(dayOfWeek: 6, opensAt: '18:00', closesAt: '02:00'),
          ],
        ),
      ),
    );
    expect(find.text('Cộng Cà Phê'), findsOneWidget);
    expect(find.text('+84 24 1234 5678'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('07:00 – 22:00'), 200);
    expect(find.text('07:00 – 22:00'), findsOneWidget);
    expect(find.text('18:00 – 02:00'), findsOneWidget);
    expect(find.text('Đóng cửa'), findsNWidgets(5));
    await tester.scrollUntilVisible(find.text('Không gian hoài cổ.'), 200);
    expect(find.text('Không gian hoài cổ.'), findsOneWidget);
  });

  testWidgets('pending place shows a moderation banner', (tester) async {
    await pump(
      tester,
      FakePlacesRepository(
        detailResult: PlaceDetail(
          summary: place('p1', 'Quán mới'),
          description: null,
          phone: null,
          website: null,
          status: 'pending',
          images: const [],
          hours: const [],
        ),
      ),
    );
    expect(find.textContaining('chờ kiểm duyệt'), findsOneWidget);
  });

  testWidgets('not found shows error state with retry', (tester) async {
    await pump(tester, FakePlacesRepository());
    expect(find.text('Không tìm thấy địa điểm.'), findsOneWidget);
    expect(find.text('Thử lại'), findsOneWidget);
  });

  testWidgets('shows rating summary, place tags and latest reviews', (
    tester,
  ) async {
    usePhoneScreen(tester);
    final overrides = await testOverrides(
      places: FakePlacesRepository(
        detailResult: const PlaceDetail(
          summary: PlaceSummary(
            id: 'p1',
            name: 'Cộng Cà Phê',
            category: cafe,
            address: '1 Lê Lợi',
            district: null,
            city: 'Hà Nội',
            latitude: 21,
            longitude: 105,
            priceLevel: null,
            coverImage: null,
            ratingAvg: 4.5,
            reviewCount: 2,
          ),
          description: null,
          phone: null,
          website: null,
          status: 'published',
          images: [],
          hours: [],
          tags: [
            Tag(
              id: 't1',
              slug: 'date',
              name: 'Hẹn hò',
              group: 'companion',
              icon: 'date',
              reviewCount: 2,
            ),
          ],
        ),
      ),
      reviews: FakeReviewsRepository(reviews: [review('r1'), review('r2')]),
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: overrides,
        child: const MaterialApp(home: PlaceDetailScreen(placeId: 'p1')),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('4.5'), findsOneWidget);
    expect(find.text('(2 review)'), findsOneWidget);
    expect(find.text('Hẹn hò · 2'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Viết review'), 200);
    expect(find.text('Xem tất cả (2)'), findsOneWidget);
    expect(find.text('Minh Anh'), findsWidgets);
  });

  testWidgets('signed-in user saves a place; plan actions are shown', (
    tester,
  ) async {
    usePhoneScreen(tester);
    final saved = FakeSavedRepository();
    final overrides = await testOverrides(
      tokens: FakeTokenStore(
        const AuthTokens(accessToken: 'a', refreshToken: 'r'),
      ),
      saved: saved,
      places: FakePlacesRepository(
        detailResult: PlaceDetail(
          summary: place('p1', 'Cộng Cà Phê'),
          description: null,
          phone: null,
          website: null,
          status: 'published',
          images: const [],
          hours: const [],
        ),
      ),
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: overrides,
        child: const MaterialApp(home: PlaceDetailScreen(placeId: 'p1')),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Bộ sưu tập'), findsOneWidget);
    expect(find.text('Thêm vào chuyến đi'), findsOneWidget);
    await tester.tap(find.byTooltip('Lưu địa điểm'));
    await tester.pumpAndSettle();
    expect(saved.placeSaveCalls, [('p1', true)]);
    expect(find.text('Đã lưu địa điểm'), findsOneWidget);
  });

  testWidgets('pending place has no save or plan actions', (tester) async {
    await pump(
      tester,
      FakePlacesRepository(
        detailResult: PlaceDetail(
          summary: place('p1', 'Quán mới'),
          description: null,
          phone: null,
          website: null,
          status: 'pending',
          images: const [],
          hours: const [],
        ),
      ),
    );
    expect(find.byTooltip('Lưu địa điểm'), findsNothing);
    expect(find.text('Thêm vào chuyến đi'), findsNothing);
  });
}
