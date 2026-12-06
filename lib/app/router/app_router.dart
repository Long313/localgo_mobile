import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/application/auth_controller.dart';
import '../../features/auth/data/me.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/password_reset_screens.dart';
import '../../features/auth/presentation/register_screen.dart';
import '../../features/auth/presentation/splash_screen.dart';
import '../../features/auth/presentation/verify_email_screen.dart';
import '../../features/business/presentation/business_home_screen.dart';
import '../../features/business/presentation/business_reviews_screen.dart';
import '../../features/business/presentation/claim_place_screen.dart';
import '../../features/business/presentation/edit_managed_place_screen.dart';
import '../../features/business/presentation/managed_place_screen.dart';
import '../../features/business/presentation/promotions_screen.dart';
import '../../features/create/presentation/create_screen.dart';
import '../../features/explore/presentation/explore_screen.dart';
import '../../features/map/presentation/map_screen.dart';
import '../../features/notifications/presentation/notifications_screen.dart';
import '../../features/onboarding/application/onboarding_controller.dart';
import '../../features/onboarding/presentation/onboarding_screen.dart';
import '../../features/places/presentation/place_detail_screen.dart';
import '../../features/places/presentation/search_screen.dart';
import '../../features/profile/presentation/delete_account_screen.dart';
import '../../features/profile/presentation/edit_profile_screen.dart';
import '../../features/profile/presentation/language_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';
import '../../features/reviews/presentation/place_reviews_screen.dart';
import '../../features/reviews/presentation/review_detail_screen.dart';
import '../../features/reviews/presentation/review_editor_screen.dart';
import '../../features/saved/presentation/collection_detail_screen.dart';
import '../../features/saved/presentation/saved_screen.dart';
import '../../features/social/presentation/connections_screen.dart';
import '../../features/social/presentation/user_profile_screen.dart';
import '../../features/trips/presentation/trip_detail_screen.dart';
import '../../features/trips/presentation/trip_editor_screen.dart';
import '../../features/trips/presentation/trip_suggest_screen.dart';
import '../shell/main_shell.dart';
import 'app_routes.dart';

/// App-wide router.
/// - Each bottom tab is a [StatefulShellBranch] keeping its own stack.
/// - Redirects are UX only (where to land); the backend enforces access.
final appRouterProvider = Provider<GoRouter>((ref) {
  // Re-run redirects only when the *session status* or onboarding changes.
  // Profile edits also update authControllerProvider; refreshing the router
  // for those would rebuild the page stack and drop in-flight screens.
  final refresh = ValueNotifier<int>(0);
  ref
    ..listen(authControllerProvider, (prev, next) {
      if (prev == null || _sessionKey(prev) != _sessionKey(next)) {
        refresh.value++;
      }
    })
    ..listen(onboardingDoneProvider, (_, _) => refresh.value++)
    ..onDispose(refresh.dispose);

  final router = GoRouter(
    initialLocation: AppRoutes.splash,
    refreshListenable: refresh,
    redirect: (context, state) => _redirect(ref, state.matchedLocation),
    routes: [
      GoRoute(path: AppRoutes.splash, builder: (_, _) => const SplashScreen()),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (_, _) => const OnboardingScreen(),
      ),
      GoRoute(path: AppRoutes.login, builder: (_, _) => const LoginScreen()),
      GoRoute(
        path: AppRoutes.register,
        builder: (_, _) => const RegisterScreen(),
      ),
      GoRoute(
        path: AppRoutes.verifyEmail,
        builder: (_, _) => const VerifyEmailScreen(),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (_, _) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: AppRoutes.resetPassword,
        builder: (_, state) => ResetPasswordScreen(
          email: state.uri.queryParameters['email'] ?? '',
        ),
      ),
      // Full-screen detail flows reachable from any tab.
      GoRoute(
        path: AppRoutes.newReview,
        builder: (_, state) => ReviewEditorScreen(
          placeId: state.uri.queryParameters['placeId'],
          placeName: state.uri.queryParameters['placeName'],
        ),
      ),
      GoRoute(
        path: '/reviews/:id',
        builder: (_, state) =>
            ReviewDetailScreen(reviewId: state.pathParameters['id']!),
        routes: [
          GoRoute(
            path: 'edit',
            builder: (_, state) =>
                ReviewEditorScreen(reviewId: state.pathParameters['id']),
          ),
        ],
      ),
      // Detail screens live at the root (outside the tab shell): pushing a
      // tab-branch route from another root-level route duplicates page keys.
      GoRoute(
        path: '/places/:id',
        builder: (_, state) =>
            PlaceDetailScreen(placeId: state.pathParameters['id']!),
        routes: [
          GoRoute(
            path: 'reviews',
            builder: (_, state) => PlaceReviewsScreen(
              placeId: state.pathParameters['id']!,
              placeName: state.uri.queryParameters['name'],
            ),
          ),
          GoRoute(
            path: 'claim',
            builder: (_, state) => ClaimPlaceScreen(
              placeId: state.pathParameters['id']!,
              placeName: state.uri.queryParameters['name'] ?? '',
            ),
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.notifications,
        builder: (_, _) => const NotificationsScreen(),
      ),
      GoRoute(
        path: AppRoutes.business,
        builder: (_, _) => const BusinessHomeScreen(),
        routes: [
          GoRoute(
            path: 'places/:id',
            builder: (_, state) =>
                ManagedPlaceScreen(placeId: state.pathParameters['id']!),
            routes: [
              GoRoute(
                path: 'edit',
                builder: (_, state) => EditManagedPlaceScreen(
                  placeId: state.pathParameters['id']!,
                ),
              ),
              GoRoute(
                path: 'reviews',
                builder: (_, state) =>
                    BusinessReviewsScreen(placeId: state.pathParameters['id']!),
              ),
              GoRoute(
                path: 'promotions',
                builder: (_, state) =>
                    PromotionsScreen(placeId: state.pathParameters['id']!),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/collections/:id',
        builder: (_, state) =>
            CollectionDetailScreen(collectionId: state.pathParameters['id']!),
      ),
      // `/trips/new` and `/trips/suggest` must be declared before `/trips/:id`.
      GoRoute(
        path: AppRoutes.suggestTrip,
        builder: (_, _) => const TripSuggestScreen(),
      ),
      GoRoute(
        path: AppRoutes.newTrip,
        builder: (_, _) => const TripEditorScreen(),
      ),
      GoRoute(
        path: '/trips/:id',
        builder: (_, state) =>
            TripDetailScreen(tripId: state.pathParameters['id']!),
        routes: [
          GoRoute(
            path: 'edit',
            builder: (_, state) =>
                TripEditorScreen(tripId: state.pathParameters['id']),
          ),
        ],
      ),
      GoRoute(
        path: '/users/:id',
        builder: (_, state) =>
            UserProfileScreen(userId: state.pathParameters['id']!),
        routes: [
          GoRoute(
            path: 'followers',
            builder: (_, state) => ConnectionsScreen(
              userId: state.pathParameters['id']!,
              side: 'followers',
            ),
          ),
          GoRoute(
            path: 'following',
            builder: (_, state) => ConnectionsScreen(
              userId: state.pathParameters['id']!,
              side: 'following',
            ),
          ),
        ],
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => MainShell(navigationShell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.explore,
                builder: (_, _) => const ExploreScreen(),
                routes: [
                  GoRoute(
                    path: 'search',
                    builder: (_, state) => SearchScreen(
                      initialCategoryId: state.uri.queryParameters['category'],
                    ),
                  ),
                ],
              ),
            ],
          ),
          _branch(AppRoutes.map, const MapScreen()),
          _branch(AppRoutes.create, const CreateScreen()),
          _branch(AppRoutes.saved, const SavedScreen()),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.profile,
                builder: (_, _) => const ProfileScreen(),
                routes: [
                  GoRoute(
                    path: 'edit',
                    builder: (_, _) => const EditProfileScreen(),
                  ),
                  GoRoute(
                    path: 'delete',
                    builder: (_, _) => const DeleteAccountScreen(),
                  ),
                  GoRoute(
                    path: 'language',
                    builder: (_, _) => const LanguageScreen(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});

/// The parts of auth state that redirects depend on.
String _sessionKey(AsyncValue<Me?> auth) {
  if (auth.isLoading) return 'loading';
  if (auth.hasError) return 'error';
  final me = auth.value;
  if (me == null) return 'guest';
  return '${me.id}:${me.emailVerified}';
}

String? _redirect(Ref ref, String location) {
  final auth = ref.read(authControllerProvider);
  final onSplash = location == AppRoutes.splash;

  // Restoring the session (or failed to): stay on splash.
  if (auth.isLoading || auth.hasError) {
    return onSplash ? null : AppRoutes.splash;
  }

  final onboarded = ref.read(onboardingDoneProvider);
  if (!onboarded) {
    return location == AppRoutes.onboarding ? null : AppRoutes.onboarding;
  }
  if (onSplash || location == AppRoutes.onboarding) return AppRoutes.explore;

  final me = auth.value;
  if (me != null && AppRoutes.signedOutOnly.contains(location)) {
    return me.emailVerified ? AppRoutes.profile : AppRoutes.verifyEmail;
  }
  if (me == null &&
      (location == AppRoutes.editProfile ||
          location == AppRoutes.deleteAccount ||
          location == AppRoutes.newReview ||
          location == AppRoutes.notifications ||
          location.startsWith(AppRoutes.business) ||
          location.endsWith('/claim') ||
          location.endsWith('/edit'))) {
    return AppRoutes.login;
  }
  if (location == AppRoutes.verifyEmail && (me == null || me.emailVerified)) {
    return me == null ? AppRoutes.login : AppRoutes.profile;
  }
  return null;
}

StatefulShellBranch _branch(String path, Widget screen) => StatefulShellBranch(
  routes: [GoRoute(path: path, builder: (context, state) => screen)],
);
