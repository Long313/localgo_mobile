/// Route paths. Use these constants instead of string literals in features.
abstract final class AppRoutes {
  // Full-screen flows (outside the bottom navigation)
  static const splash = '/splash';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const register = '/register';
  static const verifyEmail = '/verify-email';
  static const forgotPassword = '/forgot-password';
  static const resetPassword = '/reset-password'; // ?email=

  // Tabs
  static const explore = '/explore';
  static const map = '/map';
  static const create = '/create';
  static const saved = '/saved';
  static const profile = '/profile';

  // Inside tabs
  static const search = '/explore/search'; // ?category=<id>
  static String searchCategory(String? categoryId) => categoryId == null
      ? search
      : Uri(path: search, queryParameters: {'category': categoryId}).toString();

  static const editProfile = '/profile/edit';
  static const deleteAccount = '/profile/delete';
  static const language = '/profile/language';

  // Full-screen detail flows shared by several tabs
  static const newReview = '/reviews/new'; // ?placeId=&placeName=
  static String newReviewFor(String placeId, String placeName) => Uri(
    path: newReview,
    queryParameters: {'placeId': placeId, 'placeName': placeName},
  ).toString();
  static String reviewDetail(String id) => '/reviews/$id';
  static String editReview(String id) => '/reviews/$id/edit';

  /// Root-level (outside the tab shell) so it can be pushed from any screen,
  /// including other root-level screens such as review detail.
  static String placeDetail(String id) => '/places/$id';
  static String placeReviews(String placeId, String name) => Uri(
    path: '/places/$placeId/reviews',
    queryParameters: {'name': name},
  ).toString();
  static String userProfile(String id) => '/users/$id';
  static String followers(String id) => '/users/$id/followers';
  static String following(String id) => '/users/$id/following';
  static String collectionDetail(String id) => '/collections/$id';
  static const newTrip = '/trips/new';
  static const suggestTrip = '/trips/suggest';
  static String tripDetail(String id) => '/trips/$id';
  static String editTrip(String id) => '/trips/$id/edit';

  // Business Platform (Phase 5) — root-level, signed-in only.
  static const business = '/business';
  static String managedPlace(String id) => '/business/places/$id';
  static String editManagedPlace(String id) => '/business/places/$id/edit';
  static String businessReviews(String id) => '/business/places/$id/reviews';
  static String businessPromotions(String id) =>
      '/business/places/$id/promotions';
  static String claimPlace(String placeId, String name) => Uri(
    path: '/places/$placeId/claim',
    queryParameters: {'name': name},
  ).toString();

  /// Screens that only make sense when signed out.
  static const signedOutOnly = {login, register};

  /// Inbox (root-level, signed-in only).
  static const notifications = '/notifications';
}
