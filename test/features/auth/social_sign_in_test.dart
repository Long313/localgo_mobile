import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:localgo/app/router/app_routes.dart';
import 'package:localgo/features/auth/data/social_sign_in.dart';
import 'package:localgo/features/auth/presentation/login_screen.dart';

import '../../helpers/fakes.dart';

Future<FakeTokenStore> _pump(
  WidgetTester tester,
  FakeSocialSignIn social,
) async {
  usePhoneScreen(tester);
  final tokens = FakeTokenStore();
  final router = GoRouter(
    initialLocation: AppRoutes.login,
    routes: [
      GoRoute(path: AppRoutes.login, builder: (_, _) => const LoginScreen()),
      GoRoute(
        path: AppRoutes.profile,
        builder: (_, _) => const Text('profile'),
      ),
    ],
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: await testOverrides(tokens: tokens, socialSignIn: social),
      child: MaterialApp.router(routerConfig: router),
    ),
  );
  await tester.pumpAndSettle();
  return tokens;
}

void main() {
  testWidgets('no buttons when nothing is configured', (tester) async {
    await _pump(tester, FakeSocialSignIn());
    expect(find.text('Tiếp tục với Google'), findsNothing);
    expect(find.text('Tiếp tục với Apple'), findsNothing);
    expect(find.text('Quên mật khẩu?'), findsOneWidget);
  });

  testWidgets('Google sign-in sends the token and opens the profile', (
    tester,
  ) async {
    final social = FakeSocialSignIn(
      google_: true,
      result: const SocialCredential(
        provider: 'google',
        idToken: 'tok',
        displayName: 'Lan',
      ),
    );
    final tokens = await _pump(tester, social);
    expect(find.text('Tiếp tục với Apple'), findsNothing);
    await tester.tap(find.text('Tiếp tục với Google'));
    await tester.pumpAndSettle();
    expect(social.calls, ['google']);
    expect(tokens.current, isNotNull);
    expect(find.text('profile'), findsOneWidget);
  });

  testWidgets('cancelling Apple sign-in stays on the login screen', (
    tester,
  ) async {
    final social = FakeSocialSignIn(google_: true, apple_: true);
    final tokens = await _pump(tester, social);
    await tester.tap(find.text('Tiếp tục với Apple'));
    await tester.pumpAndSettle();
    expect(social.calls, ['apple']);
    expect(tokens.current, isNull);
    expect(find.text('Đăng nhập'), findsWidgets);
  });

  test('credential json omits a too-short name', () {
    expect(
      const SocialCredential(
        provider: 'apple',
        idToken: 't',
        displayName: ' A ',
      ).toJson(),
      {'provider': 'apple', 'idToken': 't'},
    );
  });
}
