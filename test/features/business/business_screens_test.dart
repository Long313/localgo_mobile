import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:localgo/app/router/app_routes.dart';
import 'package:localgo/core/network/api_exception.dart';
import 'package:localgo/core/storage/token_store.dart';
import 'package:localgo/core/widgets/skeleton.dart';
import 'package:localgo/features/business/data/business_models.dart';
import 'package:localgo/features/business/presentation/business_home_screen.dart';
import 'package:localgo/features/business/presentation/business_reviews_screen.dart';
import 'package:localgo/features/business/presentation/claim_place_screen.dart';
import 'package:localgo/features/business/presentation/edit_managed_place_screen.dart';
import 'package:localgo/features/business/presentation/managed_place_screen.dart';
import 'package:localgo/features/business/presentation/promotions_screen.dart';
import 'package:localgo/features/business/presentation/widgets/sponsored_places_strip.dart';
import 'package:localgo/features/places/data/place_models.dart';
import 'package:localgo/features/places/presentation/place_detail_screen.dart';
import 'package:localgo/features/reviews/data/review_models.dart';
import 'package:localgo/features/reviews/presentation/widgets/review_card.dart';

import '../../helpers/fakes.dart';

FakeTokenStore _signedIn() =>
    FakeTokenStore(const AuthTokens(accessToken: 'a', refreshToken: 'r'));

/// The screen's own (first) scrollable — forms also contain text scrollables.
final _mainList = find.byType(Scrollable).first;

const _networkError = ApiException(code: 'NETWORK_ERROR', message: 'x');

/// Pumps [screen] as the first route of a small router (so screens can
/// push/pop). Routes in [extra] are reachable too.
Future<void> _pump(
  WidgetTester tester,
  Widget screen, {
  FakeBusinessRepository? business,
  FakePlacesRepository? places,
  FakeReviewsRepository? reviews,
  bool settle = true,
}) async {
  usePhoneScreen(tester);
  final router = GoRouter(
    initialLocation: '/home',
    routes: [
      GoRoute(path: '/home', builder: (_, _) => const Text('home')),
      GoRoute(path: '/screen', builder: (_, _) => screen),
      GoRoute(
        path: AppRoutes.business,
        builder: (_, _) => const Text('business-home'),
      ),
      GoRoute(
        path: '/business/places/:id',
        builder: (_, state) => Text('managed:${state.pathParameters['id']}'),
        routes: [
          GoRoute(path: 'reviews', builder: (_, _) => const Text('inbox')),
        ],
      ),
      GoRoute(
        path: '/places/:id',
        builder: (_, state) => Text('place:${state.pathParameters['id']}'),
        routes: [
          GoRoute(path: 'claim', builder: (_, _) => const Text('claim-form')),
        ],
      ),
    ],
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: await testOverrides(
        tokens: _signedIn(),
        business: business,
        places: places,
        reviews: reviews,
      ),
      child: MaterialApp.router(routerConfig: router),
    ),
  );
  unawaited(router.push('/screen'));
  if (settle) {
    await tester.pumpAndSettle();
  } else {
    await tester.pump();
  }
}

PlaceDetail _detail({
  bool verified = false,
  bool mine = false,
  List<OpeningHours> hours = const [],
  String? phone = '0905 123 456',
}) => PlaceDetail(
  summary: place('p1', 'Cộng Cà Phê'),
  description: 'Cà phê muối',
  phone: phone,
  website: null,
  status: 'published',
  images: const [],
  hours: hours,
  isVerifiedBusiness: verified,
  managedByMe: mine,
);

/// PromotionsScreen with a fake URL opener (payment checkout page).
Future<void> _pumpWithUrls(
  WidgetTester tester,
  FakeBusinessRepository repo,
  FakeUrlOpener urls,
) async {
  usePhoneScreen(tester);
  final router = GoRouter(
    initialLocation: '/screen',
    routes: [
      GoRoute(
        path: '/screen',
        builder: (_, _) => const PromotionsScreen(placeId: 'p1'),
      ),
    ],
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: await testOverrides(
        tokens: _signedIn(),
        business: repo,
        urls: urls,
      ),
      child: MaterialApp.router(routerConfig: router),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  group('BusinessHomeScreen', () {
    testWidgets('shows a skeleton while loading', (tester) async {
      await _pump(tester, const BusinessHomeScreen(), settle: false);
      expect(find.byType(SkeletonBox), findsWidgets);
      await tester.pumpAndSettle();
    });

    testWidgets('empty state explains how to claim', (tester) async {
      await _pump(tester, const BusinessHomeScreen());
      expect(find.text('Bạn chưa quản lý địa điểm nào'), findsOneWidget);
    });

    testWidgets('error state retries', (tester) async {
      final repo = FakeBusinessRepository(error: _networkError);
      await _pump(tester, const BusinessHomeScreen(), business: repo);
      expect(find.text('Thử lại'), findsOneWidget);
      repo.error = null;
      await tester.tap(find.text('Thử lại'));
      await tester.pumpAndSettle();
      expect(find.text('Bạn chưa quản lý địa điểm nào'), findsOneWidget);
    });

    testWidgets('lists managed places and claims; withdraws a pending claim', (
      tester,
    ) async {
      final repo = FakeBusinessRepository(
        managed: [
          managedPlace(
            'p1',
            'Cộng Cà Phê',
            unreplied: 2,
            sponsoredUntil: '2026-12-07',
          ),
        ],
        claims: [
          claim('k1', placeName: 'Bánh Xèo Bà Dưỡng'),
          claim(
            'k2',
            status: 'rejected',
            decisionNote: 'Không liên lạc được',
            placeName: 'Quán Cũ',
          ),
        ],
      );
      await _pump(tester, const BusinessHomeScreen(), business: repo);
      expect(find.text('Cộng Cà Phê'), findsOneWidget);
      expect(find.text('2 review chưa trả lời'), findsOneWidget);
      expect(find.text('Được tài trợ'), findsOneWidget);
      expect(find.text('Chờ duyệt'), findsOneWidget);
      expect(find.text('Bị từ chối'), findsOneWidget);
      expect(
        find.text('Phản hồi từ LocalGo: Không liên lạc được'),
        findsOneWidget,
      );

      await tester.tap(find.text('Rút yêu cầu'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Rút yêu cầu'));
      await tester.pumpAndSettle();
      expect(repo.cancelledClaims, ['k1']);

      await tester.tap(find.text('Cộng Cà Phê'));
      await tester.pumpAndSettle();
      expect(find.text('managed:p1'), findsOneWidget);
    });
  });

  group('ClaimPlaceScreen', () {
    testWidgets('validates, submits and opens the business area', (
      tester,
    ) async {
      final repo = FakeBusinessRepository();
      await _pump(
        tester,
        const ClaimPlaceScreen(placeId: 'p1', placeName: 'Cộng Cà Phê'),
        business: repo,
      );
      // business name is pre-filled from the place
      expect(find.widgetWithText(TextFormField, 'Cộng Cà Phê'), findsOneWidget);
      await tester.tap(find.text('Gửi yêu cầu xác minh'));
      await tester.pumpAndSettle();
      expect(find.text('Tối thiểu 2 ký tự'), findsOneWidget); // position
      expect(find.text('Số điện thoại không được để trống'), findsOneWidget);
      expect(repo.createdClaims, isEmpty);

      await tester.enterText(
        find.widgetWithText(TextFormField, 'Vai trò của bạn'),
        'Chủ quán',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Số điện thoại doanh nghiệp'),
        'gọi tôi',
      );
      await tester.tap(find.text('Gửi yêu cầu xác minh'));
      await tester.pumpAndSettle();
      expect(find.text('Số điện thoại không hợp lệ'), findsOneWidget);

      await tester.enterText(
        find.widgetWithText(TextFormField, 'Số điện thoại doanh nghiệp'),
        '0905 123 456',
      );
      await tester.tap(find.text('Gửi yêu cầu xác minh'));
      await tester.pumpAndSettle();
      expect(repo.createdClaims.single.toJson(), {
        'placeId': 'p1',
        'businessName': 'Cộng Cà Phê',
        'position': 'Chủ quán',
        'contactPhone': '0905 123 456',
      });
      expect(find.text('business-home'), findsOneWidget);
    });

    testWidgets('shows the server error', (tester) async {
      final repo = FakeBusinessRepository(
        error: const ApiException(
          code: 'PLACE_ALREADY_MANAGED',
          message: 'x',
          statusCode: 409,
        ),
      );
      await _pump(
        tester,
        const ClaimPlaceScreen(placeId: 'p1', placeName: 'Cộng Cà Phê'),
        business: repo,
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Vai trò của bạn'),
        'Chủ quán',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Số điện thoại doanh nghiệp'),
        '0905 123 456',
      );
      await tester.tap(find.text('Gửi yêu cầu xác minh'));
      await tester.pumpAndSettle();
      expect(
        find.text('Địa điểm này đã có doanh nghiệp quản lý.'),
        findsOneWidget,
      );
      expect(find.text('business-home'), findsNothing);
    });
  });

  group('ManagedPlaceScreen', () {
    testWidgets('shows stats, switches period, opens the inbox', (
      tester,
    ) async {
      final repo = FakeBusinessRepository();
      await _pump(
        tester,
        const ManagedPlaceScreen(placeId: 'p1'),
        business: repo,
        places: FakePlacesRepository(detailResult: _detail(mine: true)),
      );
      expect(find.text('Cộng Cà Phê'), findsOneWidget); // app bar
      expect(find.text('Lượt xem'), findsOneWidget);
      expect(find.text('12'), findsOneWidget);
      expect(find.text('4.5'), findsOneWidget);
      expect(repo.analyticsDays, [30]);
      await tester.scrollUntilVisible(
        find.text('2 review chưa trả lời'),
        200,
        scrollable: _mainList,
      );

      await tester.scrollUntilVisible(
        find.text('7 ngày'),
        -200,
        scrollable: _mainList,
      );
      await tester.tap(find.text('7 ngày'));
      await tester.pumpAndSettle();
      expect(repo.analyticsDays, [30, 7]);

      await tester.scrollUntilVisible(
        find.text('Trả lời review'),
        200,
        scrollable: _mainList,
      );
      await tester.tap(find.text('Trả lời review'));
      await tester.pumpAndSettle();
      expect(find.text('inbox'), findsOneWidget);
    });

    testWidgets('empty period and error state', (tester) async {
      final repo = FakeBusinessRepository(
        analyticsResult: analytics0(30, views: 0),
      );
      await _pump(
        tester,
        const ManagedPlaceScreen(placeId: 'p1'),
        business: repo,
        places: FakePlacesRepository(detailResult: _detail(mine: true)),
      );
      expect(
        find.text('Chưa có lượt xem trong giai đoạn này.'),
        findsOneWidget,
      );

      repo.error = _networkError;
      await tester.tap(find.text('90 ngày'));
      await tester.pumpAndSettle();
      expect(find.text('Thử lại'), findsOneWidget);
    });
  });

  group('BusinessReviewsScreen', () {
    testWidgets('replies to an unreplied review; it leaves the inbox', (
      tester,
    ) async {
      final repo = FakeBusinessRepository(inbox: [review('r1')]);
      await _pump(
        tester,
        const BusinessReviewsScreen(placeId: 'p1'),
        business: repo,
      );
      expect(repo.inboxFilters, [true]);
      await tester.tap(find.text('Trả lời'));
      await tester.pumpAndSettle();
      expect(find.text('Đăng phản hồi'), findsOneWidget);
      await tester.enterText(find.byType(TextField), 'Cảm ơn bạn đã ghé!');
      await tester.pump();
      await tester.tap(find.text('Đăng phản hồi'));
      await tester.pumpAndSettle();
      expect(repo.replies, {'r1': 'Cảm ơn bạn đã ghé!'});
      expect(find.text('Đã trả lời hết review'), findsOneWidget);
    });

    testWidgets('all tab shows existing replies and deletes one', (
      tester,
    ) async {
      final now = DateTime.now();
      final repo = FakeBusinessRepository(
        inbox: [
          review(
            'r1',
            ownerReply: OwnerReply(
              content: 'Hẹn gặp lại bạn!',
              createdAt: now,
              updatedAt: now,
            ),
          ),
        ],
      );
      await _pump(
        tester,
        const BusinessReviewsScreen(placeId: 'p1'),
        business: repo,
      );
      expect(find.text('Đã trả lời hết review'), findsOneWidget); // empty state
      await tester.tap(find.text('Tất cả'));
      await tester.pumpAndSettle();
      expect(find.text('Phản hồi từ chủ địa điểm'), findsOneWidget);
      expect(find.text('Hẹn gặp lại bạn!'), findsOneWidget);
      expect(find.text('Sửa phản hồi'), findsOneWidget);

      await tester.tap(find.text('Xoá phản hồi'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Xoá'));
      await tester.pumpAndSettle();
      expect(repo.deletedReplies, ['r1']);
      expect(find.text('Hẹn gặp lại bạn!'), findsNothing);
      expect(find.text('Trả lời'), findsOneWidget);
    });

    testWidgets('error state', (tester) async {
      await _pump(
        tester,
        const BusinessReviewsScreen(placeId: 'p1'),
        business: FakeBusinessRepository(error: _networkError),
      );
      expect(find.text('Thử lại'), findsOneWidget);
    });
  });

  group('PromotionsScreen', () {
    testWidgets('empty state, then requests a package', (tester) async {
      final repo = FakeBusinessRepository();
      await _pump(
        tester,
        const PromotionsScreen(placeId: 'p1'),
        business: repo,
      );
      expect(find.text('Chưa có chiến dịch nào'), findsOneWidget);
      expect(find.text('Được tài trợ'), findsOneWidget); // explainer label

      repo.promotionList = [promotion('n1')];
      await tester.tap(find.text('Đăng ký quảng bá'));
      await tester.pumpAndSettle();
      final submit = find.widgetWithText(FilledButton, 'Gửi yêu cầu');
      expect(tester.widget<FilledButton>(submit).onPressed, isNull);
      await tester.tap(find.text('Nổi bật 30 ngày'));
      await tester.pumpAndSettle();
      await tester.tap(submit);
      await tester.pumpAndSettle();
      expect(repo.requested.single.$1, 'spotlight_30d');
      expect(repo.requested.single.$2, matches(RegExp(r'^\d{4}-\d{2}-\d{2}$')));
      expect(find.text('Nổi bật 7 ngày'), findsOneWidget); // reloaded list
    });

    testWidgets('lists campaigns and stops a running one', (tester) async {
      final repo = FakeBusinessRepository(
        promotionList: [
          promotion('a', status: 'approved', running: true),
          promotion('b', status: 'rejected'),
        ],
      );
      await _pump(
        tester,
        const PromotionsScreen(placeId: 'p1'),
        business: repo,
      );
      expect(find.text('Đang chạy'), findsOneWidget);
      expect(find.text('Bị từ chối'), findsOneWidget);
      expect(find.text('Huỷ yêu cầu'), findsNothing); // rejected: no action
      await tester.tap(find.text('Dừng chiến dịch'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Đồng ý'));
      await tester.pumpAndSettle();
      expect(repo.cancelledPromotions, ['a']);
    });

    testWidgets('shows package prices', (tester) async {
      await _pump(tester, const PromotionsScreen(placeId: 'p1'));
      await tester.tap(find.text('Đăng ký quảng bá'));
      await tester.pumpAndSettle();
      expect(find.text('7 ngày · 99.000 ₫'), findsOneWidget);
      expect(find.text('30 ngày · 349.000 ₫'), findsOneWidget);
    });

    testWidgets('pays an approved campaign and confirms on return', (
      tester,
    ) async {
      final repo = FakeBusinessRepository(
        promotionList: [
          promotion('a', status: 'approved', awaitingPayment: true),
        ],
      );
      final urls = FakeUrlOpener();
      await _pumpWithUrls(tester, repo, urls);
      expect(find.text('Chờ thanh toán'), findsOneWidget);
      await tester.tap(find.text('Thanh toán 99.000 ₫'));
      await tester.pumpAndSettle();
      expect(repo.startedPayments, ['a']);
      expect(urls.opened.single.toString(), 'https://pay.payos.vn/web/abc');

      // back from the banking app: paid
      repo
        ..currentPayment = payment0(status: 'paid')
        ..promotionList = [
          promotion(
            'a',
            status: 'approved',
            running: true,
            paidAt: DateTime(2026, 12, 6),
          ),
        ];
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pumpAndSettle();
      expect(repo.checkedPayments, ['a']);
      expect(
        find.text('Đã nhận thanh toán. Chiến dịch chạy theo lịch đã đăng ký.'),
        findsOneWidget,
      );
      expect(find.text('Đang chạy'), findsOneWidget);
      expect(find.text('Đã thanh toán 06/12/2026'), findsOneWidget);
      expect(find.textContaining('Thanh toán 99.000'), findsNothing);
    });

    testWidgets('check again while unpaid; link that cannot open', (
      tester,
    ) async {
      final repo = FakeBusinessRepository(
        promotionList: [
          promotion('a', status: 'approved', awaitingPayment: true),
        ],
      );
      await _pumpWithUrls(tester, repo, FakeUrlOpener(succeeds: false));
      await tester.tap(find.text('Đã thanh toán? Kiểm tra lại'));
      await tester.pumpAndSettle();
      expect(find.text('Chưa có giao dịch nào.'), findsOneWidget);
      await tester.tap(find.text('Thanh toán 99.000 ₫'));
      await tester.pumpAndSettle();
      expect(find.text('Không mở được trang thanh toán.'), findsOneWidget);
    });

    testWidgets('error state', (tester) async {
      await _pump(
        tester,
        const PromotionsScreen(placeId: 'p1'),
        business: FakeBusinessRepository(error: _networkError),
      );
      expect(find.text('Thử lại'), findsOneWidget);
    });
  });

  group('EditManagedPlaceScreen', () {
    testWidgets('saves info; hours are only sent when changed', (tester) async {
      final repo = FakeBusinessRepository();
      await _pump(
        tester,
        const EditManagedPlaceScreen(placeId: 'p1'),
        business: repo,
        places: FakePlacesRepository(
          detailResult: _detail(
            mine: true,
            hours: const [
              OpeningHours(dayOfWeek: 1, opensAt: '07:00', closesAt: '22:00'),
            ],
          ),
        ),
      );
      expect(find.text('07:00'), findsOneWidget);
      await tester.enterText(
        find.widgetWithText(TextFormField, '0905 123 456'),
        '',
      );
      await tester.scrollUntilVisible(
        find.text('Lưu thay đổi'),
        300,
        scrollable: _mainList,
      );
      await tester.tap(find.text('Lưu thay đổi'));
      await tester.pumpAndSettle();
      final sent = repo.updates.single.toJson();
      expect(sent['description'], 'Cà phê muối');
      expect(sent['phone'], isNull);
      expect(sent.containsKey('hours'), isFalse);
      expect(find.text('home'), findsOneWidget); // popped
    });

    testWidgets('turning a day on sends the full week', (tester) async {
      final repo = FakeBusinessRepository();
      await _pump(
        tester,
        const EditManagedPlaceScreen(placeId: 'p1'),
        business: repo,
        places: FakePlacesRepository(detailResult: _detail(mine: true)),
      );
      await tester.scrollUntilVisible(
        find.text('CN'),
        300,
        scrollable: _mainList,
      );
      await tester.tap(find.byType(Switch).last); // Sunday on
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text('Lưu thay đổi'),
        300,
        scrollable: _mainList,
      );
      await tester.tap(find.text('Lưu thay đổi'));
      await tester.pumpAndSettle();
      final hours = repo.updates.single.hours!;
      expect(hours.single.dayOfWeek, 7);
      expect(hours.single.opensAt, '08:00');
    });

    testWidgets('validates website', (tester) async {
      final repo = FakeBusinessRepository();
      await _pump(
        tester,
        const EditManagedPlaceScreen(placeId: 'p1'),
        business: repo,
        places: FakePlacesRepository(detailResult: _detail(mine: true)),
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Website'),
        'example.com',
      );
      await tester.scrollUntilVisible(
        find.text('Lưu thay đổi'),
        300,
        scrollable: _mainList,
      );
      await tester.tap(find.text('Lưu thay đổi'));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text('Website phải bắt đầu bằng http:// hoặc https://'),
        -300,
        scrollable: _mainList,
      );
      expect(repo.updates, isEmpty);
    });
  });

  group('public surfaces', () {
    testWidgets('sponsored strip is labelled and hidden when empty', (
      tester,
    ) async {
      final repo = FakeBusinessRepository(
        sponsoredList: [
          SponsoredPlace(
            campaignId: 'c1',
            place: place('p9', 'Bánh Mì Phượng'),
            sponsoredUntil: '2026-12-07',
          ),
        ],
      );
      await _pump(
        tester,
        const Scaffold(body: SponsoredPlacesStrip()),
        business: repo,
      );
      expect(find.text('Gợi ý nổi bật'), findsOneWidget);
      expect(find.text('Được tài trợ'), findsNWidgets(2)); // header + card
      await tester.tap(find.text('Bánh Mì Phượng'));
      await tester.pumpAndSettle();
      expect(find.text('place:p9'), findsOneWidget);
    });

    testWidgets(
      'sponsored strip renders nothing without campaigns or on error',
      (tester) async {
        await _pump(
          tester,
          const Scaffold(body: SponsoredPlacesStrip()),
          business: FakeBusinessRepository(error: _networkError),
        );
        expect(find.text('Gợi ý nổi bật'), findsNothing);
      },
    );

    testWidgets('place detail: claim CTA for unmanaged places', (tester) async {
      await _pump(
        tester,
        const PlaceDetailScreen(placeId: 'p1'),
        places: FakePlacesRepository(detailResult: _detail()),
      );
      expect(find.text('Doanh nghiệp đã xác minh'), findsNothing);
      await tester.scrollUntilVisible(
        find.text('Bạn là chủ địa điểm này?'),
        300,
        scrollable: _mainList,
      );
      expect(find.text('Viết review'), findsOneWidget);
      await tester.tap(find.text('Bạn là chủ địa điểm này?'));
      await tester.pumpAndSettle();
      expect(find.text('claim-form'), findsOneWidget);
    });

    testWidgets('place detail: verified badge, manage button for managers', (
      tester,
    ) async {
      await _pump(
        tester,
        const PlaceDetailScreen(placeId: 'p1'),
        places: FakePlacesRepository(
          detailResult: _detail(verified: true, mine: true),
        ),
      );
      expect(find.text('Doanh nghiệp đã xác minh'), findsOneWidget);
      expect(find.text('Bạn là chủ địa điểm này?'), findsNothing);
      await tester.scrollUntilVisible(
        find.text('Quản lý địa điểm'),
        300,
        scrollable: _mainList,
      );
      expect(find.text('Review'), findsOneWidget); // section is built…
      expect(find.text('Viết review'), findsNothing); // managers can't review
      await tester.tap(find.text('Quản lý địa điểm'));
      await tester.pumpAndSettle();
      expect(find.text('managed:p1'), findsOneWidget);
    });

    testWidgets('verified place managed by someone else shows no CTA', (
      tester,
    ) async {
      await _pump(
        tester,
        const PlaceDetailScreen(placeId: 'p1'),
        places: FakePlacesRepository(detailResult: _detail(verified: true)),
      );
      await tester.scrollUntilVisible(
        find.text('Cà phê muối'),
        300,
        scrollable: _mainList,
      );
      await tester.drag(find.byType(CustomScrollView), const Offset(0, -2000));
      await tester.pumpAndSettle();
      expect(find.text('Bạn là chủ địa điểm này?'), findsNothing);
      expect(find.text('Quản lý địa điểm'), findsNothing);
    });

    testWidgets('review card shows the owner reply', (tester) async {
      final now = DateTime.now();
      await _pump(
        tester,
        Scaffold(
          body: ReviewCard(
            review: review(
              'r1',
              ownerReply: OwnerReply(
                content: 'Cảm ơn bạn!',
                createdAt: now,
                updatedAt: now,
              ),
            ),
          ),
        ),
      );
      expect(find.text('Phản hồi từ chủ địa điểm'), findsOneWidget);
      expect(find.text('Cảm ơn bạn!'), findsOneWidget);
    });
  });
}
