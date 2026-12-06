import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localgo/core/storage/token_store.dart';
import 'package:localgo/features/social/presentation/user_profile_screen.dart';

import '../../helpers/fakes.dart';

void main() {
  testWidgets(
    'public profile shows badge, stats, reviews; follow is optimistic',
    (tester) async {
      usePhoneScreen(tester);
      final social = FakeSocialRepository();
      final overrides = await testOverrides(
        social: social,
        reviews: FakeReviewsRepository(reviews: [review('r1')]),
        tokens: FakeTokenStore(
          const AuthTokens(accessToken: 'a', refreshToken: 'r'),
        ),
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: overrides,
          child: const MaterialApp(home: UserProfileScreen(userId: 'u2')),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Local Expert · Hà Nội'), findsOneWidget);
      expect(find.text('64'), findsOneWidget); // contribution score
      expect(find.text('Điểm đóng góp'), findsOneWidget);
      expect(find.text('10'), findsOneWidget); // followers
      await tester.scrollUntilVisible(
        find.textContaining('Không gian đẹp'),
        200,
      );
      expect(find.textContaining('Không gian đẹp'), findsOneWidget);

      await tester.scrollUntilVisible(find.text('Theo dõi'), -200);
      await tester.tap(find.text('Theo dõi'));
      await tester.pumpAndSettle();
      expect(social.followCalls, [true]);
      expect(find.text('Đang theo dõi'), findsWidgets);
      expect(find.text('11'), findsOneWidget);
    },
  );
}
