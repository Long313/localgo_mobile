import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localgo/app/app.dart';
import 'package:localgo/core/storage/token_store.dart';
import 'package:localgo/features/places/data/place_models.dart';

import '../helpers/fakes.dart';

Future<void> pumpApp(WidgetTester tester, List<Override> overrides) async {
  usePhoneScreen(tester);
  await tester.pumpWidget(
    ProviderScope(overrides: overrides, child: const LocalGoApp()),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('first launch shows onboarding, then Explore', (tester) async {
    await pumpApp(tester, await testOverrides(onboarded: false));
    expect(find.text('Khám phá địa phương'), findsOneWidget);

    await tester.tap(find.text('Bỏ qua'));
    await tester.pumpAndSettle();
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Mới cập nhật'), findsOneWidget);
  });

  testWidgets('Explore lists published places from the API', (tester) async {
    final places = FakePlacesRepository(
      places: [place('p1', 'Cộng Cà Phê'), place('p2', 'Bánh Mì Phượng')],
    );
    await pumpApp(tester, await testOverrides(places: places));
    expect(find.text('Cộng Cà Phê'), findsOneWidget);
    expect(find.text('Bánh Mì Phượng'), findsOneWidget);
    expect(find.text('Hải Châu, Đà Nẵng'), findsNWidgets(2));
  });

  testWidgets('Explore shows an honest empty state with no places', (
    tester,
  ) async {
    await pumpApp(tester, await testOverrides());
    expect(find.text('Chưa có địa điểm nào'), findsOneWidget);
  });

  testWidgets('signed-out Profile offers sign-in; login lands on Profile', (
    tester,
  ) async {
    await pumpApp(tester, await testOverrides());
    await tester.tap(find.text('Cá nhân'));
    await tester.pumpAndSettle();
    expect(find.text('Đăng nhập'), findsWidgets);

    await tester.tap(find.widgetWithText(FilledButton, 'Đăng nhập'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email'),
      'lan@example.com',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Mật khẩu'),
      'wrongpass1',
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Đăng nhập'));
    await tester.pumpAndSettle();
    expect(find.text('Email hoặc mật khẩu không đúng.'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Mật khẩu'),
      'travel2026',
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Đăng nhập'));
    await tester.pumpAndSettle();
    expect(find.text('Lan Phạm'), findsOneWidget);
    expect(find.text('lan@example.com'), findsOneWidget);
  });

  testWidgets('restores a stored session at startup', (tester) async {
    final tokens = FakeTokenStore(
      const AuthTokens(accessToken: 'a', refreshToken: 'r'),
    );
    await pumpApp(tester, await testOverrides(tokens: tokens));
    await tester.tap(find.text('Cá nhân'));
    await tester.pumpAndSettle();
    expect(find.text('Lan Phạm'), findsOneWidget);
    expect(find.text('Xoá tài khoản'), findsOneWidget);

    await tester.ensureVisible(find.text('Đăng xuất'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Đăng xuất'));
    await tester.pumpAndSettle();
    expect(tokens.current, isNull);
    expect(find.text('Tạo tài khoản'), findsOneWidget);
  });

  testWidgets('Explore feed tab shows ranked reviews and top reviewers', (
    tester,
  ) async {
    await pumpApp(
      tester,
      await testOverrides(
        reviews: FakeReviewsRepository(reviews: [review('r1', likes: 5)]),
      ),
    );
    await tester.tap(find.text('Bảng tin'));
    await tester.pumpAndSettle();
    expect(find.text('Reviewer nổi bật'), findsOneWidget);
    expect(find.text('64 điểm'), findsOneWidget);
    expect(find.text('Cộng Cà Phê · Hà Nội'), findsOneWidget);

    await tester.tap(find.text('Đang theo dõi'));
    await tester.pumpAndSettle();
    expect(find.text('Bảng tin của bạn'), findsOneWidget); // signed out
  });

  testWidgets('review detail → place detail navigation does not crash', (
    tester,
  ) async {
    // Regression: pushing a tab-branch route from a root-level route caused
    // a duplicate navigator key assertion.
    await pumpApp(
      tester,
      await testOverrides(
        reviews: FakeReviewsRepository(reviews: [review('r1')]),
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
      ),
    );
    await tester.tap(find.text('Bảng tin'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cộng Cà Phê · Hà Nội'));
    await tester.pumpAndSettle();
    expect(find.text('Review'), findsWidgets); // review detail app bar
    await tester.tap(find.text('Cộng Cà Phê · Hà Nội'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('Cộng Cà Phê'), findsWidgets);
    expect(find.text('Chưa có đánh giá'), findsOneWidget);
  });
}
