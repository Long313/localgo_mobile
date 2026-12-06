import '../../../l10n/l10n.dart';
import '../../places/data/place_models.dart';

List<T> _list<T>(Object? json, T Function(Map<String, dynamic>) item) =>
    (json as List? ?? const []).cast<Map<String, dynamic>>().map(item).toList();

/// Backend `BusinessClaimDto` — a request to manage a place.
class BusinessClaim {
  const BusinessClaim({
    required this.id,
    required this.placeId,
    required this.place,
    required this.businessName,
    required this.position,
    required this.contactPhone,
    required this.status,
    required this.createdAt,
    this.note,
    this.decisionNote,
    this.decidedAt,
  });

  final String id;
  final String placeId;

  /// Null when the place was deleted.
  final PlaceSummary? place;
  final String businessName;
  final String position;
  final String contactPhone;
  final String? note;

  /// `pending` | `approved` | `rejected` | `cancelled`.
  final String status;
  final String? decisionNote;
  final DateTime createdAt;
  final DateTime? decidedAt;

  bool get isPending => status == 'pending';

  factory BusinessClaim.fromJson(Map<String, dynamic> json) => BusinessClaim(
    id: json['id'] as String,
    placeId: json['placeId'] as String,
    place: json['place'] == null
        ? null
        : PlaceSummary.fromJson(json['place'] as Map<String, dynamic>),
    businessName: json['businessName'] as String,
    position: json['position'] as String,
    contactPhone: json['contactPhone'] as String,
    note: json['note'] as String?,
    status: json['status'] as String,
    decisionNote: json['decisionNote'] as String?,
    createdAt: DateTime.parse(json['createdAt'] as String),
    decidedAt: json['decidedAt'] == null
        ? null
        : DateTime.parse(json['decidedAt'] as String),
  );

  static List<BusinessClaim> listFrom(Object? json) =>
      _list(json, BusinessClaim.fromJson);
}

/// Input of `POST /business-claims`.
class ClaimDraft {
  const ClaimDraft({
    required this.placeId,
    required this.businessName,
    required this.position,
    required this.contactPhone,
    this.note,
  });

  final String placeId;
  final String businessName;
  final String position;
  final String contactPhone;
  final String? note;

  Map<String, Object?> toJson() => {
    'placeId': placeId,
    'businessName': businessName,
    'position': position,
    'contactPhone': contactPhone,
    if (note != null && note!.isNotEmpty) 'note': note,
  };
}

/// Backend `ManagedPlaceDto` — a place the user manages.
class ManagedPlace {
  const ManagedPlace({
    required this.place,
    required this.status,
    required this.managedSince,
    required this.unrepliedReviewCount,
    this.sponsoredUntil,
  });

  final PlaceSummary place;

  /// Place moderation status (`published`, `hidden`…).
  final String status;
  final DateTime managedSince;
  final int unrepliedReviewCount;

  /// YYYY-MM-DD: last day of the running sponsored campaign.
  final String? sponsoredUntil;

  factory ManagedPlace.fromJson(Map<String, dynamic> json) => ManagedPlace(
    place: PlaceSummary.fromJson(json['place'] as Map<String, dynamic>),
    status: json['status'] as String,
    managedSince: DateTime.parse(json['managedSince'] as String),
    unrepliedReviewCount: json['unrepliedReviewCount'] as int,
    sponsoredUntil: json['sponsoredUntil'] as String?,
  );

  static List<ManagedPlace> listFrom(Object? json) =>
      _list(json, ManagedPlace.fromJson);
}

class DailyStat {
  const DailyStat({
    required this.date,
    required this.views,
    required this.saves,
    required this.reviews,
  });

  /// YYYY-MM-DD (Vietnam local date).
  final String date;
  final int views;
  final int saves;
  final int reviews;

  factory DailyStat.fromJson(Map<String, dynamic> json) => DailyStat(
    date: json['date'] as String,
    views: json['views'] as int,
    saves: json['saves'] as int,
    reviews: json['reviews'] as int,
  );
}

/// Backend `PlaceAnalyticsDto` — aggregated, anonymous statistics.
class PlaceAnalytics {
  const PlaceAnalytics({
    required this.days,
    required this.from,
    required this.to,
    required this.views,
    required this.saves,
    required this.reviews,
    required this.ratingAvg,
    required this.reviewCount,
    required this.saveCount,
    required this.unrepliedReviewCount,
    required this.ratingDistribution,
    required this.daily,
  });

  final int days;
  final String from;
  final String to;

  /// Totals in the period.
  final int views;
  final int saves;
  final int reviews;

  /// All time.
  final double ratingAvg;
  final int reviewCount;
  final int saveCount;
  final int unrepliedReviewCount;

  /// Star (5 → 1) → number of reviews.
  final Map<int, int> ratingDistribution;

  /// Oldest first, one per day.
  final List<DailyStat> daily;

  factory PlaceAnalytics.fromJson(Map<String, dynamic> json) => PlaceAnalytics(
    days: json['days'] as int,
    from: json['from'] as String,
    to: json['to'] as String,
    views: json['views'] as int,
    saves: json['saves'] as int,
    reviews: json['reviews'] as int,
    ratingAvg: (json['ratingAvg'] as num).toDouble(),
    reviewCount: json['reviewCount'] as int,
    saveCount: json['saveCount'] as int,
    unrepliedReviewCount: json['unrepliedReviewCount'] as int,
    ratingDistribution: {
      for (final r
          in (json['ratingDistribution'] as List).cast<Map<String, dynamic>>())
        r['rating'] as int: r['count'] as int,
    },
    daily: _list(json['daily'], DailyStat.fromJson),
  );
}

/// Backend `PromotionPackageDto`.
class PromotionPackage {
  const PromotionPackage({
    required this.code,
    required this._name,
    required this.durationDays,
    this.priceVnd = 0,
  });

  final String code;
  final String _name;

  /// "Spotlight N days" in the app language for the built-in packages.
  String get name =>
      code.startsWith('spotlight_') ? l10n.packageName(durationDays) : _name;
  final int durationDays;

  /// VND, VAT included.
  final int priceVnd;

  factory PromotionPackage.fromJson(Map<String, dynamic> json) =>
      PromotionPackage(
        code: json['code'] as String,
        name: json['name'] as String,
        durationDays: json['durationDays'] as int,
        priceVnd: json['priceVnd'] as int? ?? 0,
      );

  static List<PromotionPackage> listFrom(Object? json) =>
      _list(json, PromotionPackage.fromJson);
}

/// Backend `PromotionDto` — a sponsored campaign.
class Promotion {
  const Promotion({
    required this.id,
    required this.placeId,
    required this.package,
    required this.startDate,
    required this.endDate,
    required this.status,
    required this.isRunning,
    required this.createdAt,
    this.decisionNote,
    this.priceVnd = 0,
    this.paidAt,
    this.awaitingPayment = false,
  });

  final String id;
  final String placeId;
  final PromotionPackage package;

  /// Locked when requested.
  final int priceVnd;
  final DateTime? paidAt;

  /// Approved, unpaid and not ended: the manager can pay now (PayOS).
  final bool awaitingPayment;

  /// YYYY-MM-DD, end inclusive.
  final String startDate;
  final String endDate;

  /// `pending` | `approved` | `rejected` | `cancelled`.
  final String status;
  final bool isRunning;
  final String? decisionNote;
  final DateTime createdAt;

  /// Matches the backend rule: pending, or approved and not ended yet.
  bool canCancel(String today) =>
      status == 'pending' ||
      (status == 'approved' && endDate.compareTo(today) >= 0);

  factory Promotion.fromJson(Map<String, dynamic> json) => Promotion(
    id: json['id'] as String,
    placeId: json['placeId'] as String,
    package: PromotionPackage.fromJson(json['package'] as Map<String, dynamic>),
    startDate: json['startDate'] as String,
    endDate: json['endDate'] as String,
    status: json['status'] as String,
    isRunning: json['isRunning'] as bool? ?? false,
    decisionNote: json['decisionNote'] as String?,
    createdAt: DateTime.parse(json['createdAt'] as String),
    priceVnd: json['priceVnd'] as int? ?? 0,
    paidAt: json['paidAt'] == null
        ? null
        : DateTime.parse(json['paidAt'] as String),
    awaitingPayment: json['awaitingPayment'] as bool? ?? false,
  );

  static List<Promotion> listFrom(Object? json) =>
      _list(json, Promotion.fromJson);
}

/// Backend `Payment` — a PayOS payment of a promotion campaign.
class PromotionPayment {
  const PromotionPayment({
    required this.id,
    required this.orderCode,
    required this.amountVnd,
    required this.status,
    required this.expiresAt,
    this.checkoutUrl,
    this.qrCode,
    this.paidAt,
  });

  final String id;
  final int orderCode;
  final int amountVnd;

  /// `pending` | `paid` | `cancelled` | `expired`.
  final String status;
  final String? checkoutUrl;

  /// VietQR payload (the checkout page shows the same QR).
  final String? qrCode;
  final DateTime expiresAt;
  final DateTime? paidAt;

  bool get isPaid => status == 'paid';

  factory PromotionPayment.fromJson(Map<String, dynamic> json) =>
      PromotionPayment(
        id: json['id'] as String,
        orderCode: json['orderCode'] as int,
        amountVnd: json['amountVnd'] as int,
        status: json['status'] as String,
        checkoutUrl: json['checkoutUrl'] as String?,
        qrCode: json['qrCode'] as String?,
        expiresAt: DateTime.parse(json['expiresAt'] as String),
        paidAt: json['paidAt'] == null
            ? null
            : DateTime.parse(json['paidAt'] as String),
      );
}

/// Backend `SponsoredPlaceDto`. Always render with the "Được tài trợ" label.
class SponsoredPlace {
  const SponsoredPlace({
    required this.campaignId,
    required this.place,
    required this.sponsoredUntil,
  });

  final String campaignId;
  final PlaceSummary place;
  final String sponsoredUntil;

  factory SponsoredPlace.fromJson(Map<String, dynamic> json) => SponsoredPlace(
    campaignId: json['campaignId'] as String,
    place: PlaceSummary.fromJson(json['place'] as Map<String, dynamic>),
    sponsoredUntil: json['sponsoredUntil'] as String,
  );

  static List<SponsoredPlace> listFrom(Object? json) =>
      _list(json, SponsoredPlace.fromJson);
}

/// Fields a business manager edits (`PATCH /places/:id`). Empty text clears
/// the field (sent as null — the API rejects empty strings).
class PlaceEditDraft {
  const PlaceEditDraft({
    required this.description,
    required this.phone,
    required this.website,
    required this.priceLevel,
    this.hours,
  });

  final String description;
  final String phone;
  final String website;
  final int? priceLevel;

  /// Replaces all opening hours when non-null.
  final List<OpeningHours>? hours;

  static String? _orNull(String v) => v.trim().isEmpty ? null : v.trim();

  Map<String, Object?> toJson() => {
    'description': _orNull(description),
    'phone': _orNull(phone),
    'website': _orNull(website),
    'priceLevel': priceLevel,
    if (hours != null)
      'hours': [
        for (final h in hours!)
          {
            'dayOfWeek': h.dayOfWeek,
            'opensAt': h.opensAt,
            'closesAt': h.closesAt,
          },
      ],
  };
}
