import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../core/utils/paged.dart';
import '../../places/application/places_providers.dart';
import '../../reviews/application/reviews_providers.dart';
import '../../reviews/data/review_models.dart';
import '../data/business_models.dart';
import '../data/business_repository.dart';

/// The signed-in user's business claims, newest first.
final myClaimsProvider = FutureProvider.autoDispose<List<BusinessClaim>>(
  (ref) => ref.watch(businessRepositoryProvider).myClaims(),
);

/// Places the signed-in user manages.
final managedPlacesProvider = FutureProvider.autoDispose<List<ManagedPlace>>(
  (ref) => ref.watch(businessRepositoryProvider).managedPlaces(),
);

/// Analytics of one place for a period of 7 / 30 / 90 days.
final placeAnalyticsProvider = FutureProvider.autoDispose
    .family<PlaceAnalytics, (String placeId, int days)>(
      (ref, key) =>
          ref.watch(businessRepositoryProvider).analytics(key.$1, days: key.$2),
    );

final promotionPackagesProvider =
    FutureProvider.autoDispose<List<PromotionPackage>>(
      (ref) => ref.watch(businessRepositoryProvider).packages(),
    );

final placePromotionsProvider = FutureProvider.autoDispose
    .family<List<Promotion>, String>(
      (ref, placeId) =>
          ref.watch(businessRepositoryProvider).promotions(placeId),
    );

/// Sponsored places running today (Explore). Not critical: callers hide
/// the section on error.
final sponsoredPlacesProvider =
    FutureProvider.autoDispose<List<SponsoredPlace>>(
      (ref) => ref.watch(businessRepositoryProvider).sponsored(),
    );

Future<BusinessClaim> submitClaim(WidgetRef ref, ClaimDraft draft) async {
  final claim = await ref.read(businessRepositoryProvider).createClaim(draft);
  ref.invalidate(myClaimsProvider);
  return claim;
}

Future<void> cancelClaim(WidgetRef ref, String claimId) async {
  await ref.read(businessRepositoryProvider).cancelClaim(claimId);
  ref.invalidate(myClaimsProvider);
}

/// Saves the manager's edits and refreshes every view of the place.
Future<void> updateManagedPlace(
  WidgetRef ref,
  String placeId,
  PlaceEditDraft draft,
) async {
  await ref.read(businessRepositoryProvider).updatePlace(placeId, draft);
  ref
    ..invalidate(placeDetailProvider(placeId))
    ..invalidate(managedPlacesProvider);
}

Future<void> requestPromotion(
  WidgetRef ref,
  String placeId, {
  required String packageCode,
  required String startDate,
}) async {
  await ref
      .read(businessRepositoryProvider)
      .createPromotion(placeId, packageCode: packageCode, startDate: startDate);
  ref.invalidate(placePromotionsProvider(placeId));
}

Future<void> cancelPromotion(
  WidgetRef ref,
  String placeId,
  String promotionId,
) async {
  await ref.read(businessRepositoryProvider).cancelPromotion(promotionId);
  ref
    ..invalidate(placePromotionsProvider(placeId))
    ..invalidate(managedPlacesProvider)
    ..invalidate(sponsoredPlacesProvider);
}

/// Starts (or resumes) paying for an approved campaign; open the returned
/// `checkoutUrl` so the manager can pay in their banking app.
Future<PromotionPayment> startPromotionPayment(
  WidgetRef ref,
  String promotionId,
) => ref.read(businessRepositoryProvider).startPayment(promotionId);

/// After returning from the checkout page: refreshes the campaign list and
/// returns the payment state (null if none).
Future<PromotionPayment?> checkPromotionPayment(
  WidgetRef ref,
  String placeId,
  String promotionId,
) async {
  final payment = await ref
      .read(businessRepositoryProvider)
      .payment(promotionId);
  ref.invalidate(placePromotionsProvider(placeId));
  if (payment?.isPaid ?? false) {
    ref
      ..invalidate(managedPlacesProvider)
      ..invalidate(sponsoredPlacesProvider);
  }
  return payment;
}

/// Business review inbox of one place: all published reviews, or only the
/// unreplied ones. Reply actions update the item in place.
class BusinessReviewsController extends PagedNotifier<Review> {
  BusinessReviewsController(this.key);

  final (String placeId, bool unrepliedOnly) key;

  @override
  Future<Paged<Review>> fetch(String? cursor) => ref
      .read(businessRepositoryProvider)
      .reviews(key.$1, unrepliedOnly: key.$2, cursor: cursor);

  Future<void> reply(String reviewId, String content) async {
    final updated = await ref
        .read(businessRepositoryProvider)
        .reply(reviewId, content);
    if (key.$2) {
      removeWhere((r) => r.id == reviewId); // no longer unreplied
    } else {
      updateWhere((r) => r.id == reviewId, (_) => updated);
    }
    _afterChange(reviewId);
  }

  Future<void> deleteReply(String reviewId) async {
    await ref.read(businessRepositoryProvider).deleteReply(reviewId);
    updateWhere((r) => r.id == reviewId, (r) => r.copyWith(clearReply: true));
    _afterChange(reviewId);
  }

  void _afterChange(String reviewId) {
    ref
      ..invalidate(managedPlacesProvider)
      ..invalidate(reviewProvider(reviewId))
      ..invalidate(placeReviewPreviewProvider(key.$1))
      ..invalidate(placeAnalyticsProvider);
  }
}

final businessReviewsProvider = AsyncNotifierProvider.autoDispose
    .family<
      BusinessReviewsController,
      PagedState<Review>,
      (String placeId, bool unrepliedOnly)
    >(BusinessReviewsController.new);
