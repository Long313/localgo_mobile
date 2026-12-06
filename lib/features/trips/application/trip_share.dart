import '../../../core/utils/format.dart';
import '../../../l10n/l10n.dart';
import '../data/trip_models.dart';

/// Plain-text itinerary for the system share sheet. (No public web link
/// exists yet, so we share the content itself.)
String buildTripShareText(TripDetail t) {
  final b = StringBuffer()
    ..writeln('🧭 ${t.trip.title}')
    ..writeln(
      [
        if (t.trip.destination != null) t.trip.destination!,
        '${formatIsoDate(t.trip.startDate)} – ${formatIsoDate(t.trip.endDate)}',
        l10n.packageDays(t.trip.dayCount),
      ].join(' · '),
    );
  if (t.note != null) b.writeln(t.note);
  for (final d in t.days) {
    b
      ..writeln()
      ..writeln(l10n.dayNWithDate(d.dayIndex, formatIsoDate(d.date)));
    if (d.stops.isEmpty) {
      b.writeln('  —');
    }
    for (final (i, s) in d.stops.indexed) {
      b.writeln(
        '  ${i + 1}. ${s.place.name} — ${s.place.address}, ${s.place.city}',
      );
      if (s.note != null) b.writeln('     ${s.note}');
    }
  }
  if (t.unscheduled.isNotEmpty) {
    b
      ..writeln()
      ..writeln(l10n.unscheduled);
    for (final s in t.unscheduled) {
      b.writeln('  • ${s.place.name}');
    }
  }
  b
    ..writeln()
    ..write(l10n.planWithLocalGo);
  return b.toString();
}
