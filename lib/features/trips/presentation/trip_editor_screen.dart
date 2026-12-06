import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/app_routes.dart';
import '../../../core/network/error_messages.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/brand.dart';
import '../../../l10n/l10n.dart';
import '../application/trips_providers.dart';
import '../data/trip_models.dart';
import '../data/trips_repository.dart';

const maxTripDays = 30;

/// Create a trip, or edit one when [tripId] is set.
class TripEditorScreen extends ConsumerStatefulWidget {
  const TripEditorScreen({super.key, this.tripId});

  final String? tripId;

  @override
  ConsumerState<TripEditorScreen> createState() => _TripEditorScreenState();
}

class _TripEditorScreenState extends ConsumerState<TripEditorScreen> {
  final _form = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _destination = TextEditingController();
  final _note = TextEditingController();
  DateTimeRange? _range;
  bool _public = false;
  bool _saving = false;
  bool _loading = false;

  bool get _isEdit => widget.tripId != null;

  @override
  void initState() {
    super.initState();
    if (_isEdit) _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    try {
      final t = await ref.read(tripProvider(widget.tripId!).future);
      _title.text = t.trip.title;
      _destination.text = t.trip.destination ?? '';
      _note.text = t.note ?? '';
      _public = t.trip.isPublic;
      _range = DateTimeRange(
        start: DateTime.parse(t.trip.startDate),
        end: DateTime.parse(t.trip.endDate),
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _title.dispose();
    _destination.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _pickDates() async {
    final now = DateTime.now();
    final r = await showDateRangePicker(
      context: context,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 3),
      initialDateRange: _range,
      helpText: l10n.chooseTripDates,
    );
    if (r == null) return;
    if (r.duration.inDays + 1 > maxTripDays) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.tripMaxDays(maxTripDays))));
      }
      return;
    }
    setState(() => _range = r);
  }

  void _fail(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _save() async {
    if (!(_form.currentState?.validate() ?? false)) return;
    if (_range == null) return _fail(l10n.pleaseChooseTripDates);
    final draft = TripDraft(
      title: _title.text.trim(),
      destination: _destination.text.trim(),
      note: _note.text.trim(),
      startDate: toIsoDate(_range!.start),
      endDate: toIsoDate(_range!.end),
      isPublic: _public,
    );
    setState(() => _saving = true);
    final router = GoRouter.of(context);
    try {
      if (_isEdit) {
        await ref.read(tripProvider(widget.tripId!).notifier).save(draft);
        router.pop();
      } else {
        final t = await ref.read(tripsRepositoryProvider).create(draft);
        ref.invalidate(myTripsProvider);
        unawaited(router.pushReplacement(AppRoutes.tripDetail(t.trip.id)));
      }
    } catch (e) {
      if (mounted) _fail(friendlyError(e));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final days = _range == null ? null : _range!.duration.inDays + 1;
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEdit ? l10n.editTrip : l10n.newTrip),
        actions: [
          TextButton(
            onPressed: _saving || _loading ? null : _save,
            child: Text(_isEdit ? l10n.save : l10n.navCreate),
          ),
        ],
      ),
      body: _loading
          ? const CenteredTravelLoader()
          : Form(
              key: _form,
              child: ListView(
                padding: const EdgeInsets.all(AppSpacing.xl),
                children: [
                  TextFormField(
                    controller: _title,
                    maxLength: 100,
                    decoration: InputDecoration(labelText: l10n.tripName),
                    validator: (v) => (v?.trim().isEmpty ?? true)
                        ? l10n.tripNameRequired
                        : null,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextFormField(
                    controller: _destination,
                    maxLength: 100,
                    decoration: InputDecoration(
                      labelText: l10n.destinationOptional,
                      prefixIcon: const Icon(Icons.place_outlined),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.date_range_outlined),
                    title: Text(
                      _range == null
                          ? l10n.chooseDatesRange
                          : '${formatDate(_range!.start)} – ${formatDate(_range!.end)}',
                    ),
                    subtitle: days == null
                        ? null
                        : Text(l10n.packageDays(days)),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: _pickDates,
                  ),
                  if (_isEdit)
                    Text(
                      l10n.shortenTripWarning,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  const SizedBox(height: AppSpacing.md),
                  TextFormField(
                    controller: _note,
                    maxLength: 1000,
                    maxLines: 3,
                    decoration: InputDecoration(labelText: l10n.noteOptional),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(l10n.public),
                    subtitle: Text(l10n.publicHint),
                    value: _public,
                    onChanged: (v) => setState(() => _public = v),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  FilledButton(
                    onPressed: _saving ? null : _save,
                    child: Text(_isEdit ? l10n.saveChanges : l10n.createTrip),
                  ),
                ],
              ),
            ),
    );
  }
}
