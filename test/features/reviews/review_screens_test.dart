import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:localgo/core/storage/token_store.dart';
import 'package:localgo/features/reviews/data/review_models.dart';
import 'package:localgo/features/reviews/presentation/review_detail_screen.dart';
import 'package:localgo/features/reviews/presentation/review_editor_screen.dart';

import '../../helpers/fakes.dart';

Future<void> pump(
  WidgetTester tester,
  Widget screen,
  List<Override> overrides,
) async {
  usePhoneScreen(tester);
  await tester.pumpWidget(
    ProviderScope(
      overrides: overrides,
      child: MaterialApp(home: screen),
    ),
  );
  await tester.pumpAndSettle();
}

FakeTokenStore signedIn() =>
    FakeTokenStore(const AuthTokens(accessToken: 'a', refreshToken: 'r'));

void main() {
  group('ReviewDetailScreen', () {
    testWidgets('shows author badge, place, content, tags and visit date', (
      tester,
    ) async {
      final repo = FakeReviewsRepository(reviews: [review('r1', likes: 3)]);
      await pump(
        tester,
        const ReviewDetailScreen(reviewId: 'r1'),
        await testOverrides(reviews: repo),
      );
      expect(find.text('Minh Anh'), findsOneWidget);
      expect(find.text('Local Expert'), findsOneWidget);
      expect(find.text('Cộng Cà Phê · Hà Nội'), findsOneWidget);
      expect(find.text('Hẹn hò'), findsOneWidget);
      expect(find.text('Ghé thăm 20/11/2026'), findsOneWidget);
      expect(find.text('3 lượt thích'), findsOneWidget);
      expect(
        find.text('Chưa có bình luận. Hãy là người đầu tiên!'),
        findsOneWidget,
      );
      expect(find.text('Đăng nhập để bình luận'), findsOneWidget);
      // Regression: the bottom comment bar must span the full width.
      final bar = find
          .ancestor(
            of: find.text('Đăng nhập để bình luận'),
            matching: find.byType(Container),
          )
          .first;
      expect(tester.getSize(bar).width, 360);
    });

    testWidgets('like is optimistic', (tester) async {
      final ok = FakeReviewsRepository(reviews: [review('r1', likes: 3)]);
      await pump(
        tester,
        const ReviewDetailScreen(reviewId: 'r1'),
        await testOverrides(reviews: ok, tokens: signedIn()),
      );
      await tester.tap(find.byTooltip('Thích'));
      await tester.pumpAndSettle();
      expect(find.text('4 lượt thích'), findsOneWidget);
      expect(find.byTooltip('Bỏ thích'), findsOneWidget);
      expect(ok.likeCalls, [true]);
    });

    testWidgets('like reverts and explains when the request fails', (
      tester,
    ) async {
      final failing = FakeReviewsRepository(
        reviews: [review('r1', likes: 3)],
        failLike: true,
      );
      await pump(
        tester,
        const ReviewDetailScreen(reviewId: 'r1'),
        await testOverrides(reviews: failing, tokens: signedIn()),
      );
      await tester.tap(find.byTooltip('Thích'));
      await tester.pumpAndSettle();
      expect(find.text('3 lượt thích'), findsOneWidget);
      expect(
        find.text('Không thể kết nối máy chủ. Kiểm tra kết nối mạng.'),
        findsOneWidget,
      );
    });

    testWidgets('signed-in user can comment; count goes up', (tester) async {
      final repo = FakeReviewsRepository(reviews: [review('r1')]);
      await pump(
        tester,
        const ReviewDetailScreen(reviewId: 'r1'),
        await testOverrides(reviews: repo, tokens: signedIn()),
      );
      await tester.enterText(find.byType(TextField), 'Cảm ơn bạn!');
      await tester.tap(find.byTooltip('Gửi bình luận'));
      await tester.pumpAndSettle();
      expect(repo.addedComments, ['Cảm ơn bạn!']);
      expect(find.text('Cảm ơn bạn!'), findsOneWidget);
      expect(find.text('Bình luận (1)'), findsOneWidget);
    });
  });

  group('ReviewEditorScreen', () {
    testWidgets('validates rating and content length before submitting', (
      tester,
    ) async {
      final repo = FakeReviewsRepository();
      await pump(
        tester,
        const ReviewEditorScreen(placeId: 'p1', placeName: 'Cộng Cà Phê'),
        await testOverrides(reviews: repo, tokens: signedIn()),
      );
      expect(find.text('Cộng Cà Phê'), findsOneWidget);
      await tester.tap(find.text('Đăng'));
      await tester.pumpAndSettle();
      expect(find.text('Hãy chấm điểm từ 1 đến 5 sao'), findsOneWidget);

      await tester.tap(find.byTooltip('4 sao'));
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Trải nghiệm của bạn'),
        'Ngon',
      );
      await tester.tap(find.text('Đăng'));
      await tester.pumpAndSettle();
      expect(find.text('Nội dung tối thiểu 20 ký tự'), findsWidgets);
      expect(repo.created, isEmpty);
    });

    testWidgets('submits rating, content and selected tags, then opens it', (
      tester,
    ) async {
      final repo = FakeReviewsRepository(reviews: [review('new')]);
      usePhoneScreen(tester);
      final router = GoRouter(
        initialLocation: '/editor',
        routes: [
          GoRoute(
            path: '/editor',
            builder: (_, _) => const ReviewEditorScreen(
              placeId: 'p1',
              placeName: 'Cộng Cà Phê',
            ),
          ),
          GoRoute(
            path: '/reviews/:id',
            builder: (_, state) => Text('detail ${state.pathParameters['id']}'),
          ),
        ],
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: await testOverrides(reviews: repo, tokens: signedIn()),
          child: MaterialApp.router(routerConfig: router),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('5 sao'));
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Trải nghiệm của bạn'),
        'Cà phê trứng béo ngậy, không gian ấm cúng.',
      );
      // Let the focused text field's "scroll caret into view" animation finish
      // first, otherwise it scrolls the chip back off-screen.
      await tester.pumpAndSettle();
      final chip = find.widgetWithText(FilterChip, 'Yên tĩnh');
      await tester.ensureVisible(chip);
      await tester.pumpAndSettle();
      await tester.tap(chip);
      await tester.tap(find.text('Đăng'));
      await tester.pumpAndSettle();
      expect(repo.created, hasLength(1));
      final ReviewDraft draft = repo.created.single;
      expect(draft.rating, 5);
      expect(draft.content, 'Cà phê trứng béo ngậy, không gian ấm cúng.');
      expect(draft.tagIds, ['t2']);
      expect(find.text('detail new'), findsOneWidget);
    });
  });
}
