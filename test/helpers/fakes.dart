import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localgo/core/config/app_config.dart';
import 'package:localgo/core/location/location_service.dart';
import 'package:localgo/core/map/app_map.dart';
import 'package:localgo/core/map/geo.dart';
import 'package:localgo/core/models/tag.dart';
import 'package:localgo/core/models/user_summary.dart';
import 'package:localgo/core/network/api_client.dart';
import 'package:localgo/core/network/api_exception.dart';
import 'package:localgo/core/storage/token_store.dart';
import 'package:localgo/core/utils/share_service.dart';
import 'package:localgo/core/utils/url_opener.dart';
import 'package:localgo/features/auth/data/auth_repository.dart';
import 'package:localgo/features/auth/data/me.dart';
import 'package:localgo/features/auth/data/social_sign_in.dart';
import 'package:localgo/features/business/data/business_models.dart';
import 'package:localgo/features/business/data/business_repository.dart';
import 'package:localgo/features/notifications/application/push_messaging.dart';
import 'package:localgo/features/notifications/data/notification_models.dart';
import 'package:localgo/features/notifications/data/notifications_repository.dart';
import 'package:localgo/features/places/data/place_models.dart';
import 'package:localgo/features/places/data/places_repository.dart';
import 'package:localgo/features/reviews/data/review_models.dart';
import 'package:localgo/features/reviews/data/reviews_repository.dart';
import 'package:localgo/features/saved/data/collection_models.dart';
import 'package:localgo/features/saved/data/saved_repository.dart';
import 'package:localgo/features/social/data/social_models.dart';
import 'package:localgo/features/social/data/social_repository.dart';
import 'package:localgo/features/trips/data/trip_models.dart';
import 'package:localgo/features/trips/data/trips_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// In-memory token store (the keystore plugin isn't available in tests).
class FakeTokenStore extends TokenStore {
  FakeTokenStore([this._tokens]) : super(const FlutterSecureStorage());
  AuthTokens? _tokens;

  @override
  AuthTokens? get current => _tokens;
  @override
  Future<AuthTokens?> load() async => _tokens;
  @override
  Future<void> save(AuthTokens tokens) async => _tokens = tokens;
  @override
  Future<void> clear() async => _tokens = null;
}

final _unusedApi = ApiClient(Dio());

const cafe = Category(
  id: 'c1',
  slug: 'cafe',
  name: 'Quán cà phê',
  icon: 'cafe',
);

PlaceSummary place(String id, String name) => PlaceSummary(
  id: id,
  name: name,
  category: cafe,
  address: '1 Lê Lợi',
  district: 'Hải Châu',
  city: 'Đà Nẵng',
  latitude: 16.06,
  longitude: 108.22,
  priceLevel: 2,
  coverImage: null,
);

class FakePlacesRepository extends PlacesRepository {
  FakePlacesRepository({this.places = const [], this.detailResult})
    : super(_unusedApi);

  final List<PlaceSummary> places;
  final PlaceDetail? detailResult;
  final queries = <String?>[];
  List<String> lastTagIds = const [];

  @override
  Future<List<Category>> categories() async => const [cafe];

  @override
  Future<List<Tag>> tags() async => const [
    Tag(
      id: 't1',
      slug: 'date',
      name: 'Hẹn hò',
      group: 'companion',
      icon: 'date',
    ),
    Tag(
      id: 't2',
      slug: 'quiet',
      name: 'Yên tĩnh',
      group: 'vibe',
      icon: 'quiet',
    ),
  ];

  @override
  Future<Paged<PlaceSummary>> search({
    String? q,
    String? categoryId,
    String? city,
    List<String> tagIds = const [],
    String? cursor,
    int limit = 20,
  }) async {
    queries.add(q);
    lastTagIds = tagIds;
    return Paged(items: places, nextCursor: null);
  }

  final inBoundsCalls = <String?>[];
  List<NearbyPlace> nearbyResult = const [];
  List<City> citiesResult = const [];

  @override
  Future<List<PlaceSummary>> inBounds({
    required double north,
    required double south,
    required double east,
    required double west,
    String? categoryId,
    List<String> tagIds = const [],
  }) async {
    inBoundsCalls.add(categoryId);
    return places;
  }

  @override
  Future<List<NearbyPlace>> nearby({
    required double lat,
    required double lng,
    double radiusKm = 5,
    String? categoryId,
    List<String> tagIds = const [],
    int limit = 50,
  }) async => nearbyResult;

  @override
  Future<List<City>> cities() async => citiesResult;

  @override
  Future<PlaceDetail> detail(String id) async =>
      detailResult ??
      (throw const ApiException(
        code: 'PLACE_NOT_FOUND',
        message: 'x',
        statusCode: 404,
      ));
}

const testMe = Me(
  id: 'u1',
  email: 'lan@example.com',
  role: 'user',
  emailVerified: true,
  profile: Profile(displayName: 'Lan Phạm', homeCity: 'Đà Nẵng'),
);

class FakeAuthRepository extends AuthRepository {
  FakeAuthRepository(this.tokens, {this.user = testMe})
    : super(_unusedApi, tokens);

  final FakeTokenStore tokens;
  final Me user;

  @override
  Future<Me> login({required String email, required String password}) async {
    if (password != 'travel2026') {
      throw const ApiException(
        code: 'INVALID_CREDENTIALS',
        message: 'x',
        statusCode: 401,
      );
    }
    await tokens.save(const AuthTokens(accessToken: 'a', refreshToken: 'r'));
    return user;
  }

  @override
  Future<Me> me() async => user;

  final deletions = <String?>[];
  ApiException? deleteError;

  @override
  Future<void> deleteAccount({String? password}) async {
    deletions.add(password);
    if (deleteError != null) throw deleteError!;
    await tokens.clear();
  }

  final socialLogins = <SocialCredential>[];

  @override
  Future<Me> socialLogin(SocialCredential credential) async {
    socialLogins.add(credential);
    await tokens.save(const AuthTokens(accessToken: 'a', refreshToken: 'r'));
    return user;
  }

  @override
  Future<void> logout() => tokens.clear();
}

/// Provider overrides for widget tests. Onboarding is marked done unless
/// [onboarded] is false.
Future<List<Override>> testOverrides({
  bool onboarded = true,
  // The test device is en-US; most tests assert Vietnamese text.
  String? language = 'vi',
  FakeTokenStore? tokens,
  FakePlacesRepository? places,
  FakeReviewsRepository? reviews,
  FakeSocialRepository? social,
  FakeMap? map,
  FakeLocationService? location,
  FakeSavedRepository? saved,
  FakeTripsRepository? trips,
  FakeShareService? share,
  FakeBusinessRepository? business,
  FakeSocialSignIn? socialSignIn,
  FakeAuthRepository Function(FakeTokenStore)? auth,
  FakeNotificationsRepository? notifications,
  FakePushMessaging? push,
  FakeUrlOpener? urls,
}) async {
  SharedPreferences.setMockInitialValues({
    'onboarding.done': onboarded,
    'app.language': ?language,
  });
  final prefs = await SharedPreferences.getInstance();
  final store = tokens ?? FakeTokenStore();
  return [
    sharedPreferencesProvider.overrideWithValue(prefs),
    tokenStoreProvider.overrideWithValue(store),
    authRepositoryProvider.overrideWithValue(
      auth?.call(store) ?? FakeAuthRepository(store),
    ),
    placesRepositoryProvider.overrideWithValue(
      places ?? FakePlacesRepository(),
    ),
    reviewsRepositoryProvider.overrideWithValue(
      reviews ?? FakeReviewsRepository(),
    ),
    socialRepositoryProvider.overrideWithValue(
      social ?? FakeSocialRepository(),
    ),
    appMapBuilderProvider.overrideWithValue((map ?? FakeMap()).build),
    locationServiceProvider.overrideWithValue(
      location ?? FakeLocationService(),
    ),
    savedRepositoryProvider.overrideWithValue(saved ?? FakeSavedRepository()),
    tripsRepositoryProvider.overrideWithValue(trips ?? FakeTripsRepository()),
    shareServiceProvider.overrideWithValue(share ?? FakeShareService()),
    businessRepositoryProvider.overrideWithValue(
      business ?? FakeBusinessRepository(),
    ),
    socialSignInProvider.overrideWithValue(socialSignIn ?? FakeSocialSignIn()),
    notificationsRepositoryProvider.overrideWithValue(
      notifications ?? FakeNotificationsRepository(),
    ),
    pushMessagingProvider.overrideWithValue(push ?? FakePushMessaging()),
    urlOpenerProvider.overrideWithValue((urls ?? FakeUrlOpener()).open),
  ];
}

/// Phone-sized viewport (360x800 dp) instead of the 800x600 test default.
void usePhoneScreen(WidgetTester tester) {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
}

// ---------------------------------------------------------------- Phase 2

const testAuthor = UserSummary(
  id: 'u2',
  displayName: 'Minh Anh',
  avatar: null,
  isLocalExpert: true,
);

Review review(
  String id, {
  String content = 'Không gian đẹp, cà phê ngon, sẽ quay lại.',
  int likes = 0,
  bool liked = false,
  UserSummary author = testAuthor,
  int comments = 0,
  OwnerReply? ownerReply,
}) => Review(
  id: id,
  rating: 4,
  title: null,
  content: content,
  visitedOn: '2026-11-20',
  status: 'published',
  likeCount: likes,
  commentCount: comments,
  likedByMe: liked,
  isEdited: false,
  author: author,
  place: const PlaceRef(id: 'p1', name: 'Cộng Cà Phê', city: 'Hà Nội'),
  images: const [],
  tags: const [
    Tag(
      id: 't1',
      slug: 'date',
      name: 'Hẹn hò',
      group: 'companion',
      icon: 'date',
    ),
  ],
  ownerReply: ownerReply,
  createdAt: DateTime.now().subtract(const Duration(hours: 2)),
);

class FakeReviewsRepository extends ReviewsRepository {
  FakeReviewsRepository({this.reviews = const [], this.failLike = false})
    : super(_unusedApi);

  final List<Review> reviews;
  final bool failLike;
  final likeCalls = <bool>[];
  final created = <ReviewDraft>[];
  final addedComments = <String>[];

  @override
  Future<Review> get(String id) async => reviews.firstWhere((r) => r.id == id);

  @override
  Future<int> setLiked(String id, {required bool liked}) async {
    likeCalls.add(liked);
    if (failLike) throw const ApiException(code: 'NETWORK_ERROR', message: 'x');
    final r = reviews.firstWhere((r) => r.id == id);
    return r.likeCount + (liked ? 1 : 0);
  }

  @override
  Future<Paged<Review>> feed(String tab, {String? cursor}) async =>
      Paged(items: reviews, nextCursor: null);

  @override
  Future<Paged<Review>> placeReviews(
    String placeId, {
    String? cursor,
    int limit = 20,
  }) async => Paged(items: reviews.take(limit).toList(), nextCursor: null);

  @override
  Future<Paged<Review>> userReviews(String userId, {String? cursor}) async =>
      Paged(items: reviews, nextCursor: null);

  @override
  Future<Paged<Comment>> comments(String reviewId, {String? cursor}) async =>
      const Paged(items: [], nextCursor: null);

  @override
  Future<Comment> addComment(String reviewId, String content) async {
    addedComments.add(content);
    return Comment(
      id: 'c${addedComments.length}',
      content: content,
      author: const UserSummary(
        id: 'u1',
        displayName: 'Lan Phạm',
        avatar: null,
        isLocalExpert: false,
      ),
      createdAt: DateTime.now(),
    );
  }

  @override
  Future<Review> create(String placeId, ReviewDraft draft) async {
    created.add(draft);
    return review('new');
  }
}

class FakeSocialRepository extends SocialRepository {
  FakeSocialRepository({this.followed = false}) : super(_unusedApi);

  final bool followed;
  final followCalls = <bool>[];

  @override
  Future<PublicProfile> profile(String userId) async => PublicProfile(
    id: userId,
    displayName: 'Minh Anh',
    bio: 'Mê cà phê',
    homeCity: 'Hà Nội',
    avatar: null,
    isLocalExpert: true,
    expertCity: 'Hà Nội',
    followedByMe: followed,
    stats: const UserStats(
      reviewCount: 3,
      followerCount: 10,
      followingCount: 2,
      likesReceived: 7,
      contributionScore: 64,
    ),
  );

  @override
  Future<bool> setFollowing(String userId, {required bool follow}) async {
    followCalls.add(follow);
    return follow;
  }

  @override
  Future<List<TopReviewer>> topReviewers({int limit = 10}) async => const [
    TopReviewer(user: testAuthor, contributionScore: 64, reviewCount: 3),
  ];

  @override
  Future<Paged<UserSummary>> connections(
    String userId,
    String side, {
    String? cursor,
  }) async => const Paged(items: [testAuthor], nextCursor: null);
}

// ---------------------------------------------------------------- Phase 3

/// Map stand-in: markers become buttons, bounds are reported once, and camera
/// moves are recorded. Avoids network tiles in widget tests.
class FakeMap {
  FakeMap({
    this.bounds = const GeoBounds(
      north: 16.1,
      south: 16.0,
      east: 108.3,
      west: 108.2,
    ),
  });

  final GeoBounds bounds;
  final moves = <GeoPoint>[];
  AppMapConfig? last;

  Widget build(AppMapConfig config) {
    last = config;
    return _FakeMapWidget(map: this, config: config);
  }
}

class _FakeMapWidget extends StatefulWidget {
  const _FakeMapWidget({required this.map, required this.config});

  final FakeMap map;
  final AppMapConfig config;

  @override
  State<_FakeMapWidget> createState() => _FakeMapWidgetState();
}

class _FakeMapWidgetState extends State<_FakeMapWidget> {
  @override
  void initState() {
    super.initState();
    widget.config.controller?.addListener(_onMove);
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => widget.config.onBoundsChanged?.call(widget.map.bounds),
    );
  }

  void _onMove() {
    final t = widget.config.controller?.target;
    if (t != null) widget.map.moves.add(t);
  }

  @override
  void dispose() {
    widget.config.controller?.removeListener(_onMove);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: const Color(0xFFE0E0E0),
    child: Align(
      alignment: const Alignment(0, -0.2),
      child: Wrap(
        children: [
          for (final m in widget.config.markers)
            TextButton(
              key: ValueKey('marker-${m.id}'),
              onPressed: () => widget.config.onMarkerTap?.call(m.id),
              child: Text('📍${m.label}'),
            ),
        ],
      ),
    ),
  );
}

class FakeLocationService implements LocationService {
  FakeLocationService({
    this.result = const LocationResult(LocationStatus.denied),
    this.known,
  });

  LocationResult result;
  GeoPoint? known;
  int locateCalls = 0;
  int settingsCalls = 0;

  @override
  Future<GeoPoint?> lastKnownIfPermitted() async => known;

  @override
  Future<LocationResult> locate() async {
    locateCalls++;
    return result;
  }

  @override
  Future<void> openSettings() async => settingsCalls++;
}

// ---------------------------------------------------------------- Phase 4

const meSummary = UserSummary(
  id: 'u1',
  displayName: 'Lan Phạm',
  avatar: null,
  isLocalExpert: false,
);

Collection collection(String id, String name, {int count = 0}) => Collection(
  id: id,
  name: name,
  description: null,
  isPublic: false,
  placeCount: count,
  coverImage: null,
  owner: meSummary,
);

class FakeSavedRepository extends SavedRepository {
  FakeSavedRepository({
    this.places = const [],
    this.collections = const [],
    this.detail,
  }) : super(_unusedApi);

  final List<PlaceSummary> places;
  List<Collection> collections;
  CollectionDetail? detail;
  final placeSaveCalls = <(String, bool)>[];
  final removedFromCollection = <String>[];
  final addedToCollection = <(String, String)>[];

  @override
  Future<void> setPlaceSaved(String placeId, {required bool saved}) async =>
      placeSaveCalls.add((placeId, saved));

  @override
  Future<void> setReviewSaved(String reviewId, {required bool saved}) async {}

  @override
  Future<Paged<PlaceSummary>> savedPlaces({String? cursor}) async =>
      Paged(items: places, nextCursor: null);

  @override
  Future<Paged<Review>> savedReviews({String? cursor}) async =>
      const Paged(items: [], nextCursor: null);

  @override
  Future<List<Collection>> myCollections() async => collections;

  @override
  Future<List<String>> collectionsContaining(String placeId) async => [];

  @override
  Future<CollectionDetail> collection(String id) async =>
      detail ??
      (throw const ApiException(
        code: 'COLLECTION_NOT_FOUND',
        message: 'x',
        statusCode: 404,
      ));

  @override
  Future<void> addToCollection(
    String id,
    String placeId, {
    String? note,
  }) async => addedToCollection.add((id, placeId));

  @override
  Future<void> removeFromCollection(String id, String placeId) async {
    removedFromCollection.add(placeId);
    final d = detail!;
    detail = CollectionDetail(
      collection: d.collection,
      items: [
        for (final i in d.items)
          if (i.place.id != placeId) i,
      ],
    );
  }
}

TripStop stop(String id, PlaceSummary p, {String? note}) =>
    TripStop(id: id, place: p, note: note);

/// 2-day trip: day 1 = [A, B], day 2 = [], unscheduled = [C].
TripDetail sampleTrip({UserSummary owner = meSummary}) => TripDetail(
  trip: Trip(
    id: 't1',
    title: 'Đà Nẵng cuối tuần',
    destination: 'Đà Nẵng',
    startDate: '2026-12-30',
    endDate: '2026-12-31',
    dayCount: 2,
    isPublic: true,
    stopCount: 3,
    coverImage: null,
    owner: owner,
  ),
  note: 'Mang áo mưa',
  days: [
    TripDay(
      dayIndex: 1,
      date: '2026-12-30',
      stops: [
        stop('s1', place('p1', 'Cộng Cà Phê'), note: 'Ăn sáng'),
        stop('s2', place('p2', 'Bánh Xèo Bà Dưỡng')),
      ],
    ),
    const TripDay(dayIndex: 2, date: '2026-12-31', stops: []),
  ],
  unscheduled: [stop('s3', place('p3', 'Chợ Hàn'))],
);

class FakeTripsRepository extends TripsRepository {
  FakeTripsRepository({this.trips = const [], this.detail}) : super(_unusedApi);

  final List<Trip> trips;
  TripDetail? detail;
  final moves = <(String, int?)>[];
  final created = <TripDraft>[];

  @override
  Future<List<Trip>> myTrips() async => trips;

  @override
  Future<TripDetail> get(String id) async =>
      detail ??
      (throw const ApiException(
        code: 'TRIP_NOT_FOUND',
        message: 'x',
        statusCode: 404,
      ));

  TripSuggestion? suggestion;
  final suggestQueries = <(String, int, String)>[];

  @override
  Future<TripSuggestion> suggest({
    required String city,
    required int days,
    String tagIds = '',
  }) async {
    suggestQueries.add((city, days, tagIds));
    return suggestion ??
        (throw const ApiException(code: 'NETWORK_ERROR', message: 'x'));
  }

  @override
  Future<TripDetail> create(TripDraft draft) async {
    created.add(draft);
    return detail ?? sampleTrip();
  }

  /// Applies the move to the in-memory detail (appended at the end).
  @override
  Future<TripDetail> updateStop(
    String id,
    String stopId, {
    bool move = false,
    int? dayIndex,
    String? note,
  }) async {
    if (!move) return detail!;
    moves.add((stopId, dayIndex));
    final d = detail!;
    final all = [...d.days.expand((x) => x.stops), ...d.unscheduled];
    final s = all.firstWhere((x) => x.id == stopId);
    List<TripStop> without(List<TripStop> l) => [
      for (final x in l)
        if (x.id != stopId) x,
    ];
    detail = TripDetail(
      trip: d.trip,
      note: d.note,
      days: [
        for (final day in d.days)
          TripDay(
            dayIndex: day.dayIndex,
            date: day.date,
            stops: [...without(day.stops), if (day.dayIndex == dayIndex) s],
          ),
      ],
      unscheduled: [...without(d.unscheduled), if (dayIndex == null) s],
    );
    return detail!;
  }
}

class FakeShareService extends ShareService {
  final shared = <String>[];

  @override
  Future<void> shareText(String text, {String? subject}) async =>
      shared.add(text);
}

// ---------------------------------------------------------------- Phase 5

/// In-memory business API. Set the public fields to shape responses; set
/// [error] to make every call fail with that ApiException.
class FakeBusinessRepository extends BusinessRepository {
  FakeBusinessRepository({
    this.managed = const [],
    this.claims = const [],
    this.analyticsResult,
    this.inbox = const [],
    this.promotionList = const [],
    this.sponsoredList = const [],
    this.error,
  }) : super(_unusedApi);

  List<ManagedPlace> managed;
  List<BusinessClaim> claims;
  PlaceAnalytics? analyticsResult;
  List<Review> inbox;
  List<Promotion> promotionList;
  List<SponsoredPlace> sponsoredList;
  ApiException? error;

  final createdClaims = <ClaimDraft>[];
  final cancelledClaims = <String>[];
  final updates = <PlaceEditDraft>[];
  final replies = <String, String>{};
  final deletedReplies = <String>[];
  final requested = <(String, String)>[];
  final cancelledPromotions = <String>[];
  final analyticsDays = <int>[];
  final inboxFilters = <bool>[];

  /// Returned by [startPayment] / [payment].
  PromotionPayment? currentPayment;
  final startedPayments = <String>[];
  final checkedPayments = <String>[];

  void _fail() {
    if (error != null) throw error!;
  }

  @override
  Future<BusinessClaim> createClaim(ClaimDraft draft) async {
    _fail();
    createdClaims.add(draft);
    return claim('new', status: 'pending');
  }

  @override
  Future<List<BusinessClaim>> myClaims() async {
    _fail();
    return claims;
  }

  @override
  Future<void> cancelClaim(String id) async {
    _fail();
    cancelledClaims.add(id);
  }

  @override
  Future<List<ManagedPlace>> managedPlaces() async {
    _fail();
    return managed;
  }

  @override
  Future<PlaceAnalytics> analytics(String placeId, {int days = 30}) async {
    _fail();
    analyticsDays.add(days);
    return analyticsResult ?? analytics0(days);
  }

  @override
  Future<PlaceDetail> updatePlace(String placeId, PlaceEditDraft draft) async {
    _fail();
    updates.add(draft);
    return PlaceDetail(
      summary: place(placeId, 'Cộng Cà Phê'),
      description: draft.toJson()['description'] as String?,
      phone: draft.toJson()['phone'] as String?,
      website: draft.toJson()['website'] as String?,
      status: 'published',
      images: const [],
      hours: draft.hours ?? const [],
      managedByMe: true,
      isVerifiedBusiness: true,
    );
  }

  @override
  Future<Paged<Review>> reviews(
    String placeId, {
    bool unrepliedOnly = false,
    String? cursor,
  }) async {
    _fail();
    inboxFilters.add(unrepliedOnly);
    return Paged(
      items: unrepliedOnly
          ? inbox.where((r) => r.ownerReply == null).toList()
          : inbox,
      nextCursor: null,
    );
  }

  @override
  Future<Review> reply(String reviewId, String content) async {
    _fail();
    replies[reviewId] = content;
    final now = DateTime.now();
    return inbox
        .firstWhere((r) => r.id == reviewId)
        .copyWith(
          ownerReply: OwnerReply(
            content: content,
            createdAt: now,
            updatedAt: now,
          ),
        );
  }

  @override
  Future<void> deleteReply(String reviewId) async {
    _fail();
    deletedReplies.add(reviewId);
  }

  @override
  Future<List<PromotionPackage>> packages() async => const [
    PromotionPackage(
      code: 'spotlight_7d',
      name: 'Nổi bật 7 ngày',
      durationDays: 7,
      priceVnd: 99000,
    ),
    PromotionPackage(
      code: 'spotlight_30d',
      name: 'Nổi bật 30 ngày',
      durationDays: 30,
      priceVnd: 349000,
    ),
  ];

  @override
  Future<List<Promotion>> promotions(String placeId) async {
    _fail();
    return promotionList;
  }

  @override
  Future<Promotion> createPromotion(
    String placeId, {
    required String packageCode,
    required String startDate,
  }) async {
    _fail();
    requested.add((packageCode, startDate));
    return promotionList.first;
  }

  @override
  Future<void> cancelPromotion(String id) async {
    _fail();
    cancelledPromotions.add(id);
  }

  @override
  Future<PromotionPayment> startPayment(String promotionId) async {
    _fail();
    startedPayments.add(promotionId);
    return currentPayment ??= payment0();
  }

  @override
  Future<PromotionPayment?> payment(String promotionId) async {
    _fail();
    checkedPayments.add(promotionId);
    return currentPayment;
  }

  @override
  Future<List<SponsoredPlace>> sponsored({String? city, int limit = 10}) async {
    _fail();
    return sponsoredList;
  }
}

BusinessClaim claim(
  String id, {
  String status = 'pending',
  String? decisionNote,
  String placeName = 'Cộng Cà Phê',
}) => BusinessClaim(
  id: id,
  placeId: 'p1',
  place: place('p1', placeName),
  businessName: 'Cộng Cà Phê Đà Nẵng',
  position: 'Chủ quán',
  contactPhone: '0905 123 456',
  status: status,
  decisionNote: decisionNote,
  createdAt: DateTime(2026, 11, 28),
);

ManagedPlace managedPlace(
  String id,
  String name, {
  int unreplied = 0,
  String? sponsoredUntil,
}) => ManagedPlace(
  place: place(id, name),
  status: 'published',
  managedSince: DateTime(2026, 11, 1),
  unrepliedReviewCount: unreplied,
  sponsoredUntil: sponsoredUntil,
);

/// Analytics with a little activity on the last day.
PlaceAnalytics analytics0(int days, {int views = 12}) => PlaceAnalytics(
  days: days,
  from: '2026-11-01',
  to: '2026-11-30',
  views: views,
  saves: 3,
  reviews: 2,
  ratingAvg: 4.5,
  reviewCount: 8,
  saveCount: 21,
  unrepliedReviewCount: 2,
  ratingDistribution: const {5: 5, 4: 2, 3: 1, 2: 0, 1: 0},
  daily: [
    for (var i = 0; i < days; i++)
      DailyStat(
        date: '2026-11-${(i % 28 + 1).toString().padLeft(2, '0')}',
        views: i == days - 1 ? views : 0,
        saves: 0,
        reviews: 0,
      ),
  ],
);

Promotion promotion(
  String id, {
  String status = 'pending',
  bool running = false,
  String start = '2099-12-01',
  String end = '2099-12-07',
  int price = 99000,
  bool awaitingPayment = false,
  DateTime? paidAt,
}) => Promotion(
  id: id,
  placeId: 'p1',
  package: const PromotionPackage(
    code: 'spotlight_7d',
    name: 'Nổi bật 7 ngày',
    durationDays: 7,
  ),
  startDate: start,
  endDate: end,
  status: status,
  isRunning: running,
  createdAt: DateTime(2026, 11, 28),
  priceVnd: price,
  awaitingPayment: awaitingPayment,
  paidAt: paidAt,
);

PromotionPayment payment0({String status = 'pending'}) => PromotionPayment(
  id: 'pay1',
  orderCode: 100001,
  amountVnd: 99000,
  status: status,
  checkoutUrl: 'https://pay.payos.vn/web/abc',
  qrCode: '000201',
  expiresAt: DateTime(2099),
  paidAt: status == 'paid' ? DateTime(2026, 12, 6) : null,
);

// ---------------------------------------------------------------- notifications

class FakeNotificationsRepository extends NotificationsRepository {
  FakeNotificationsRepository({this.items = const [], this.error})
    : super(_unusedApi);

  List<AppNotification> items;
  ApiException? error;
  final readCalls = <List<String>?>[];
  final registered = <(String, String)>[];

  void _fail() {
    if (error != null) throw error!;
  }

  int get _unread => items.where((n) => !n.read).length;

  @override
  Future<Paged<AppNotification>> list({String? cursor}) async {
    _fail();
    return Paged(items: items, nextCursor: null);
  }

  @override
  Future<int> unreadCount() async {
    _fail();
    return _unread;
  }

  @override
  Future<int> markRead({List<String>? ids}) async {
    _fail();
    readCalls.add(ids);
    items = [
      for (final n in items)
        ids == null || ids.contains(n.id) ? n.markedRead() : n,
    ];
    return _unread;
  }

  @override
  Future<void> registerDevice(String token, String platform) async {
    _fail();
    registered.add((token, platform));
  }
}

AppNotification notification(
  String id, {
  String type = 'review_liked',
  bool read = false,
  UserSummary? actor = testAuthor,
  String? reviewId = 'r1',
  String? placeId = 'p1',
}) => AppNotification(
  id: id,
  type: type,
  title: 'Lượt thích mới',
  body: 'Minh Anh đã thích review của bạn về Cộng Cà Phê.',
  actor: actor,
  reviewId: reviewId,
  placeId: placeId,
  read: read,
  createdAt: DateTime.now().subtract(const Duration(minutes: 5)),
);

/// Push without Firebase. `available: false` behaves like a build without it.
class FakePushMessaging implements PushMessaging {
  FakePushMessaging({
    this.available = false,
    this.permitted = false,
    this.grant = true,
  });

  @override
  final bool available;
  bool permitted;

  /// Answer of the system prompt.
  bool grant;
  String? currentToken = 'device-token-1';
  int prompts = 0;
  int deletedTokens = 0;
  final openedCtl = StreamController<Map<String, String>>.broadcast();
  final receivedCtl = StreamController<Map<String, String>>.broadcast();
  final refreshCtl = StreamController<String>.broadcast();

  @override
  String get platform => 'android';
  @override
  Future<bool> isPermitted() async => permitted;
  @override
  Future<bool> requestPermission() async {
    prompts++;
    return permitted = grant;
  }

  @override
  Future<String?> token() async => currentToken;
  @override
  Stream<String> get tokenRefresh => refreshCtl.stream;
  @override
  Future<void> deleteToken() async {
    deletedTokens++;
    currentToken = 'device-token-${deletedTokens + 1}';
  }

  @override
  Stream<Map<String, String>> get opened => openedCtl.stream;
  @override
  Stream<Map<String, String>> get received => receivedCtl.stream;
}

class FakeUrlOpener {
  FakeUrlOpener({this.succeeds = true});

  final bool succeeds;
  final opened = <Uri>[];

  Future<bool> open(Uri uri) async {
    opened.add(uri);
    return succeeds;
  }
}

// ---------------------------------------------------------------- Google / Apple

/// Pretends to talk to Google / Apple. `null` result = the user cancelled.
class FakeSocialSignIn extends SocialSignIn {
  FakeSocialSignIn({this.google_ = false, this.apple_ = false, this.result})
    : super(const AppConfig(apiBaseUrl: 'http://test'));

  final bool google_;
  final bool apple_;
  SocialCredential? result;
  final calls = <String>[];

  @override
  bool get googleEnabled => google_;
  @override
  bool get appleEnabled => apple_;

  @override
  Future<SocialCredential?> google() async {
    calls.add('google');
    return result;
  }

  @override
  Future<SocialCredential?> apple() async {
    calls.add('apple');
    return result;
  }
}
