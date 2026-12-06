import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../places/data/place_models.dart';
import '../../reviews/data/review_models.dart';
import 'business_models.dart';

/// Business Platform API (Phase 5). Access rules are enforced by the backend.
class BusinessRepository {
  BusinessRepository(this._api);

  final ApiClient _api;

  // ---------------------------------------------------------------- claims

  Future<BusinessClaim> createClaim(ClaimDraft draft) => _api.post(
    '/business-claims',
    body: draft.toJson(),
    decode: (d) => BusinessClaim.fromJson(d! as Map<String, dynamic>),
  );

  Future<List<BusinessClaim>> myClaims() =>
      _api.get('/business-claims/mine', decode: BusinessClaim.listFrom);

  Future<void> cancelClaim(String id) => _api.delete('/business-claims/$id');

  // ---------------------------------------------------------------- managed places

  Future<List<ManagedPlace>> managedPlaces() =>
      _api.get('/business-places', decode: ManagedPlace.listFrom);

  Future<PlaceAnalytics> analytics(String placeId, {int days = 30}) => _api.get(
    '/business-places/$placeId/analytics',
    query: {'days': days},
    decode: (d) => PlaceAnalytics.fromJson(d! as Map<String, dynamic>),
  );

  Future<PlaceDetail> updatePlace(String placeId, PlaceEditDraft draft) =>
      _api.patch(
        '/places/$placeId',
        body: draft.toJson(),
        decode: (d) => PlaceDetail.fromJson(d! as Map<String, dynamic>),
      );

  // ---------------------------------------------------------------- reviews

  /// Published reviews of the place, newest first; optionally only unreplied.
  Future<Paged<Review>> reviews(
    String placeId, {
    bool unrepliedOnly = false,
    String? cursor,
  }) => _api.getPage(
    '/places/$placeId/reviews',
    query: {if (unrepliedOnly) 'unreplied': 'true', 'cursor': ?cursor},
    item: Review.fromJson,
  );

  /// Creates or replaces the owner reply; returns the updated review.
  Future<Review> reply(String reviewId, String content) => _api.put(
    '/reviews/$reviewId/reply',
    body: {'content': content},
    decode: (d) => Review.fromJson(d! as Map<String, dynamic>),
  );

  Future<void> deleteReply(String reviewId) =>
      _api.delete('/reviews/$reviewId/reply');

  // ---------------------------------------------------------------- promotions

  Future<List<PromotionPackage>> packages() =>
      _api.get('/promotion-packages', decode: PromotionPackage.listFrom);

  Future<List<Promotion>> promotions(String placeId) => _api.get(
    '/business-places/$placeId/promotions',
    decode: Promotion.listFrom,
  );

  Future<Promotion> createPromotion(
    String placeId, {
    required String packageCode,
    required String startDate,
  }) => _api.post(
    '/business-places/$placeId/promotions',
    body: {'packageCode': packageCode, 'startDate': startDate},
    decode: (d) => Promotion.fromJson(d! as Map<String, dynamic>),
  );

  Future<void> cancelPromotion(String id) => _api.delete('/promotions/$id');

  /// Creates a PayOS payment link (or returns the one still open).
  Future<PromotionPayment> startPayment(String promotionId) => _api.post(
    '/promotions/$promotionId/payment',
    decode: (d) => PromotionPayment.fromJson(d! as Map<String, dynamic>),
  );

  /// Latest payment (re-checked with PayOS while pending); null if none.
  Future<PromotionPayment?> payment(String promotionId) => _api.get(
    '/promotions/$promotionId/payment',
    decode: (d) =>
        d == null ? null : PromotionPayment.fromJson(d as Map<String, dynamic>),
  );

  /// Public: places with a campaign running today.
  Future<List<SponsoredPlace>> sponsored({String? city, int limit = 10}) =>
      _api.get(
        '/sponsored-places',
        query: {
          if (city != null && city.isNotEmpty) 'city': city,
          'limit': limit,
        },
        decode: SponsoredPlace.listFrom,
      );
}

final businessRepositoryProvider = Provider<BusinessRepository>(
  (ref) => BusinessRepository(ref.watch(apiClientProvider)),
);
