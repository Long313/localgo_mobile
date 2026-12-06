import '../../../core/models/media_ref.dart';
import '../../../core/models/user_summary.dart';
import '../../places/data/place_models.dart';

/// Backend `TripDto`.
class Trip {
  const Trip({
    required this.id,
    required this.title,
    required this.destination,
    required this.startDate,
    required this.endDate,
    required this.dayCount,
    required this.isPublic,
    required this.stopCount,
    required this.coverImage,
    required this.owner,
  });

  final String id;
  final String title;
  final String? destination;

  /// YYYY-MM-DD
  final String startDate;
  final String endDate;
  final int dayCount;
  final bool isPublic;
  final int stopCount;
  final MediaRef? coverImage;
  final UserSummary owner;

  factory Trip.fromJson(Map<String, dynamic> json) => Trip(
    id: json['id'] as String,
    title: json['title'] as String,
    destination: json['destination'] as String?,
    startDate: json['startDate'] as String,
    endDate: json['endDate'] as String,
    dayCount: json['dayCount'] as int,
    isPublic: json['isPublic'] as bool,
    stopCount: json['stopCount'] as int,
    coverImage: MediaRef.fromJsonOrNull(json['coverImage']),
    owner: UserSummary.fromJson(json['owner'] as Map<String, dynamic>),
  );
}

class TripStop {
  const TripStop({required this.id, required this.place, required this.note});

  final String id;
  final PlaceSummary place;
  final String? note;

  factory TripStop.fromJson(Map<String, dynamic> json) => TripStop(
    id: json['id'] as String,
    place: PlaceSummary.fromJson(json['place'] as Map<String, dynamic>),
    note: json['note'] as String?,
  );
}

class TripDay {
  const TripDay({
    required this.dayIndex,
    required this.date,
    required this.stops,
  });

  final int dayIndex;
  final String date;
  final List<TripStop> stops;

  factory TripDay.fromJson(Map<String, dynamic> json) => TripDay(
    dayIndex: json['dayIndex'] as int,
    date: json['date'] as String,
    stops: _stops(json['stops']),
  );
}

List<TripStop> _stops(Object? json) =>
    (json as List).cast<Map<String, dynamic>>().map(TripStop.fromJson).toList();

class TripDetail {
  const TripDetail({
    required this.trip,
    required this.note,
    required this.days,
    required this.unscheduled,
  });

  final Trip trip;
  final String? note;
  final List<TripDay> days;
  final List<TripStop> unscheduled;

  factory TripDetail.fromJson(Map<String, dynamic> json) => TripDetail(
    trip: Trip.fromJson(json),
    note: json['note'] as String?,
    days: (json['days'] as List)
        .cast<Map<String, dynamic>>()
        .map(TripDay.fromJson)
        .toList(),
    unscheduled: _stops(json['unscheduled']),
  );
}

/// Input for create / update.
class TripDraft {
  const TripDraft({
    required this.title,
    required this.startDate,
    required this.endDate,
    this.destination,
    this.note,
    this.isPublic = false,
    this.stops = const [],
  });

  final String title;
  final String startDate;
  final String endDate;
  final String? destination;
  final String? note;
  final bool isPublic;

  /// (placeId, dayIndex) to add on creation, in order (e.g. a suggestion).
  final List<(String, int?)> stops;

  Map<String, Object?> toJson() => {
    'title': title,
    'startDate': startDate,
    'endDate': endDate,
    'destination': destination,
    'note': note,
    'isPublic': isPublic,
    if (stops.isNotEmpty)
      'stops': [
        for (final (placeId, day) in stops)
          {'placeId': placeId, 'dayIndex': day},
      ],
  };
}

/// One planned stop of a suggestion. `slot`: morning | lunch | afternoon | evening.
class SuggestedStop {
  const SuggestedStop({required this.slot, required this.place});

  final String slot;
  final PlaceSummary place;
}

class SuggestedDay {
  const SuggestedDay({required this.dayIndex, required this.stops});

  final int dayIndex;
  final List<SuggestedStop> stops;
}

/// Backend `GET /trip-suggestions`. [days] may be shorter than [requestedDays]
/// when the city lacks places.
class TripSuggestion {
  const TripSuggestion({
    required this.city,
    required this.requestedDays,
    required this.days,
  });

  final String city;
  final int requestedDays;
  final List<SuggestedDay> days;

  factory TripSuggestion.fromJson(Map<String, dynamic> json) => TripSuggestion(
    city: json['city'] as String,
    requestedDays: json['requestedDays'] as int,
    days: [
      for (final d in (json['days'] as List).cast<Map<String, dynamic>>())
        SuggestedDay(
          dayIndex: d['dayIndex'] as int,
          stops: [
            for (final s in (d['stops'] as List).cast<Map<String, dynamic>>())
              SuggestedStop(
                slot: s['slot'] as String,
                place: PlaceSummary.fromJson(
                  s['place'] as Map<String, dynamic>,
                ),
              ),
          ],
        ),
    ],
  );
}
