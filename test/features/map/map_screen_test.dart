import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localgo/core/location/location_service.dart';
import 'package:localgo/core/map/geo.dart';
import 'package:localgo/features/map/presentation/map_screen.dart';
import 'package:localgo/features/places/data/place_models.dart';

import '../../helpers/fakes.dart';

PlaceSummary rated(String id, String name) => PlaceSummary(
  id: id,
  name: name,
  category: cafe,
  address: '1 Bạch Đằng',
  district: 'Hải Châu',
  city: 'Đà Nẵng',
  latitude: 16.06,
  longitude: 108.22,
  priceLevel: null,
  coverImage: null,
  ratingAvg: 4.5,
  reviewCount: 2,
);

void main() {
  late FakePlacesRepository places;
  late FakeMap map;
  late FakeLocationService location;

  Future<void> pump(WidgetTester tester) async {
    usePhoneScreen(tester);
    final overrides = await testOverrides(
      places: places,
      map: map,
      location: location,
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: overrides,
        child: const MaterialApp(home: MapScreen()),
      ),
    );
    await tester.pumpAndSettle();
  }

  setUp(() {
    places = FakePlacesRepository(
      places: [rated('p1', 'Cộng Cà Phê'), rated('p2', 'Bánh Mì Phượng')],
    );
    map = FakeMap();
    location = FakeLocationService();
  });

  testWidgets('opening the map never asks for location permission', (
    tester,
  ) async {
    await pump(tester);
    expect(location.locateCalls, 0);
  });

  testWidgets(
    'loads markers for the visible area; tapping one shows a preview',
    (tester) async {
      await pump(tester);
      expect(places.inBoundsCalls, isNotEmpty);
      expect(find.byKey(const ValueKey('marker-p1')), findsOneWidget);
      expect(find.byKey(const ValueKey('marker-p2')), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('marker-p1')));
      await tester.pumpAndSettle();
      expect(find.text('Cộng Cà Phê'), findsOneWidget);
      expect(find.textContaining('★ 4.5 (2)'), findsOneWidget);
      expect(map.last!.selectedMarkerId, 'p1');
    },
  );

  testWidgets('category chip filters the markers', (tester) async {
    await pump(tester);
    await tester.tap(find.widgetWithText(FilterChip, 'Quán cà phê'));
    await tester.pumpAndSettle();
    expect(places.inBoundsCalls.last, 'c1');
  });

  testWidgets('denied permission explains and keeps the map usable', (
    tester,
  ) async {
    await pump(tester);
    await tester.tap(find.byTooltip('Vị trí của tôi'));
    await tester.pumpAndSettle();
    expect(location.locateCalls, 1);
    expect(
      find.textContaining('Bạn vẫn có thể tìm theo thành phố'),
      findsOneWidget,
    );
    expect(find.byKey(const ValueKey('marker-p1')), findsOneWidget);
  });

  testWidgets('permanently denied offers to open settings', (tester) async {
    location.result = const LocationResult(LocationStatus.deniedForever);
    await pump(tester);
    await tester.tap(find.byTooltip('Vị trí của tôi'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mở cài đặt'));
    await tester.pumpAndSettle();
    expect(location.settingsCalls, 1);
  });

  testWidgets('granted permission moves the camera to the user', (
    tester,
  ) async {
    location.result = const LocationResult(
      LocationStatus.granted,
      GeoPoint(16.07, 108.23),
    );
    await pump(tester);
    await tester.tap(find.byTooltip('Vị trí của tôi'));
    await tester.pumpAndSettle();
    expect(map.moves.last, const GeoPoint(16.07, 108.23));
    expect(map.last!.userLocation, const GeoPoint(16.07, 108.23));
  });

  testWidgets('city search moves the map to the city', (tester) async {
    places.citiesResult = const [
      City(
        name: 'Đà Nẵng',
        key: 'da nang',
        placeCount: 12,
        latitude: 16.05,
        longitude: 108.2,
      ),
      City(
        name: 'Hà Nội',
        key: 'ha noi',
        placeCount: 30,
        latitude: 21.03,
        longitude: 105.85,
      ),
    ];
    await pump(tester);
    await tester.tap(find.text('Tìm thành phố, khu vực…'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'ha noi');
    await tester.pumpAndSettle();
    expect(find.text('Đà Nẵng'), findsNothing);
    await tester.tap(find.text('Hà Nội'));
    await tester.pumpAndSettle();
    expect(map.moves.last, const GeoPoint(21.03, 105.85));
  });

  testWidgets('list view shows nearest places with distances', (tester) async {
    places.nearbyResult = [
      NearbyPlace(place: rated('p1', 'Cộng Cà Phê'), distanceMeters: 350),
      NearbyPlace(place: rated('p2', 'Bánh Mì Phượng'), distanceMeters: 1240),
    ];
    await pump(tester);
    await tester.tap(find.text('Danh sách'));
    await tester.pumpAndSettle();
    expect(find.text('Gần tâm bản đồ · trong 5 km'), findsOneWidget);
    expect(find.text('350 m · Hải Châu, Đà Nẵng'), findsOneWidget);
    await tester.drag(
      find.text('350 m · Hải Châu, Đà Nẵng'),
      const Offset(0, -300),
    );
    await tester.pumpAndSettle();
    expect(find.text('1,2 km · Hải Châu, Đà Nẵng'), findsOneWidget);
  });

  testWidgets(
    'with a preview open, the buttons sit above it and never cover the filters',
    (tester) async {
      // Regression: the FABs jumped to the top-right and covered the filter button.
      await pump(tester);
      await tester.tap(find.byKey(const ValueKey('marker-p1')));
      await tester.pumpAndSettle();
      final locate = tester.getRect(find.byTooltip('Vị trí của tôi'));
      final filters = tester.getRect(find.byTooltip('Bộ lọc'));
      final preview = tester.getRect(find.widgetWithText(Card, 'Cộng Cà Phê'));
      expect(locate.top, greaterThan(filters.bottom + 100));
      expect(
        tester.getRect(find.text('Danh sách')).bottom,
        lessThanOrEqualTo(preview.top),
      );
    },
  );
}
