import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:localgo/app/router/app_routes.dart';
import 'package:localgo/core/network/api_exception.dart';
import 'package:localgo/core/storage/token_store.dart';
import 'package:localgo/core/widgets/skeleton.dart';
import 'package:localgo/features/auth/application/auth_controller.dart';
import 'package:localgo/features/notifications/application/notifications_providers.dart';
import 'package:localgo/features/notifications/data/notification_models.dart';
import 'package:localgo/features/notifications/presentation/notifications_screen.dart';
import 'package:localgo/features/notifications/presentation/widgets/notification_bell.dart';

import '../../helpers/fakes.dart';

FakeTokenStore _signedIn() =>
    FakeTokenStore(const AuthTokens(accessToken: 'a', refreshToken: 'r'));

Future<void> _pump(
  WidgetTester tester,
  Widget screen, {
  FakeNotificationsRepository? repo,
  FakePushMessaging? push,
  bool signedIn = true,
  bool settle = true,
}) async {
  usePhoneScreen(tester);
  final router = GoRouter(
    initialLocation: '/screen',
    routes: [
      GoRoute(path: '/screen', builder: (_, _) => screen),
      GoRoute(
        path: AppRoutes.notifications,
        builder: (_, _) => const Text('inbox'),
      ),
      GoRoute(
        path: '/reviews/:id',
        builder: (_, s) => Text('review:${s.pathParameters['id']}'),
      ),
      GoRoute(
        path: '/users/:id',
        builder: (_, s) => Text('user:${s.pathParameters['id']}'),
      ),
    ],
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: await testOverrides(
        tokens: signedIn ? _signedIn() : FakeTokenStore(),
        notifications: repo,
        push: push,
      ),
      child: MaterialApp.router(routerConfig: router),
    ),
  );
  if (settle) await tester.pumpAndSettle();
}

void main() {
  group('AppNotification', () {
    test('parses and maps to a route', () {
      final n = AppNotification.fromJson({
        'id': 'n1',
        'type': 'new_follower',
        'title': 'Người theo dõi mới',
        'body': 'An đã bắt đầu theo dõi bạn.',
        'actor': {
          'id': 'u9',
          'displayName': 'An',
          'avatar': null,
          'isLocalExpert': false,
        },
        'reviewId': null,
        'placeId': null,
        'read': false,
        'createdAt': '2026-12-06T01:00:00.000Z',
      });
      expect(n.actor!.displayName, 'An');
      expect(n.route, '/users/u9');
      expect(n.markedRead().read, isTrue);

      String? route(String type, {String? review, String? place}) =>
          AppNotification.routeFor(
            type: type,
            reviewId: review,
            placeId: place,
          );
      expect(route('review_commented', review: 'r1'), '/reviews/r1');
      expect(route('review_liked'), isNull);
      expect(route('claim_rejected'), AppRoutes.business);
      expect(
        route('promotion_paid', place: 'p1'),
        AppRoutes.businessPromotions('p1'),
      );
      expect(route('something_new'), isNull);
    });
  });

  group('NotificationsScreen', () {
    testWidgets('skeleton while loading', (tester) async {
      await _pump(tester, const NotificationsScreen(), settle: false);
      expect(find.byType(SkeletonBox), findsWidgets);
      await tester.pumpAndSettle();
    });

    testWidgets('empty state', (tester) async {
      await _pump(tester, const NotificationsScreen());
      expect(find.text('Chưa có thông báo'), findsOneWidget);
      expect(find.byTooltip('Đánh dấu tất cả đã đọc'), findsNothing);
    });

    testWidgets('error state with retry', (tester) async {
      final repo = FakeNotificationsRepository(
        error: const ApiException(code: 'NETWORK_ERROR', message: 'x'),
      );
      await _pump(tester, const NotificationsScreen(), repo: repo);
      expect(find.text('Thử lại'), findsOneWidget);
      repo.error = null;
      await tester.tap(find.text('Thử lại'));
      await tester.pumpAndSettle();
      expect(find.text('Chưa có thông báo'), findsOneWidget);
    });

    testWidgets('tapping marks read and opens the review', (tester) async {
      final repo = FakeNotificationsRepository(
        items: [
          notification('n1'),
          notification(
            'n2',
            type: 'new_follower',
            read: true,
            reviewId: null,
            placeId: null,
          ),
        ],
      );
      await _pump(tester, const NotificationsScreen(), repo: repo);
      expect(find.text('Lượt thích mới'), findsNWidgets(2));
      expect(find.bySemanticsLabel(RegExp('^Chưa đọc')), findsOneWidget);
      await tester.tap(find.text('Lượt thích mới').first);
      await tester.pumpAndSettle();
      expect(find.text('review:r1'), findsOneWidget);
      expect(repo.readCalls, [
        ['n1'],
      ]);
    });

    testWidgets('marks everything read', (tester) async {
      final repo = FakeNotificationsRepository(
        items: [notification('n1'), notification('n2')],
      );
      await _pump(tester, const NotificationsScreen(), repo: repo);
      await tester.tap(find.byTooltip('Đánh dấu tất cả đã đọc'));
      await tester.pumpAndSettle();
      expect(repo.readCalls, [null]);
      expect(find.bySemanticsLabel(RegExp('^Chưa đọc')), findsNothing);
      expect(find.byTooltip('Đánh dấu tất cả đã đọc'), findsNothing);
    });

    testWidgets('no push banner when push is not configured', (tester) async {
      await _pump(tester, const NotificationsScreen());
      expect(find.text('Bật thông báo'), findsNothing);
    });

    testWidgets('push banner asks only on tap, then registers', (tester) async {
      final push = FakePushMessaging(available: true);
      final repo = FakeNotificationsRepository();
      await _pump(tester, const NotificationsScreen(), repo: repo, push: push);
      expect(push.prompts, 0);
      await tester.tap(find.text('Bật thông báo'));
      await tester.pumpAndSettle();
      expect(push.prompts, 1);
      expect(repo.registered, [('device-token-1', 'android')]);
      expect(find.text('Bật thông báo'), findsNothing);
    });

    testWidgets('denied prompt explains where to enable it', (tester) async {
      final push = FakePushMessaging(available: true, grant: false);
      await _pump(tester, const NotificationsScreen(), push: push);
      await tester.tap(find.text('Bật thông báo'));
      await tester.pumpAndSettle();
      expect(
        find.text('Bạn có thể bật thông báo trong Cài đặt của máy.'),
        findsOneWidget,
      );
    });
  });

  group('NotificationBell', () {
    Widget bar() =>
        Scaffold(appBar: AppBar(actions: const [NotificationBell()]));

    testWidgets('hidden when signed out', (tester) async {
      await _pump(tester, bar(), signedIn: false);
      expect(find.byType(IconButton), findsNothing);
    });

    testWidgets('shows the unread count and opens the inbox', (tester) async {
      final repo = FakeNotificationsRepository(
        items: [
          notification('n1'),
          notification('n2'),
          notification('n3', read: true),
        ],
      );
      await _pump(tester, bar(), repo: repo);
      expect(find.text('2'), findsOneWidget);
      await tester.tap(find.byTooltip('Thông báo (2 chưa đọc)'));
      await tester.pumpAndSettle();
      expect(find.text('inbox'), findsOneWidget);
    });
  });

  group('PushRegistration', () {
    test(
      'registers when signed in and allowed; drops the token on sign-out',
      () async {
        final push = FakePushMessaging(available: true, permitted: true);
        final repo = FakeNotificationsRepository(items: [notification('n1')]);
        final container = ProviderContainer(
          overrides: await testOverrides(
            tokens: _signedIn(),
            notifications: repo,
            push: push,
          ),
        );
        addTearDown(container.dispose);
        // Active like in the app, where LocalGoApp watches it.
        container.listen(pushRegistrationProvider, (_, _) {});
        await container.read(authControllerProvider.future);
        await pumpEventQueue();
        expect(repo.registered, [('device-token-1', 'android')]);

        // a rotated token is registered again
        push.currentToken = 'device-token-9';
        push.refreshCtl.add('device-token-9');
        await pumpEventQueue();
        expect(repo.registered.last, ('device-token-9', 'android'));

        // a foreground push refreshes the badge
        expect(await container.read(unreadCountProvider.future), 1);
        repo.items = [notification('n1'), notification('n2')];
        push.receivedCtl.add({'type': 'review_liked'});
        await pumpEventQueue();
        expect(await container.read(unreadCountProvider.future), 2);

        await container.read(authControllerProvider.notifier).logout();
        await pumpEventQueue();
        expect(push.deletedTokens, 1);
      },
    );

    test('never prompts and skips registration without permission', () async {
      final push = FakePushMessaging(available: true);
      final repo = FakeNotificationsRepository();
      final container = ProviderContainer(
        overrides: await testOverrides(
          tokens: _signedIn(),
          notifications: repo,
          push: push,
        ),
      );
      addTearDown(container.dispose);
      // Active like in the app, where LocalGoApp watches it.
      container.listen(pushRegistrationProvider, (_, _) {});
      await container.read(authControllerProvider.future);
      await pumpEventQueue();
      expect(push.prompts, 0);
      expect(repo.registered, isEmpty);
    });
  });
}
