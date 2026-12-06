import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:localgo/app/router/app_routes.dart';
import 'package:localgo/core/network/api_exception.dart';
import 'package:localgo/core/storage/token_store.dart';
import 'package:localgo/features/auth/data/me.dart';
import 'package:localgo/features/profile/presentation/delete_account_screen.dart';

import '../../helpers/fakes.dart';

const _googleUser = Me(
  id: 'u1',
  email: 'lan@gmail.com',
  role: 'user',
  emailVerified: true,
  hasPassword: false,
  profile: Profile(displayName: 'Lan'),
);

Future<(FakeAuthRepository, FakeTokenStore)> _pump(
  WidgetTester tester, {
  Me user = testMe,
  ApiException? error,
}) async {
  usePhoneScreen(tester);
  late FakeAuthRepository repo;
  final tokens = FakeTokenStore(
    const AuthTokens(accessToken: 'a', refreshToken: 'r'),
  );
  final router = GoRouter(
    initialLocation: '/d',
    routes: [
      GoRoute(path: '/d', builder: (_, _) => const DeleteAccountScreen()),
      GoRoute(
        path: AppRoutes.profile,
        builder: (_, _) => const Scaffold(body: Text('profile')),
      ),
    ],
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: await testOverrides(
        tokens: tokens,
        auth: (store) =>
            repo = FakeAuthRepository(store, user: user)..deleteError = error,
      ),
      child: MaterialApp.router(routerConfig: router),
    ),
  );
  await tester.pumpAndSettle();
  return (repo, tokens);
}

Future<void> _submit(WidgetTester tester) async {
  await tester.ensureVisible(find.text('Xoá vĩnh viễn'));
  await tester.tap(find.text('Xoá vĩnh viễn'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('password account: requires the password, deletes, signs out', (
    tester,
  ) async {
    final (repo, tokens) = await _pump(tester);
    expect(
      find.textContaining('lan@example.com sẽ bị xoá vĩnh viễn'),
      findsOneWidget,
    );
    await _submit(tester);
    expect(find.text('Vui lòng nhập mật khẩu'), findsOneWidget);
    expect(repo.deletions, isEmpty);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Mật khẩu'),
      'travel2026',
    );
    await _submit(tester);
    expect(repo.deletions, ['travel2026']);
    expect(tokens.current, isNull);
    expect(find.text('profile'), findsOneWidget);
    expect(find.text('Đã xoá tài khoản'), findsOneWidget);
  });

  testWidgets('wrong password shows the server error and keeps the account', (
    tester,
  ) async {
    final (repo, tokens) = await _pump(
      tester,
      error: const ApiException(
        code: 'INVALID_PASSWORD',
        message: 'x',
        statusCode: 400,
      ),
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Mật khẩu'),
      'nope',
    );
    await _submit(tester);
    expect(find.text('Mật khẩu không đúng.'), findsOneWidget);
    expect(tokens.current, isNotNull);
    expect(find.text('profile'), findsNothing);
    expect(repo.deletions, ['nope']);
  });

  testWidgets('Google account confirms by retyping the email', (tester) async {
    final (repo, _) = await _pump(tester, user: _googleUser);
    expect(find.widgetWithText(TextFormField, 'Mật khẩu'), findsNothing);
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email'),
      'other@gmail.com',
    );
    await _submit(tester);
    expect(find.text('Email không khớp'), findsOneWidget);
    expect(repo.deletions, isEmpty);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email'),
      ' LAN@gmail.com ',
    );
    await _submit(tester);
    expect(repo.deletions, [null]);
    expect(find.text('profile'), findsOneWidget);
  });
}
