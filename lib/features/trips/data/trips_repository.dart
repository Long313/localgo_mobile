import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import 'trip_models.dart';

class TripsRepository {
  TripsRepository(this._api);

  final ApiClient _api;

  static TripDetail _detail(Object? d) =>
      TripDetail.fromJson(d! as Map<String, dynamic>);

  Future<List<Trip>> myTrips() => _api.get(
    '/trips',
    decode: (d) =>
        (d! as List).cast<Map<String, dynamic>>().map(Trip.fromJson).toList(),
  );

  Future<TripDetail> get(String id) => _api.get('/trips/$id', decode: _detail);

  Future<TripDetail> create(TripDraft draft) =>
      _api.post('/trips', body: draft.toJson(), decode: _detail);

  Future<TripDetail> update(String id, TripDraft draft) =>
      _api.patch('/trips/$id', body: draft.toJson(), decode: _detail);

  /// Day-by-day plan for [days] days in [city] (public).
  Future<TripSuggestion> suggest({
    required String city,
    required int days,
    String tagIds = '',
  }) => _api.get(
    '/trip-suggestions',
    query: {
      'city': city,
      'days': days,
      if (tagIds.isNotEmpty) 'tagIds': tagIds,
    },
    decode: (d) => TripSuggestion.fromJson(d! as Map<String, dynamic>),
  );

  Future<void> delete(String id) => _api.delete('/trips/$id');

  /// [dayIndex] null = unscheduled.
  Future<TripDetail> addStop(
    String id,
    String placeId, {
    int? dayIndex,
    String? note,
  }) => _api.post(
    '/trips/$id/stops',
    body: {'placeId': placeId, 'dayIndex': dayIndex, 'note': ?note},
    decode: _detail,
  );

  /// Moves to [dayIndex] (null = unscheduled) when [move] is true; edits note when given.
  Future<TripDetail> updateStop(
    String id,
    String stopId, {
    bool move = false,
    int? dayIndex,
    String? note,
  }) => _api.patch(
    '/trips/$id/stops/$stopId',
    body: {if (move) 'dayIndex': dayIndex, 'note': ?note},
    decode: _detail,
  );

  Future<void> removeStop(String id, String stopId) =>
      _api.delete('/trips/$id/stops/$stopId');

  /// [day] 0 = unscheduled list.
  Future<TripDetail> reorder(String id, int day, List<String> stopIds) =>
      _api.put(
        '/trips/$id/days/$day/order',
        body: {'stopIds': stopIds},
        decode: _detail,
      );
}

final tripsRepositoryProvider = Provider<TripsRepository>(
  (ref) => TripsRepository(ref.watch(apiClientProvider)),
);
