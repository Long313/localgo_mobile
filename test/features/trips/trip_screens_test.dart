import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localgo/core/models/user_summary.dart';
import 'package:localgo/core/storage/token_store.dart';
import 'package:localgo/features/trips/application/trip_share.dart';
import 'package:localgo/features/trips/presentation/trip_detail_screen.dart';
import 'package:localgo/features/trips/presentation/trip_editor_screen.dart';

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
  test('share text lists days in order, notes and unscheduled', () {
    final text = buildTripShareText(sampleTrip());
    expect(text, contains('Đà Nẵng cuối tuần'));
    expect(text, contains('2 ngày'));
    expect(text.indexOf('Ngày 1'), lessThan(text.indexOf('Ngày 2')));
    expect(text, contains('1. Cộng Cà Phê'));
    expect(text, contains('Ăn sáng'));
    expect(text, contains('2. Bánh Xèo Bà Dưỡng'));
    expect(text, contains('Chưa xếp lịch'));
    expect(text, contains('• Chợ Hàn'));
  });

  testWidgets('owner sees days, moves a stop to another day, shares', (
    tester,
  ) async {
    usePhoneScreen(tester);
    final trips = FakeTripsRepository(detail: sampleTrip());
    final share = FakeShareService();
    await _pump(
      tester,
      await testOverrides(tokens: _signedIn(), trips: trips, share: share),
      const TripDetailScreen(tripId: 't1'),
    );

    expect(find.text('Đà Nẵng cuối tuần'), findsOneWidget);
    expect(find.text('Cộng Cà Phê'), findsOneWidget);
    expect(find.text('Chưa có địa điểm cho ngày này.'), findsOneWidget);
    expect(find.text('Chợ Hàn'), findsOneWidget);
    expect(find.text('Thêm'), findsNWidgets(3)); // 2 days + unscheduled

    // Move "Chợ Hàn" (unscheduled) to day 2.
    await tester.tap(find.byTooltip('Tuỳ chọn điểm dừng').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Chuyển sang ngày khác'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ngày 2').last);
    await tester.pumpAndSettle();
    expect(trips.moves, [('s3', 2)]);
    expect(find.text('Chưa có địa điểm cho ngày này.'), findsNothing);

    await tester.tap(find.byTooltip('Chia sẻ'));
    await tester.pumpAndSettle();
    expect(share.shared.single, contains('Chợ Hàn'));
  });

  testWidgets('public trip of someone else is read-only', (tester) async {
    usePhoneScreen(tester);
    final other = sampleTrip(
      owner: const UserSummary(
        id: 'u9',
        displayName: 'Khác',
        avatar: null,
        isLocalExpert: false,
      ),
    );
    await _pump(
      tester,
      await testOverrides(
        tokens: _signedIn(),
        trips: FakeTripsRepository(detail: other),
      ),
      const TripDetailScreen(tripId: 't1'),
    );
    expect(find.text('Cộng Cà Phê'), findsOneWidget);
    expect(find.text('Thêm'), findsNothing);
    expect(find.byTooltip('Tuỳ chọn điểm dừng'), findsNothing);
    expect(find.byTooltip('Tuỳ chọn chuyến đi'), findsNothing);
    expect(find.byTooltip('Chia sẻ'), findsOneWidget);
  });

  testWidgets('map view shows markers of the chosen day', (tester) async {
    usePhoneScreen(tester);
    final map = FakeMap();
    await _pump(
      tester,
      await testOverrides(
        tokens: _signedIn(),
        trips: FakeTripsRepository(detail: sampleTrip()),
        map: map,
      ),
      const TripDetailScreen(tripId: 't1'),
    );
    await tester.tap(find.byTooltip('Xem trên bản đồ'));
    await tester.pumpAndSettle();
    expect(map.last!.markers.map((m) => m.id), ['s1', 's2']);

    await tester.tap(find.text('Ngày 2'));
    await tester.pumpAndSettle();
    expect(find.text('Chưa có địa điểm để hiển thị'), findsOneWidget);
  });

  testWidgets('missing trip shows error', (tester) async {
    usePhoneScreen(tester);
    await _pump(
      tester,
      await testOverrides(tokens: _signedIn()),
      const TripDetailScreen(tripId: 'x'),
    );
    expect(find.text('Không tìm thấy chuyến đi.'), findsOneWidget);
  });

  testWidgets('editor validates title and dates', (tester) async {
    usePhoneScreen(tester);
    final trips = FakeTripsRepository();
    await _pump(
      tester,
      await testOverrides(tokens: _signedIn(), trips: trips),
      const TripEditorScreen(),
    );
    await tester.tap(find.text('Tạo chuyến đi'));
    await tester.pumpAndSettle();
    expect(find.text('Hãy đặt tên chuyến đi'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).first, 'Hội An');
    await tester.tap(find.text('Tạo chuyến đi'));
    await tester.pumpAndSettle();
    expect(find.text('Hãy chọn ngày đi và ngày về'), findsOneWidget);
    expect(trips.created, isEmpty);
  });
}
