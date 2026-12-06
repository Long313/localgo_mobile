import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:localgo/core/storage/token_store.dart';
import 'package:localgo/features/places/data/place_models.dart';
import 'package:localgo/features/trips/data/trip_models.dart';
import 'package:localgo/features/trips/presentation/trip_suggest_screen.dart';

import '../../helpers/fakes.dart';

const _city = City(
  name: 'Hội An',
  key: 'hoi an',
  placeCount: 12,
  latitude: 15.88,
  longitude: 108.33,
);

TripSuggestion _suggestion({int days = 2}) => TripSuggestion(
  city: 'Hội An',
  requestedDays: 3,
  days: [
    if (days > 0)
      SuggestedDay(
        dayIndex: 1,
        stops: [
          SuggestedStop(slot: 'morning', place: place('p1', 'Chùa Cầu')),
          SuggestedStop(slot: 'lunch', place: place('p2', 'Cơm gà Bà Buội')),
        ],
      ),
    if (days > 1)
      SuggestedDay(
        dayIndex: 2,
        stops: [
          SuggestedStop(slot: 'evening', place: place('p3', 'Phố cổ by night')),
        ],
      ),
  ],
);

Future<void> _pump(
  WidgetTester tester,
  FakeTripsRepository trips, {
  bool signedIn = true,
}) async {
  usePhoneScreen(tester);
  final router = GoRouter(
    initialLocation: '/s',
    routes: [
      GoRoute(path: '/s', builder: (_, _) => const TripSuggestScreen()),
      GoRoute(
        path: '/trips/:id',
        builder: (_, s) => Text('trip:${s.pathParameters['id']}'),
      ),
      GoRoute(path: '/login', builder: (_, _) => const Text('login')),
    ],
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: await testOverrides(
        trips: trips,
        places: FakePlacesRepository()..citiesResult = const [_city],
        tokens: signedIn
            ? FakeTokenStore(
                const AuthTokens(accessToken: 'a', refreshToken: 'r'),
              )
            : null,
      ),
      child: MaterialApp.router(routerConfig: router),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _ask(WidgetTester tester) async {
  await tester.tap(find.byType(DropdownButtonFormField<String>));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Hội An (12 địa điểm)').last);
  await tester.pumpAndSettle();
  await tester.tap(find.byTooltip('Thêm một ngày'));
  await tester.tap(find.widgetWithText(FilterChip, 'Hẹn hò'));
  await tester.pump();
  await tester.tap(find.widgetWithText(FilledButton, 'Gợi ý lịch trình'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets(
    'needs a city; shows the plan by day and slot; saves it as a trip',
    (tester) async {
      final trips = FakeTripsRepository()..suggestion = _suggestion();
      await _pump(tester, trips);
      final button = find.widgetWithText(FilledButton, 'Gợi ý lịch trình');
      expect(tester.widget<FilledButton>(button).onPressed, isNull);

      await _ask(tester);
      expect(trips.suggestQueries, [('Hội An', 4, 't1')]);
      expect(find.text('Ngày 1'), findsOneWidget);
      expect(find.text('Buổi sáng'), findsOneWidget);
      expect(find.text('Chùa Cầu'), findsOneWidget);
      expect(find.textContaining('chỉ đủ địa điểm cho 2 ngày'), findsOneWidget);

      await tester.ensureVisible(find.text('Lưu thành chuyến đi'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Lưu thành chuyến đi'));
      await tester.pumpAndSettle();
      final draft = trips.created.single;
      expect(draft.title, 'Hội An 3 ngày');
      expect(draft.stops, [('p1', 1), ('p2', 1), ('p3', 2)]);
      expect(draft.toJson()['stops'], [
        {'placeId': 'p1', 'dayIndex': 1},
        {'placeId': 'p2', 'dayIndex': 1},
        {'placeId': 'p3', 'dayIndex': 2},
      ]);
      expect(find.textContaining('trip:'), findsOneWidget);
    },
  );

  testWidgets('guests are sent to sign in before saving', (tester) async {
    final trips = FakeTripsRepository()..suggestion = _suggestion();
    await _pump(tester, trips, signedIn: false);
    await _ask(tester);
    await tester.ensureVisible(find.text('Lưu thành chuyến đi'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Lưu thành chuyến đi'));
    await tester.pumpAndSettle();
    expect(find.text('login'), findsOneWidget);
    expect(trips.created, isEmpty);
  });

  testWidgets('empty and error states', (tester) async {
    final trips = FakeTripsRepository()..suggestion = _suggestion(days: 0);
    await _pump(tester, trips);
    await _ask(tester);
    expect(find.text('Chưa đủ địa điểm để gợi ý'), findsOneWidget);

    final failing = FakeTripsRepository();
    await _pump(tester, failing);
    await _ask(tester);
    expect(find.text('Thử lại'), findsOneWidget);
  });

  test('parses the suggestion response', () {
    final json = {
      'city': 'Hội An',
      'requestedDays': 2,
      'days': [
        {
          'dayIndex': 1,
          'stops': [
            {
              'slot': 'morning',
              'place': {
                'id': 'p1',
                'name': 'Chùa Cầu',
                'category': {
                  'id': 'c',
                  'slug': 'attraction',
                  'name': 'Điểm tham quan',
                  'icon': 'attraction',
                },
                'address': '1',
                'district': null,
                'city': 'Hội An',
                'latitude': 15.8,
                'longitude': 108.3,
                'priceLevel': null,
                'coverImage': null,
                'ratingAvg': 4.5,
                'reviewCount': 2,
                'topTags': <Object>[],
              },
            },
          ],
        },
      ],
    };
    final s = TripSuggestion.fromJson(json);
    expect(s.days.single.stops.single.place.name, 'Chùa Cầu');
    expect(s.days.single.stops.single.slot, 'morning');
  });
}
