import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../app/router/app_routes.dart';
import '../../../core/models/tag.dart';
import '../../../core/network/error_messages.dart';
import '../../../core/network/media_repository.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/brand.dart';
import '../../../core/widgets/star_rating.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/l10n.dart';
import '../../places/application/places_providers.dart';
import '../application/reviews_providers.dart';
import '../data/review_models.dart';
import '../data/reviews_repository.dart';
import 'place_picker_sheet.dart';

const _minChars = 20;
const _maxImages = 10;

/// Create a review (optionally for a preselected place) or edit one.
class ReviewEditorScreen extends ConsumerStatefulWidget {
  const ReviewEditorScreen({
    super.key,
    this.reviewId,
    this.placeId,
    this.placeName,
  });

  /// Set when editing.
  final String? reviewId;
  final String? placeId;
  final String? placeName;

  @override
  ConsumerState<ReviewEditorScreen> createState() => _ReviewEditorScreenState();
}

class _Photo {
  _Photo.local(this.localPath) : mediaId = null, url = null;
  _Photo.remote(this.mediaId, this.url) : localPath = null;

  final String? localPath;
  String? mediaId;
  String? url;
  bool uploading = false;
  bool failed = false;
}

class _ReviewEditorScreenState extends ConsumerState<ReviewEditorScreen> {
  final _form = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _content = TextEditingController();
  int _rating = 0;
  String? _placeId;
  String? _placeName;
  DateTime? _visitedOn;
  final Set<String> _tagIds = {};
  final List<_Photo> _photos = [];
  bool _loading = false;
  bool _saving = false;
  Object? _error;

  bool get _isEdit => widget.reviewId != null;

  @override
  void initState() {
    super.initState();
    _placeId = widget.placeId;
    _placeName = widget.placeName;
    if (_isEdit) _loadExisting();
  }

  Future<void> _loadExisting() async {
    setState(() => _loading = true);
    try {
      final r = await ref.read(reviewsRepositoryProvider).get(widget.reviewId!);
      setState(() {
        _rating = r.rating;
        _title.text = r.title ?? '';
        _content.text = r.content;
        _placeId = r.place.id;
        _placeName = r.place.name;
        _visitedOn = r.visitedOn == null
            ? null
            : DateTime.tryParse(r.visitedOn!);
        _tagIds.addAll(r.tags.map((t) => t.id));
        _photos.addAll(r.images.map((i) => _Photo.remote(i.id, i.url)));
      });
    } catch (e) {
      _error = e;
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _title.dispose();
    _content.dispose();
    super.dispose();
  }

  Future<void> _pickPlace() async {
    final place = await showPlacePicker(context);
    if (place != null) {
      setState(() {
        _placeId = place.id;
        _placeName = place.name;
      });
    }
  }

  Future<void> _pickPhotos() async {
    final remaining = _maxImages - _photos.length;
    if (remaining <= 0) return;
    // Photo access is requested only now. Resize/re-encode on device; the
    // server re-encodes again and strips EXIF/GPS.
    final picked = await ImagePicker().pickMultiImage(
      maxWidth: 2048,
      maxHeight: 2048,
      imageQuality: 85,
      limit: remaining,
    );
    if (picked.isEmpty) return;
    final added = picked
        .take(remaining)
        .map((x) => _Photo.local(x.path))
        .toList();
    setState(() => _photos.addAll(added));
    for (final p in added) {
      await _upload(p);
    }
  }

  Future<void> _upload(_Photo p) async {
    setState(() {
      p.uploading = true;
      p.failed = false;
    });
    try {
      final media = await ref
          .read(mediaRepositoryProvider)
          .uploadImage(p.localPath!, p.localPath!.split('/').last);
      p.mediaId = media.id;
      p.url = media.url;
    } catch (e) {
      p.failed = true;
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(friendlyError(e))));
      }
    } finally {
      if (mounted) setState(() => p.uploading = false);
    }
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final d = await showDatePicker(
      context: context,
      initialDate: _visitedOn ?? now,
      firstDate: DateTime(now.year - 10),
      lastDate: now,
      helpText: l10n.visitDate,
    );
    if (d != null) setState(() => _visitedOn = d);
  }

  /// Shows the problem inline and as a snackbar — the inline text may be
  /// off-screen when submitting from the app bar.
  void _fail(Object error) {
    setState(() => _error = error);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(error is String ? error : friendlyError(error))),
      );
  }

  Future<void> _submit() async {
    setState(() => _error = null);
    if (_placeId == null) return _fail(l10n.pleaseChoosePlace);
    if (_rating == 0) return _fail(l10n.pleaseRate);
    if (!(_form.currentState?.validate() ?? false)) {
      return _fail(l10n.contentMinChars(_minChars));
    }
    if (_photos.any((p) => p.uploading)) {
      return _fail(l10n.uploadingPhotos);
    }
    final draft = ReviewDraft(
      rating: _rating,
      title: _title.text.trim(),
      content: _content.text.trim(),
      visitedOn: _visitedOn == null ? null : toIsoDate(_visitedOn!),
      tagIds: _tagIds.toList(),
      imageIds: [
        for (final p in _photos)
          if (p.mediaId != null) p.mediaId!,
      ],
    );
    setState(() => _saving = true);
    final router = GoRouter.of(context);
    try {
      final repo = ref.read(reviewsRepositoryProvider);
      final saved = _isEdit
          ? await repo.update(widget.reviewId!, draft)
          : await repo.create(_placeId!, draft);
      ref
        ..invalidate(placeReviewPreviewProvider(saved.place.id))
        ..invalidate(placeDetailProvider(saved.place.id))
        ..invalidate(feedProvider);
      if (_isEdit) {
        router.pop();
      } else {
        unawaited(router.pushReplacement(AppRoutes.reviewDetail(saved.id)));
      }
    } catch (e) {
      if (mounted) _fail(e);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEdit ? l10n.editReview : l10n.writeReview),
        actions: [
          TextButton(
            onPressed: _saving || _loading ? null : _submit,
            child: Text(_isEdit ? l10n.save : l10n.post),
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
                  _Section(
                    title: l10n.places,
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.place_outlined),
                      title: Text(_placeName ?? l10n.choosePlace),
                      trailing: _isEdit || widget.placeId != null
                          ? null
                          : const Icon(Icons.chevron_right),
                      onTap: _isEdit || widget.placeId != null
                          ? null
                          : _pickPlace,
                    ),
                  ),
                  _Section(
                    title: l10n.yourRating,
                    child: StarRatingInput(
                      value: _rating,
                      onChanged: (v) => setState(() => _rating = v),
                    ),
                  ),
                  TextFormField(
                    controller: _title,
                    maxLength: 120,
                    decoration: InputDecoration(labelText: l10n.titleOptional),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextFormField(
                    controller: _content,
                    minLines: 5,
                    maxLines: 12,
                    maxLength: 5000,
                    decoration: InputDecoration(
                      labelText: l10n.yourExperience,
                      alignLabelWithHint: true,
                      helperText: l10n.experienceHint,
                    ),
                    validator: (v) => (v?.trim().length ?? 0) < _minChars
                        ? l10n.contentMinChars(_minChars)
                        : null,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.event_outlined),
                    title: Text(
                      _visitedOn == null
                          ? l10n.visitDateOptional
                          : l10n.visitedOn2(formatDate(_visitedOn!)),
                    ),
                    trailing: _visitedOn == null
                        ? null
                        : IconButton(
                            tooltip: l10n.clearDate,
                            icon: const Icon(Icons.close),
                            onPressed: () => setState(() => _visitedOn = null),
                          ),
                    onTap: _pickDate,
                  ),
                  _Section(
                    title: l10n.photosCount(_photos.length, _maxImages),
                    child: _PhotoStrip(
                      photos: _photos,
                      onAdd: _photos.length < _maxImages ? _pickPhotos : null,
                      onRemove: (p) => setState(() => _photos.remove(p)),
                      onRetry: _upload,
                    ),
                  ),
                  _Section(
                    title: l10n.experienceSuits,
                    child: _TagPicker(
                      selected: _tagIds,
                      onToggle: (id) => setState(() {
                        if (!_tagIds.remove(id)) _tagIds.add(id);
                      }),
                    ),
                  ),
                  if (_error != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.md),
                      child: Text(
                        _error is String
                            ? _error! as String
                            : friendlyError(_error!),
                        style: TextStyle(color: theme.colorScheme.error),
                      ),
                    ),
                  FilledButton(
                    onPressed: _saving ? null : _submit,
                    child: _saving
                        ? const SizedBox.square(
                            dimension: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(_isEdit ? l10n.saveChanges : l10n.postReview),
                  ),
                ],
              ),
            ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: AppSpacing.lg),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: AppSpacing.sm),
        child,
      ],
    ),
  );
}

class _PhotoStrip extends StatelessWidget {
  const _PhotoStrip({
    required this.photos,
    required this.onAdd,
    required this.onRemove,
    required this.onRetry,
  });

  final List<_Photo> photos;
  final VoidCallback? onAdd;
  final ValueChanged<_Photo> onRemove;
  final ValueChanged<_Photo> onRetry;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      height: 96,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          if (onAdd != null)
            Padding(
              padding: const EdgeInsets.only(right: AppSpacing.sm),
              child: InkWell(
                onTap: onAdd,
                borderRadius: const BorderRadius.all(
                  Radius.circular(AppRadius.md),
                ),
                child: Container(
                  width: 96,
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainerHighest,
                    borderRadius: const BorderRadius.all(
                      Radius.circular(AppRadius.md),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.add_a_photo_outlined),
                      Text(l10n.addPhoto),
                    ],
                  ),
                ),
              ),
            ),
          for (final p in photos)
            Padding(
              padding: const EdgeInsets.only(right: AppSpacing.sm),
              child: ClipRRect(
                borderRadius: const BorderRadius.all(
                  Radius.circular(AppRadius.md),
                ),
                child: SizedBox.square(
                  dimension: 96,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      if (p.localPath != null)
                        Image.file(
                          File(p.localPath!),
                          fit: BoxFit.cover,
                          cacheWidth: 300,
                        )
                      else
                        AppNetworkImage(url: p.url, cacheWidth: 300),
                      if (p.uploading)
                        const ColoredBox(
                          color: Colors.black38,
                          child: Center(child: TravelLoader(size: 72)),
                        ),
                      if (p.failed)
                        Material(
                          color: Colors.black54,
                          child: IconButton(
                            tooltip: l10n.retryUpload,
                            onPressed: () => onRetry(p),
                            icon: const Icon(
                              Icons.refresh,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      Positioned(
                        top: 0,
                        right: 0,
                        child: IconButton(
                          tooltip: l10n.removePhoto,
                          visualDensity: VisualDensity.compact,
                          onPressed: () => onRemove(p),
                          icon: const Icon(Icons.cancel, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

Map<String, String> get groupLabels => {
  'companion': l10n.tagGroupCompanion,
  'purpose': l10n.tagGroupPurpose,
  'vibe': l10n.tagGroupVibe,
};

/// Multi-select tag chips grouped by tag group.
class _TagPicker extends ConsumerWidget {
  const _TagPicker({required this.selected, required this.onToggle});

  final Set<String> selected;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref
        .watch(tagsProvider)
        .when(
          data: (tags) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final group in groupLabels.entries)
                if (tags.any((t) => t.group == group.key)) ...[
                  Text(
                    group.value,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Wrap(
                    spacing: AppSpacing.xs,
                    runSpacing: AppSpacing.xs,
                    children: [
                      for (final Tag t in tags.where(
                        (t) => t.group == group.key,
                      ))
                        FilterChip(
                          label: Text(t.name),
                          selected: selected.contains(t.id),
                          onSelected: (_) => onToggle(t.id),
                        ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                ],
            ],
          ),
          loading: () => const LinearProgressIndicator(),
          error: (e, _) => ErrorStateView(
            message: friendlyError(e),
            onRetry: () => ref.invalidate(tagsProvider),
          ),
        );
  }
}
