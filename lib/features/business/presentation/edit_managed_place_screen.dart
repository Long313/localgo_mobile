import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/network/error_messages.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/brand.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/l10n.dart';
import '../../places/application/places_providers.dart';
import '../../places/data/place_models.dart';
import '../../places/presentation/widgets/place_card.dart';
import '../application/business_providers.dart';
import '../data/business_models.dart';

/// Manager edits the public info of their place. Curated tags, name and
/// location stay with LocalGo moderation in the app UI.
class EditManagedPlaceScreen extends ConsumerWidget {
  const EditManagedPlaceScreen({super.key, required this.placeId});

  final String placeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detail = ref.watch(placeDetailProvider(placeId));
    return Scaffold(
      appBar: AppBar(title: Text(l10n.editInfo)),
      body: detail.when(
        data: (p) => _EditForm(place: p),
        loading: () => const CenteredTravelLoader(),
        error: (e, _) => ErrorStateView(
          message: friendlyError(e),
          onRetry: () => ref.invalidate(placeDetailProvider(placeId)),
        ),
      ),
    );
  }
}

List<String> get _dayNames => [
  l10n.monday,
  l10n.tuesday,
  l10n.wednesday,
  l10n.thursday,
  l10n.friday,
  l10n.saturday,
  'CN',
];

/// One editable opening interval per weekday.
class _DayHours {
  _DayHours({
    required this.open,
    required this.opensAt,
    required this.closesAt,
  });

  bool open;
  String opensAt;
  String closesAt;
}

class _EditForm extends ConsumerStatefulWidget {
  const _EditForm({required this.place});

  final PlaceDetail place;

  @override
  ConsumerState<_EditForm> createState() => _EditFormState();
}

class _EditFormState extends ConsumerState<_EditForm> {
  final _form = GlobalKey<FormState>();
  late final _description = TextEditingController(
    text: widget.place.description ?? '',
  );
  late final _phone = TextEditingController(text: widget.place.phone ?? '');
  late final _website = TextEditingController(text: widget.place.website ?? '');
  late int? _priceLevel = widget.place.summary.priceLevel;
  late final List<_DayHours> _days;
  late final bool _hadSplitDays;
  bool _hoursTouched = false;
  bool _saving = false;

  static final _phonePattern = RegExp(r'^\+?[0-9 ().-]{6,30}$');

  @override
  void initState() {
    super.initState();
    final hours = widget.place.hours;
    _days = [
      for (var day = 1; day <= 7; day++)
        () {
          final slots = hours.where((h) => h.dayOfWeek == day).toList();
          return _DayHours(
            open: slots.isNotEmpty,
            opensAt: slots.isEmpty ? '08:00' : slots.first.opensAt,
            closesAt: slots.isEmpty ? '22:00' : slots.first.closesAt,
          );
        }(),
    ];
    _hadSplitDays = [
      for (var day = 1; day <= 7; day++)
        hours.where((h) => h.dayOfWeek == day).length,
    ].any((n) => n > 1);
  }

  @override
  void dispose() {
    _description.dispose();
    _phone.dispose();
    _website.dispose();
    super.dispose();
  }

  Future<void> _pickTime(_DayHours d, {required bool opening}) async {
    final current = opening ? d.opensAt : d.closesAt;
    final parts = current.split(':').map(int.parse).toList();
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: parts[0], minute: parts[1]),
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
        child: child!,
      ),
    );
    if (picked == null) return;
    final text =
        '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
    setState(() {
      _hoursTouched = true;
      if (opening) {
        d.opensAt = text;
      } else {
        d.closesAt = text;
      }
    });
  }

  Future<void> _save() async {
    if (!(_form.currentState?.validate() ?? false)) return;
    final invalid = _days.any((d) => d.open && d.opensAt == d.closesAt);
    final messenger = ScaffoldMessenger.of(context);
    if (invalid) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.hoursMustDiffer)));
      return;
    }
    final router = GoRouter.of(context);
    setState(() => _saving = true);
    try {
      await updateManagedPlace(
        ref,
        widget.place.summary.id,
        PlaceEditDraft(
          description: _description.text.trim(),
          phone: _phone.text.trim(),
          website: _website.text.trim(),
          priceLevel: _priceLevel,
          hours: _hoursTouched
              ? [
                  for (var i = 0; i < 7; i++)
                    if (_days[i].open)
                      OpeningHours(
                        dayOfWeek: i + 1,
                        opensAt: _days[i].opensAt,
                        closesAt: _days[i].closesAt,
                      ),
                ]
              : null,
        ),
      );
      messenger.showSnackBar(SnackBar(content: Text(l10n.changesSaved)));
      router.pop();
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(friendlyError(e))));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Form(
      key: _form,
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        children: [
          Text(widget.place.summary.name, style: theme.textTheme.titleLarge),
          const SizedBox(height: AppSpacing.lg),
          TextFormField(
            controller: _description,
            decoration: InputDecoration(labelText: l10n.about),
            maxLines: 5,
            maxLength: 5000,
          ),
          const SizedBox(height: AppSpacing.sm),
          TextFormField(
            controller: _phone,
            decoration: InputDecoration(labelText: l10n.phone),
            keyboardType: TextInputType.phone,
            validator: (v) {
              final value = v?.trim() ?? '';
              if (value.isEmpty || _phonePattern.hasMatch(value)) return null;
              return l10n.phoneInvalid;
            },
          ),
          const SizedBox(height: AppSpacing.md),
          TextFormField(
            controller: _website,
            decoration: const InputDecoration(
              labelText: 'Website',
              hintText: 'https://…',
            ),
            keyboardType: TextInputType.url,
            validator: (v) {
              final value = v?.trim() ?? '';
              if (value.isEmpty) return null;
              final uri = Uri.tryParse(value);
              final ok =
                  uri != null &&
                  (uri.scheme == 'http' || uri.scheme == 'https') &&
                  uri.host.isNotEmpty &&
                  value.length <= 255;
              return ok ? null : l10n.websiteScheme;
            },
          ),
          const SizedBox(height: AppSpacing.md),
          DropdownButtonFormField<int?>(
            initialValue: _priceLevel,
            decoration: InputDecoration(labelText: l10n.priceLevel),
            items: [
              DropdownMenuItem(value: null, child: Text(l10n.unknown)),
              for (var level = 1; level <= 4; level++)
                DropdownMenuItem(value: level, child: Text(priceLabel(level))),
            ],
            onChanged: (v) => setState(() => _priceLevel = v),
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(l10n.openingHours, style: theme.textTheme.titleMedium),
          if (_hadSplitDays)
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.xs),
              child: Text(
                l10n.multiSlotWarning,
                style: theme.textTheme.bodySmall,
              ),
            ),
          const SizedBox(height: AppSpacing.sm),
          for (var i = 0; i < 7; i++) _dayRow(i),
          const SizedBox(height: AppSpacing.xl),
          FilledButton(
            onPressed: _saving ? null : _save,
            child: _saving
                ? const SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(l10n.saveChanges),
          ),
        ],
      ),
    );
  }

  Widget _dayRow(int i) {
    final d = _days[i];
    return Row(
      children: [
        SizedBox(width: 56, child: Text(_dayNames[i])),
        Switch(
          value: d.open,
          onChanged: (v) => setState(() {
            _hoursTouched = true;
            d.open = v;
          }),
        ),
        const SizedBox(width: AppSpacing.xs),
        if (d.open) ...[
          TextButton(
            onPressed: () => _pickTime(d, opening: true),
            child: Text(d.opensAt, semanticsLabel: l10n.opensOn(_dayNames[i])),
          ),
          const Text('–'),
          TextButton(
            onPressed: () => _pickTime(d, opening: false),
            child: Text(
              d.closesAt,
              semanticsLabel: l10n.closesOn(_dayNames[i]),
            ),
          ),
        ] else
          Text(l10n.closed, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
