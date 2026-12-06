import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/trip_models.dart';
import '../data/trips_repository.dart';

final myTripsProvider = FutureProvider.autoDispose<List<Trip>>(
  (ref) => ref.watch(tripsRepositoryProvider).myTrips(),
);

/// One trip + edit actions. Every mutation returns the fresh detail from the
/// server, which replaces the state.
class TripController extends AsyncNotifier<TripDetail> {
  TripController(this.id);

  final String id;

  TripsRepository get _repo => ref.read(tripsRepositoryProvider);

  @override
  Future<TripDetail> build() => _repo.get(id);

  Future<void> _apply(Future<TripDetail> Function() call) async {
    state = AsyncData(await call());
    ref.invalidate(myTripsProvider);
  }

  Future<void> addStop(String placeId, int? dayIndex) =>
      _apply(() => _repo.addStop(id, placeId, dayIndex: dayIndex));

  Future<void> moveStop(String stopId, int? dayIndex) => _apply(
    () => _repo.updateStop(id, stopId, move: true, dayIndex: dayIndex),
  );

  Future<void> editNote(String stopId, String note) =>
      _apply(() => _repo.updateStop(id, stopId, note: note));

  Future<void> removeStop(String stopId) async {
    await _repo.removeStop(id, stopId);
    await _apply(() => _repo.get(id));
  }

  /// Optimistic reorder inside a day (0 = unscheduled); reverts on failure.
  /// [newIndex] is the final position (already adjusted for the removal).
  Future<void> reorder(int day, int oldIndex, int newIndex) async {
    final current = state.value;
    if (current == null) return;
    final list = [
      ...(day == 0 ? current.unscheduled : current.days[day - 1].stops),
    ];
    final moved = list.removeAt(oldIndex);
    list.insert(newIndex, moved);
    state = AsyncData(_withDayStops(current, day, list));
    try {
      await _apply(() => _repo.reorder(id, day, [for (final s in list) s.id]));
    } catch (_) {
      state = AsyncData(current);
      rethrow;
    }
  }

  Future<void> save(TripDraft draft) => _apply(() => _repo.update(id, draft));

  Future<void> delete() async {
    await _repo.delete(id);
    ref.invalidate(myTripsProvider);
  }

  static TripDetail _withDayStops(
    TripDetail t,
    int day,
    List<TripStop> stops,
  ) => TripDetail(
    trip: t.trip,
    note: t.note,
    days: [
      for (final d in t.days)
        d.dayIndex == day
            ? TripDay(dayIndex: d.dayIndex, date: d.date, stops: stops)
            : d,
    ],
    unscheduled: day == 0 ? stops : t.unscheduled,
  );
}

final tripProvider = AsyncNotifierProvider.autoDispose
    .family<TripController, TripDetail, String>(TripController.new);

/// Inputs of a suggestion. Value-equal so it can key a provider family.
typedef SuggestionQuery = ({String city, int days, String tagIds});

final tripSuggestionProvider = FutureProvider.autoDispose
    .family<TripSuggestion, SuggestionQuery>(
      (ref, q) => ref
          .watch(tripsRepositoryProvider)
          .suggest(city: q.city, days: q.days, tagIds: q.tagIds),
    );

/// Creates the trip with all its stops in one request.
Future<TripDetail> createTripFromSuggestion(
  WidgetRef ref,
  TripDraft draft,
) async {
  final trip = await ref.read(tripsRepositoryProvider).create(draft);
  ref.invalidate(myTripsProvider);
  return trip;
}
