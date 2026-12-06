import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localgo/core/storage/token_store.dart';
import 'package:localgo/features/saved/data/collection_models.dart';
import 'package:localgo/features/saved/presentation/collection_detail_screen.dart';
import 'package:localgo/features/saved/presentation/saved_screen.dart';

import '../../helpers/fakes.dart';

FakeTokenStore _signedIn() =>
    FakeTokenStore(const AuthTokens(accessToken: 'a', refreshToken: 'r'));

Future<void> _pump(
  WidgetTester tester,
  List<Object> overrides,
  Widget home,
) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: overrides.cast(),
      child: MaterialApp(home: home),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('guest sees sign-in prompt', (tester) async {
    usePhoneScreen(tester);
    await _pump(tester, await testOverrides(), const SavedScreen());
    expect(find.text('Lưu và lên kế hoạch'), findsOneWidget);
    expect(find.text('Địa điểm'), findsNothing);
  });

  testWidgets('tabs: saved places, empty collections, trips list', (
    tester,
  ) async {
    usePhoneScreen(tester);
    final overrides = await testOverrides(
      tokens: _signedIn(),
      saved: FakeSavedRepository(places: [place('p1', 'Cộng Cà Phê')]),
      trips: FakeTripsRepository(trips: [sampleTrip().trip]),
    );
    await _pump(tester, overrides, const SavedScreen());

    expect(find.text('Cộng Cà Phê'), findsOneWidget);

    await tester.tap(find.text('Bộ sưu tập'));
    await tester.pumpAndSettle();
    expect(find.text('Chưa có bộ sưu tập'), findsOneWidget);
    expect(find.text('Bộ sưu tập mới'), findsOneWidget);
    expect(find.text('Gợi ý lịch trình'), findsNothing);

    await tester.tap(find.text('Chuyến đi'));
    await tester.pumpAndSettle();
    expect(find.text('Gợi ý lịch trình'), findsOneWidget);
    expect(find.text('Đà Nẵng cuối tuần'), findsOneWidget);
    expect(find.textContaining('3 địa điểm'), findsOneWidget);
  });

  testWidgets('empty trips tab offers the itinerary suggestion', (
    tester,
  ) async {
    usePhoneScreen(tester);
    await _pump(
      tester,
      await testOverrides(tokens: _signedIn()),
      const SavedScreen(),
    );
    await tester.ensureVisible(find.text('Chuyến đi'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Chuyến đi'));
    await tester.pumpAndSettle();
    expect(find.text('Chưa có chuyến đi'), findsOneWidget);
    expect(find.text('Gợi ý lịch trình'), findsOneWidget);
  });

  testWidgets('empty saved places shows hint', (tester) async {
    usePhoneScreen(tester);
    await _pump(
      tester,
      await testOverrides(tokens: _signedIn()),
      const SavedScreen(),
    );
    expect(find.text('Chưa lưu địa điểm nào'), findsOneWidget);
  });

  testWidgets('collection detail: notes, owner removes a place', (
    tester,
  ) async {
    usePhoneScreen(tester);
    final repo = FakeSavedRepository(
      detail: CollectionDetail(
        collection: collection('c1', 'Cà phê làm việc', count: 2),
        items: [
          CollectionItem(place: place('p1', 'Cộng Cà Phê'), note: 'Wifi mạnh'),
          CollectionItem(place: place('p2', 'Highlands'), note: null),
        ],
      ),
    );
    await _pump(
      tester,
      await testOverrides(tokens: _signedIn(), saved: repo),
      const CollectionDetailScreen(collectionId: 'c1'),
    );
    expect(find.text('Cà phê làm việc'), findsOneWidget);
    expect(find.text('📝 Wifi mạnh'), findsOneWidget);

    await tester.tap(find.text('Bỏ khỏi bộ sưu tập').first);
    await tester.pumpAndSettle();
    expect(repo.removedFromCollection, ['p1']);
    expect(find.text('Cộng Cà Phê'), findsNothing);
    expect(find.text('Highlands'), findsOneWidget);
  });

  testWidgets('collection not found shows error', (tester) async {
    usePhoneScreen(tester);
    await _pump(
      tester,
      await testOverrides(tokens: _signedIn()),
      const CollectionDetailScreen(collectionId: 'x'),
    );
    expect(find.text('Không tìm thấy bộ sưu tập.'), findsOneWidget);
  });
}
